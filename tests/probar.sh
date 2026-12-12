#!/usr/bin/env bash
# Atajo: ejecuta la bateria completa de pruebas.
exec bash "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/scripts/probar.sh" "$@"
