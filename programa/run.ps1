# run.ps1 - Ejecuta el analizador sobre un archivo fuente.
# Uso: .\run.ps1 <archivo_fuente>
Set-Location $PSScriptRoot
java -cp "bin;lib\java-cup-11b-runtime.jar" compilador.Main @args
