#!/usr/bin/env bash
# Compila la version Java (jar) y la version .NET (dll local; exe Windows con --win)
set -euo pipefail
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p bin/classes
echo "== Java =="
rm -rf bin/classes && mkdir -p bin/classes
javac -encoding UTF-8 -d bin/classes java_linux/PaginasAmarillasAyuntamientoLuanco.java
cp datos/contactos.csv bin/classes/contactos.csv
jar cfe bin/PaginasAmarillasAyuntamientoLuanco.jar PaginasAmarillasAyuntamientoLuanco -C bin/classes .
echo "OK bin/PaginasAmarillasAyuntamientoLuanco.jar"
echo "== .NET (build local) =="
if command -v dotnet >/dev/null 2>&1; then
  dotnet build windows_dotnet -c Release
  echo "OK windows_dotnet/bin/Release/net10.0/PaginasAmarillasAyuntamientoLuanco.dll"
else
  echo "AVISO: dotnet no encontrado; se omite la version .NET"
fi
if [ "${1:-}" = "--win" ]; then
  echo "== .NET publish Windows x64 (autocontenido, un solo exe) =="
  mkdir -p bin/win-x64
  dotnet publish windows_dotnet -c Release -r win-x64 --self-contained true \
    -p:PublishSingleFile=true -o bin/win-x64
  echo "OK bin/win-x64/PaginasAmarillasAyuntamientoLuanco.exe"
fi
