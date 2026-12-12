@echo off
rem Lanzador Windows (.NET): sin argumentos entra en el menu interactivo.
rem Ejemplos: buscar-luanco.cmd --buscar policia
rem           buscar-luanco.cmd --persona "Jorge Suarez"
set DIR=%~dp0
if exist "%DIR%PaginasAmarillasAyuntamientoLuanco.exe" (
  "%DIR%PaginasAmarillasAyuntamientoLuanco.exe" --csv "%DIR%datos\contactos.csv" %*
) else (
  dotnet "%DIR%windows_dotnet\bin\Release\net10.0\PaginasAmarillasAyuntamientoLuanco.dll" --csv "%DIR%datos\contactos.csv" %*
)
