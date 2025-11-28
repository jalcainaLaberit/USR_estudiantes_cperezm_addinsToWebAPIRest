Param(
    [ValidateSet('AzureDevOps','Local','AzureVM')]
    [Parameter(Mandatory=$false)]
    [string] $buildEnv = "AzureDevOps",

    [Parameter(Mandatory=$false)]
    [string] $containerName = $ENV:CONTAINERNAME,

    [Parameter(Mandatory=$false)]
    [string] $buildProjectFolder = $ENV:BUILD_REPOSITORY_LOCALPATH,

    [Parameter(Mandatory=$false)]
    [string] $buildArtifactFolder = $ENV:BUILD_ARTIFACTSTAGINGDIRECTORY,

    [Parameter(Mandatory=$false)]
    [string] $appFolders,

    [switch] $skipVerification
)

if ($appFolders) {
    Sort-AppFoldersByDependencies -appFolders $appFolders.Split(',') -baseFolder $buildProjectFolder -WarningAction SilentlyContinue | ForEach-Object {
        Write-Host "Publishing $_"
        Get-ChildItem -Path (Join-Path $buildArtifactFolder $_) -Filter "*.app" | ForEach-Object {
            Publish-BCContainerApp -containerName $containerName -appFile $_.FullName -skipVerification:$skipVerification -sync -install
        }

    }
} else {
    $apps = @()

    Get-ChildItem $buildArtifactFolder -Filter "*.app" -Recurse | ForEach-Object {
        $apps += $_.FullName
    }

    Write-Host "Publishing thirdparty apps"
    Sort-AppFilesByDependencies -appFiles $apps -containerName $containerName -WarningAction SilentlyContinue | ForEach-Object {
        Write-Host "Publishing $_"
        Publish-BCContainerApp -containerName $containerName -appFile $_ -skipVerification:$skipVerification -sync -install
    }
}
