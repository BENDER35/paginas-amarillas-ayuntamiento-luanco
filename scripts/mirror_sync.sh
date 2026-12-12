#!/usr/bin/env bash
# Sincronizacion BIDIRECCIONAL manual GitHub <-> GitLab (redes: origin=GitHub, gitlab=GitLab).
# - Si un lado va por delante (fast-forward), empuja al otro.
# - Si ambos tienen commits nuevos (divergencia), crea un commit de fusion y empuja a ambos.
#   Si hay conflictos, se detiene y avisa (resolver a mano).
# Uso: ./scripts/mirror_sync.sh [--dry-run]
# El mirror AUTOMATICO esta en .github/workflows/mirror-a-gitlab.yml y .gitlab-ci.yml
set -u
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAMA="${RAMA:-main}"; DRY="${1:-}"
git fetch origin --tags || { echo "ERROR al hacer fetch de GitHub"; exit 1; }
git fetch gitlab --tags || { echo "ERROR al hacer fetch de GitLab (remoto 'gitlab' no configurado?)"; exit 1; }
G=$(git rev-parse "origin/$RAMA" 2>/dev/null || echo "")
L=$(git rev-parse "gitlab/$RAMA" 2>/dev/null || echo "")
echo "GitHub $RAMA = $G"; echo "GitLab $RAMA = $L"
if [ -z "$G" ]; then echo "GitHub no tiene $RAMA aun; se empuja GitLab -> GitHub"; G="$L"; fi
if [ -z "$L" ]; then echo "GitLab no tiene $RAMA aun; se empuja GitHub -> GitLab"; L="$G"; fi
if [ "$G" = "$L" ]; then echo "Ya estan sincronizados."; exit 0; fi
if git merge-base --is-ancestor "$G" "$L"; then
  echo "GitLab esta por delante -> empujando a GitHub..."
  [ -n "$DRY" ] && { echo "(dry-run) git push origin $RAMA"; exit 0; }
  git push origin "$RAMA" --tags
elif git merge-base --is-ancestor "$L" "$G"; then
  echo "GitHub esta por delante -> empujando a GitLab..."
  [ -n "$DRY" ] && { echo "(dry-run) git push gitlab $RAMA"; exit 0; }
  git push gitlab "$RAMA" --tags
else
  echo "Divergencia: ambos lados tienen commits nuevos. Creando fusion..."
  [ -n "$DRY" ] && { echo "(dry-run) git merge origin/$RAMA gitlab/$RAMA"; exit 0; }
  git checkout "$RAMA" >/dev/null 2>&1 || git checkout -b "$RAMA" "origin/$RAMA"
  git pull --ff-only origin "$RAMA" || true
  if git merge "gitlab/$RAMA" -m "chore(mirror): fusion GitHub/GitLab [mirror]"; then
    git push origin "$RAMA" --tags; git push gitlab "$RAMA" --tags
    echo "Fusion empujada a ambos."
  else
    echo "CONFLICTOS en la fusion. Resuelvelos, haz commit y ejecuta scripts/mirror_push.sh"; exit 1
  fi
fi
echo "Sincronizacion completada."
