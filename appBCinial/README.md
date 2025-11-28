# BC16_Workspace_template

Plantilla para proyecto con test y workspace en Business Central 16
Esta plantilla está pensada para crear un nuevo proyecto con workspace. La plantilla consta de una app base y una app de test.

Para usar esta plantilla se debe descargar (no clonar) el proyecto y descomprimir en la carpeta del repositorio de la nueva app.

Para aplicar los cambios iniciales es importante abrir el proyecto como carpeta, no como workspace. Después ya se puede usar el proyecto como workspace.
Después, como mínimo, hay que personalizar lo siguiente:

- Workspace:
  - Carpeta [base-extension](.\base-extension): Hay que cambiar el nombre de la carpeta y asignarle el mismo nombre que el de la app.
  - Carpeta [base-extension-test](base-extension-test): Hay que cambiar el nombre de la carpeta y asignarle el mismo que el de la app seguido de "-test".
  - Fichero [bc-extension.code-workspace](bc-extension.code-workspace):
    - Hay que modficar la propiedad "path" dentro de "folder" para indicar los nuevos nombres que se han asignado a las carpetas de base-extension y base-extension-test.- 
    - Hay que cambiarle el nombre al fichero y asignarle el nombre de la app seguido de la extensión ".code-workspace".
  - Fichero [README.md](.\README.md): Actualizar el texto del readme. Este Texto debe explicar de que trata el proyecto. Este texto se verá en la página principal del repositorio. 
  - Fichero [.gitignore] (.\.gitignore): Contiene las exclusiones e inclusiones de git que afectan a todo el workspace. Tener en cuenta que ya que carpeta workspace está a un nivel superior que las subcarpetas de proyectos, para referenciar a carpetas dentro de cada proyecto hay que indicar  '*/' antes de la subcarpeta del proyecto (ej: */.vscode indica carpeta .vscode de todas las subcarpetas de proyecto dentro del workspace). Solo es necesario actual si se añade exclusiones o inclusiones especificas para el workspace particular.

- Carpeta [Base-extension](.\base-extension):
  - Fichero [app.json](.\base-extension\app.json) :
      - id: Generar un nuevo GUID (se puede usar la extensión "Create GUID" para ello).
      - name: Poner el nombre de la nueva extensión.
      - idRanges: Aquí hay que poner el rango/s de numeración que va a utilizar la extensión.
      - target: Aquí hay que seccionar "OnPrem" o "Cloud".
  - Fichero [settings.json](.vscode\settings.json):
    - CRS.ObjectNamePrefix: Aquí hay que poner el prefijo que se utilizará para los nuevos objetos/campos. Esto permite que mediante la opción de Rename/Reorganize de la extensión CRS mantener los nombres de objetos, ficheros y la estructura de manera uniforme. No se recomienda el uso de "_" en prefijo ya que si se crean campo en tabla "Application Area Setup" con este caracter da problemas (probado en BC16.0) 
  - Fichero [ruleset.json](.vscode\ruleset.json):
    - Se incluyen por defecto las reglas generales que son erróneas, y algunas excepciones para poder usar PTE (PerTenantExtension) con target "OnPrem".
- Base-extension-Test:
  - Fichero [app.json](.\base-extension-test\app.json) :
    - id: Generar un nuevo GUID (se puede usar la extensión "Create GUID" para ello).
    - name: Poner el nombre de la nueva extensión seguida de "-test".
    - dependencies:
      - id: Hay que poner el mismo ID que se ha asignado a la base-extension.
      - name: Hay que poner el mismo nombre que se ha asignado a la base-extension.
    - idRanges: Aquí hay que poner el rango/s de numeración que va a utilizar la extensión. En el caso de los test, no es necesario que la numeración esté reservada y pueden ser siempre 50miles.
    - target: Aquí hay que seccionar "OnPrem" o "Cloud".
  - Fichero [settings.json](.vscode\settings.json):
    - CRS.ObjectNamePrefix: Aquí hay que poner el prefijo que se utilizará para los nuevos objetos/campos. Esto permite que mediante la opción de Rename/Reorganize de la extensión CRS mantener los nombres de objetos, ficheros y la estructura de manera uniforme. No se recomienda el uso de "_" en prefijo ya que si se crean campo en tabla "Application Area Setup" con este caracter da problemas (probado en BC16.0) 
  - Fichero [ruleset.json](.vscode\ruleset.json):
    - Se incluyen por defecto las reglas generales que son erróneas, y algunas excepciones para poder usar PTE (PerTenantExtension) con target "OnPrem".


