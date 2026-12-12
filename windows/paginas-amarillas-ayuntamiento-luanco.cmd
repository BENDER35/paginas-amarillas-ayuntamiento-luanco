@echo off
rem Lanzador Windows para Páginas Amarillas del Ayuntamiento de Luanco (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0paginas-amarillas-ayuntamiento-luanco.ps1" %*
exit /b %ERRORLEVEL%
