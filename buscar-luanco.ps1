# Lanzador Windows (.NET / PowerShell): sin argumentos entra en el menu interactivo.
# Ejemplos: .\buscar-luanco.ps1 --buscar policia
#           .\buscar-luanco.ps1 --persona "Jorge Suarez"
$Dir = $PSScriptRoot
$Csv = Join-Path $Dir "datos\contactos.csv"
$Exe = Join-Path $Dir "PaginasAmarillasAyuntamientoLuanco.exe"
if (Test-Path $Exe) {
    & $Exe --csv $Csv @args
} else {
    $Dll = Join-Path $Dir "windows_dotnet\bin\Release\net10.0\PaginasAmarillasAyuntamientoLuanco.dll"
    dotnet $Dll --csv $Csv @args
}
exit $LASTEXITCODE
