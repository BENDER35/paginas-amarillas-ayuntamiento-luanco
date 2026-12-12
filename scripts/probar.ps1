# Pruebas minimas en Windows/PowerShell para la version .NET.
# Uso: powershell -ExecutionPolicy Bypass -File scripts\probar.ps1
$ErrorActionPreference = "Continue"
Set-Location (Join-Path $PSScriptRoot "..")
$fail = 0
function Check($name, $actual, $expected) {
    if ($actual -match [regex]::Escape($expected)) { Write-Host "PASS: $name" }
    else { Write-Host "FAIL: $name (esperaba: $expected)`n---`n$actual`n---"; $script:fail++ }
}
dotnet build windows_dotnet -c Release --nologo -v q
if ($LASTEXITCODE -ne 0) { Write-Host "FAIL: dotnet build"; exit 1 } else { Write-Host "PASS: dotnet build" }
$Exe = "windows_dotnet\bin\Release\net10.0\PaginasAmarillasAyuntamientoLuanco.exe"
$Dll = "windows_dotnet\bin\Release\net10.0\PaginasAmarillasAyuntamientoLuanco.dll"
if (Test-Path $Exe) { $run = { & $Exe @args } } else { $run = { dotnet $Dll @args } }
Check "version" (& $run --version) "Paginas Amarillas del Ayuntamiento de Luanco"
Check "buscar policia" (& $run --csv datos/contactos.csv --buscar policia) "985 88 21 00"
Check "persona sin acentos" (& $run --csv datos/contactos.csv --persona "jorge suarez") "Jorge Suárez García"
Check "categoria salud" (& $run --csv datos/contactos.csv --categoria salud) "Farmacia"
Check "listar" (& $run --csv datos/contactos.csv --listar) "contactos"
# Interactivo por tubería
$out = "1`nmuseo`n5`n" | & $run --csv datos/contactos.csv
Check "interactivo museo" ($out | Out-String) "Museo Marítimo"
Write-Host "`nRESULTADO: fallos=$fail"
exit $fail
