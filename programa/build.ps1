# build.ps1 - Genera el Lexer (JFlex) y el Parser/sym (CUP), luego compila todo.
# Uso:   .\build.ps1
# Correr: .\run.ps1 pruebas\ejemplo.txt
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$src = 'src\compilador'
$cp  = 'lib\java-cup-11b-runtime.jar'

Write-Host '== CUP: generando parser.java y sym.java =='
java -cp lib\java-cup-11b.jar java_cup.Main -destdir $src -parser parser -symbols sym "$src\Parser.cup"
if ($LASTEXITCODE -ne 0) { throw 'Fallo CUP' }

Write-Host '== JFlex: generando Lexer.java =='
java -jar lib\jflex-full-1.9.1.jar -d $src --nobak --encoding UTF-8 "$src\Lexer.flex"
if ($LASTEXITCODE -ne 0) { throw 'Fallo JFlex' }

Write-Host '== javac =='
New-Item -ItemType Directory -Force bin | Out-Null
javac -encoding UTF-8 -cp $cp -d bin (Get-ChildItem "$src\*.java").FullName
if ($LASTEXITCODE -ne 0) { throw 'Fallo javac' }
Write-Host 'Listo.'
