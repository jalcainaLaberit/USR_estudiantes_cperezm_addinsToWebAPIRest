Param(
    [ValidateSet('AzureDevOps','Local','AzureVM')]
    [Parameter(Mandatory=$false)]
    [string] $buildenv = "AzureDevOps",

    [Parameter(Mandatory=$false)]
    [string] $containerName = $ENV:CONTAINERNAME,

    [Parameter(Mandatory=$false)]
    [string] $imageName = $ENV:IMAGENAME,

    [Parameter(Mandatory=$false)]
    [string] $artifact = $null,

    [Parameter(Mandatory=$false)]
    [pscredential] $credential = $null,

    [Parameter(Mandatory=$false)]
    [securestring] $licenseFile = $null,

    [bool] $reuseContainer = ($ENV:REUSECONTAINER -eq "True"),

    [Parameter(Mandatory=$false)]
    [string] $addinsFolder = $null
)
Import-Module BcContainerHelper

if (-not ($artifact)) {
    $artifact = $ENV:ARTIFACT
}
if ($artifact -like 'https://*') {
    $artifactUrl = $artifact
    if ($env:InsiderSasToken) {
        $artifactUrl += $env:InsiderSasToken
    }
}
else {
    $segments = "$artifact/////".Split('/')
    $artifactUrl = Get-BCArtifactUrl -storageAccount $segments[0] -type $segments[1] -version $segments[2] -country $segments[3] -select $segments[4] -sasToken $env:InsiderSasToken | Select-Object -First 1
    if (-not ($artifactUrl)) {
        throw "Unable to locate artifactUrl from $artifact"
    }
}

if (-not ($credential)) {
    $securePassword = try { $ENV:PASSWORD | ConvertTo-SecureString } catch { ConvertTo-SecureString -String $ENV:PASSWORD -AsPlainText -Force }
    $credential = New-Object PSCredential -ArgumentList $ENV:USERNAME, $SecurePassword
}

if (-not ($licenseFile)) {
    $licenseFile = try { $ENV:LICENSEFILE | ConvertTo-SecureString } catch { ConvertTo-SecureString -String $ENV:LICENSEFILE -AsPlainText -Force }
}

Write-Host "Create $containerName from $($artifactUrl.split('?')[0])"

$parameters = @{
    "Accept_Eula" = $true
    "Accept_Outdated" = $true
}

if ($licenseFile) {
    $unsecureLicenseFile = ([System.Runtime.InteropServices.Marshal]::PtrToStringAuto([System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($licenseFile)))
    $parameters += @{
        "licenseFile" = $unsecureLicenseFile
    }
}

if ($buildenv -eq "Local") {
    $workspaceFolder = (Get-Item (Join-Path $PSScriptRoot "..")).FullName
    $additionalParameters = @("--volume ""${workspaceFolder}:C:\Source""") 
}
elseif ($buildenv -eq "AzureDevOps") {
    $segments = "$PSScriptRoot".Split('\')
    $rootFolder = "$($segments[0])\$($segments[1])"
    $additionalParameters = @("--volume ""$($rootFolder):C:\Agent""")
    $parameters += @{ 
        "shortcuts" = "None"
    }
}
else {
    $workspaceFolder = (Get-Item (Join-Path $PSScriptRoot "..")).FullName
    $additionalParameters = @("--volume ""C:\DEMO:C:\DEMO""")
    $destinationFolder = (Join-Path $bcContainerHelperConfig.hostHelperFolder 'Extensions\$containerName')
    $parameters += @{ 
        "shortcuts" = "None"
        "myscripts" = @(@{ "AdditionalOutput.ps1" = "copy-item -Path 'C:\Run\*.vsix' -Destination $destinationFOlder -force" })
    }

}

if (($addinsFolder) -and ($addinsFolder -ne '')) {
    if (Test-Path -Path $addinsFolder -PathType Container) {
        Write-Host "Container with add-ins copied from $addinsFolder"
        $additionalParameters += "--volume $($addinsFolder):c:\run\add-ins" 
    } else {
        Write-Warning "Add-ins folder $addinsFolder does not exist. Container created without add-in folder."
    }
}

$restoreDb = $reuseContainer -and (Test-BCContainer -containerName $containerName)
if ($restoreDb) {
    try {
        Restore-DatabasesInBCContainer -containerName $containerName -bakFolder $containerName
        Invoke-ScriptInBCContainer -containerName $containerName -scriptBlock { Param([pscredential]$credential)
            $user = Get-NAVServerUser -ServerInstance $ServerInstance | Where-Object { $_.Username -eq $credential.UserName }
            if ($user) {
                Write-Host "Setting Password for user: $($credential.UserName)"
                Set-NavServerUser -ServerInstance $ServerInstance -UserName $credential.UserName -Password $credential.Password
            }
            else {
                Write-Host "Creating user: $($credential.UserName)"
                New-NavServerUser -ServerInstance $ServerInstance -UserName $credential.UserName -Password $credential.Password
                New-NavServerUserPermissionSet -ServerInstance $ServerInstance -UserName $credential.UserName -PermissionSetId "SUPER"
            }
        } -argumentList $credential
    }
    catch {
        $restoreDb = $false
    }
}
if ($imageName) {
    $parameters += @{ "imageName" = $imageName }
}
if (!$restoreDb) {
    #Si al crear contenedor ser produce error en linea 13 de SetupAddIns.ps1, para solventarlo:
    # 1) Tener versión bastante actualizada de parches mensuales de windows (anterior a 02/11/2021): asegurarse de tener parametro -allwaysPull
    # 2) Si no funciona punto (1), agregar el siguiente parametro que utiliza la versión de SetupAddIns.ps1 correcta
    #     -myScripts @("https://raw.githubusercontent.com/microsoft/nav-docker/master/generic/Run/SetupAddIns.ps1") `
    New-BCContainer @Parameters `
                    -doNotCheckHealth `
                    -updateHosts `
                    -containerName $containerName `
                    -artifactUrl $artifactUrl `
                    -alwaysPull `
                    -auth "UserPassword" `
                    -Credential $credential `
                    -additionalParameters $additionalParameters `
                    -includeTestToolkit `
                    -includeTestLibrariesOnly `
                    -doNotUseRuntimePackages `
                    -enableTaskScheduler:$false
    

    if ($reuseContainer) {
        Backup-BCContainerDatabases -containerName $containerName -bakFolder $containerName
    }
}
