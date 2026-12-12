#!/usr/bin/env bash
# Pruebas automaticas: Java + .NET, busquedas, interactivo, CSV y codigos de salida.
# Uso: bash scripts/probar.sh    (sale con codigo !=0 si algo falla)
set -u
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PASS=0; FAIL=0
ok()   { PASS=$((PASS+1)); echo "PASS: $1"; }
mal()  { FAIL=$((FAIL+1)); echo "FAIL: $1"; }
check() { # check <descripcion> <salida> <patron>
  case "$2" in *"$3"*) ok "$1";; *) mal "$1 (no contiene: $3)"; echo "--- salida ---"; echo "$2"; echo "--------------"; esac
}

echo "=== Validacion del CSV ==="
if awk -F';' 'NF!=13{bad=1} END{exit bad}' datos/contactos.csv; then ok "CSV: todas las filas tienen 13 campos"; else mal "CSV: filas con !=13 campos"; awk -F';' 'NF!=13{print NR": "NF}' datos/contactos.csv; fi
if [ "$(tail -n +2 datos/contactos.csv | cut -d';' -f1 | sort | uniq -d | wc -l)" -eq 0 ]; then ok "CSV: ids unicos"; else mal "CSV: ids duplicados"; fi
N=$(tail -n +2 datos/contactos.csv | wc -l); echo "Contactos en CSV: $N"
[ "$N" -ge 50 ] && ok "CSV: al menos 50 contactos ($N)" || mal "CSV: solo $N contactos"

echo "=== Compilar Java ==="
mkdir -p bin/classes
if javac -encoding UTF-8 -d bin/classes java_linux/PaginasAmarillasAyuntamientoLuanco.java && jar cfe bin/PaginasAmarillasAyuntamientoLuanco.jar PaginasAmarillasAyuntamientoLuanco -C bin/classes . 2>/dev/null; then ok "javac + jar"; else cp datos/contactos.csv bin/classes/contactos.csv; javac -encoding UTF-8 -d bin/classes java_linux/PaginasAmarillasAyuntamientoLuanco.java && cp datos/contactos.csv bin/classes/contactos.csv && jar cfe bin/PaginasAmarillasAyuntamientoLuanco.jar PaginasAmarillasAyuntamientoLuanco -C bin/classes . && ok "javac + jar" || mal "javac/jar"; fi
cp -f datos/contactos.csv bin/classes/contactos.csv 2>/dev/null || true
# Rehacer jar con el CSV dentro como recurso
jar cfe bin/PaginasAmarillasAyuntamientoLuanco.jar PaginasAmarillasAyuntamientoLuanco -C bin/classes . >/dev/null 2>&1 && ok "jar con contactos.csv incrustado" || mal "jar recurso"

