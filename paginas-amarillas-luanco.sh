#!/usr/bin/env bash
# Lanzador Linux (Java): sin argumentos entra en el menu interactivo.
# Ejemplos: ./paginas-amarillas-luanco.sh --buscar policia
#           ./paginas-amarillas-luanco.sh --persona "Jorge Suarez"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec java -jar "$DIR/PaginasAmarillasAyuntamientoLuanco.jar" --csv "$DIR/datos/contactos.csv" "$@"
