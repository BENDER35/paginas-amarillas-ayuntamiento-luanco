#!/usr/bin/env bash
# Crea el ZIP de release v1.0.0 con jar (Linux) + exe Windows autocontenido.
# Uso: bash scripts/crear_release.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VER="1.0.0"
STAGE="$ROOT/dist/PaginasAmarillasAyuntamientoLuanco-v$VER"
cd "$ROOT"
bash scripts/compilar.sh --win
rm -rf "$STAGE"; mkdir -p "$STAGE/datos" "$STAGE/scripts" "$STAGE/tests" "$STAGE/java_linux" "$STAGE/windows_dotnet" "$STAGE/bin" "$STAGE/docs"
cp datos/contactos.csv "$STAGE/datos/"
cp bin/PaginasAmarillasAyuntamientoLuanco.jar "$STAGE/"
cp bin/PaginasAmarillasAyuntamientoLuanco.jar "$STAGE/bin/"
cp bin/win-x64/PaginasAmarillasAyuntamientoLuanco.exe "$STAGE/"
cp bin/win-x64/PaginasAmarillasAyuntamientoLuanco.exe "$STAGE/bin/"
cp README*.md Guia_*.md LICENSE LEEME_RELEASE.txt "$STAGE/" 2>/dev/null || cp README.md LICENSE "$STAGE/"
cp paginas-amarillas-luanco.sh buscar-luanco.cmd buscar-luanco.ps1 "$STAGE/"
cp java_linux/PaginasAmarillasAyuntamientoLuanco.java "$STAGE/java_linux/"
cp windows_dotnet/Program.cs windows_dotnet/PaginasAmarillasAyuntamientoLuanco.csproj "$STAGE/windows_dotnet/"
cp scripts/*.sh scripts/*.ps1 "$STAGE/scripts/"
cp tests/probar.sh "$STAGE/tests/"
[ -f docs/MIRROR_VERIFICACION.md ] && cp docs/MIRROR_VERIFICACION.md "$STAGE/docs/" || true
cd "$STAGE"
sha256sum PaginasAmarillasAyuntamientoLuanco.jar PaginasAmarillasAyuntamientoLuanco.exe datos/contactos.csv > CHECKSUMS_SHA256.txt
cd "$ROOT/dist"
rm -f "PaginasAmarillasAyuntamientoLuanco-v$VER.zip"
python3 - <<PY
import zipfile, pathlib
stage = pathlib.Path("PaginasAmarillasAyuntamientoLuanco-v$VER")
out = pathlib.Path("PaginasAmarillasAyuntamientoLuanco-v$VER.zip")
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    for p in sorted(stage.rglob("*")):
        if p.is_file():
            z.write(p, p.as_posix())
print("ZIP creado:", out, out.stat().st_size, "bytes")
PY
sha256sum "PaginasAmarillasAyuntamientoLuanco-v$VER.zip" > "PaginasAmarillasAyuntamientoLuanco-v$VER.zip.sha256"
ls -lh "PaginasAmarillasAyuntamientoLuanco-v$VER.zip"
sha256sum -c "PaginasAmarillasAyuntamientoLuanco-v$VER.zip.sha256"
python3 -c "import zipfile; z=zipfile.ZipFile('PaginasAmarillasAyuntamientoLuanco-v$VER.zip'); print('\n'.join(z.namelist())); assert z.testzip() is None; print('ZIP OK')"