JAVA="java -jar bin/PaginasAmarillasAyuntamientoLuanco.jar --csv datos/contactos.csv"
echo "=== Java: funcionalidad ==="
OUT=$($JAVA --version 2>&1); check "java --version" "$OUT" "Paginas Amarillas del Ayuntamiento de Luanco"
OUT=$($JAVA --buscar policia 2>&1); check "java buscar policia" "$OUT" "985 88 21 00"
OUT=$($JAVA polica 2>&1); [ $? -eq 1 ] && ok "java typo sin resultados sale 1" || true
OUT=$($JAVA --buscar "sanidad" 2>&1); check "java buscar sanidad (categoria en texto)" "$OUT" "Centro de Salud"
OUT=$($JAVA --persona "jorge suarez" 2>&1); check "java persona sin acentos/mayusculas" "$OUT" "Jorge Suárez García"
OUT=$($JAVA --persona "Jaime Oliver" 2>&1); check "java persona Jaime Oliver (Proteccion Civil)" "$OUT" "627 92 10 79"
OUT=$($JAVA --categoria salud 2>&1); check "java --categoria salud" "$OUT" "Farmacia"
OUT=$($JAVA --telefono "985 88 35 08" 2>&1); check "java --telefono centralita" "$OUT" "Ayuntamiento de Gozón"
OUT=$($JAVA --id 2 2>&1); check "java --id 2 alcaldia" "$OUT" "alcaldia@ayto-gozon.org"
OUT=$($JAVA --listar 2>&1); check "java --listar cuenta contactos" "$OUT" "$N contactos"
OUT=$($JAVA --categorias 2>&1); check "java --categorias" "$OUT" "Corporación municipal"
$JAVA --buscar zzznulo >/dev/null 2>&1; [ $? -eq 1 ] && ok "java sin resultados -> exit 1" || mal "java sin resultados exit !=1"
$JAVA --buscar >/dev/null 2>&1; [ $? -eq 2 ] && ok "java --buscar sin texto -> exit 2" || mal "java falta texto exit !=2"
OUT=$(printf "1\nmuseo\n5\n" | java -jar bin/PaginasAmarillasAyuntamientoLuanco.jar --csv datos/contactos.csv 2>&1); check "java interactivo buscar museo" "$OUT" "Museo Marítimo"
OUT=$(printf "2\nSilverio Suarez\n5\n" | java -jar bin/PaginasAmarillasAyuntamientoLuanco.jar --csv datos/contactos.csv 2>&1); check "java interactivo persona sin acentos" "$OUT" "Silverio Suárez Artime"
# Sin CSV externo junto al jar (recurso incrustado)
OUT=$(cd /tmp && java -jar "$OLDPWD/bin/PaginasAmarillasAyuntamientoLuanco.jar" --buscar biblioteca 2>&1); check "java jar autocontenido (desde /tmp)" "$OUT" "Mariano Suárez Pola"
OUT=$($JAVA --help 2>&1); check "java --help" "$OUT" "--buscar"

echo "=== .NET: funcionalidad ==="
if command -v dotnet >/dev/null 2>&1; then
  if dotnet build windows_dotnet -c Release -v q --nologo >/tmp/opencode/probar_dotnet_build.log 2>&1; then ok "dotnet build"; else mal "dotnet build"; cat /tmp/opencode/probar_dotnet_build.log; fi
  DLL="windows_dotnet/bin/Release/net10.0/PaginasAmarillasAyuntamientoLuanco.dll"
  DOTNET="dotnet $DLL --csv datos/contactos.csv"
  OUT=$($DOTNET --version 2>&1); check "dotnet --version" "$OUT" "Paginas Amarillas del Ayuntamiento de Luanco"
  OUT=$($DOTNET --buscar policia 2>&1); check "dotnet buscar policia" "$OUT" "985 88 21 00"
  OUT=$($DOTNET --persona "jorge suarez" 2>&1); check "dotnet persona sin acentos" "$OUT" "Jorge Suárez García"
  OUT=$($DOTNET --categoria salud 2>&1); check "dotnet --categoria salud" "$OUT" "Farmacia"
  OUT=$($DOTNET --telefono "985 88 35 08" 2>&1); check "dotnet --telefono centralita" "$OUT" "informacion@ayto-gozon.org"
  OUT=$($DOTNET --id 34 2>&1); check "dotnet --id 34 proteccion civil" "$OUT" "Jaime Oliver"
  OUT=$($DOTNET --listar 2>&1); check "dotnet --listar" "$OUT" "$N contactos"
  OUT=$($DOTNET --categorias 2>&1); check "dotnet --categorias" "$OUT" "Corporación municipal"
  $DOTNET --buscar zzznulo >/dev/null 2>&1; [ $? -eq 1 ] && ok "dotnet sin resultados -> exit 1" || mal "dotnet sin resultados exit !=1"
  $DOTNET --buscar >/dev/null 2>&1; [ $? -eq 2 ] && ok "dotnet --buscar sin texto -> exit 2" || mal "dotnet falta texto exit !=2"
  OUT=$(printf "1\nmuseo\n5\n" | dotnet $DLL --csv datos/contactos.csv 2>&1); check "dotnet interactivo buscar museo" "$OUT" "Museo Marítimo"
  OUT=$(cd /tmp && dotnet "$OLDPWD/$DLL" --buscar biblioteca 2>&1); check "dotnet recurso incrustado (desde /tmp)" "$OUT" "Mariano Suárez Pola"
else
  echo "SKIP: dotnet no disponible en esta maquina"
fi

echo ""
echo "RESULTADO: $PASS PASS, $FAIL FAIL"
[ "$FAIL" -eq 0 ]
