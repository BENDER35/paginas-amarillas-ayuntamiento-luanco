# Verificación del mirror bidireccional GitHub ⇄ GitLab

Proyecto: **Páginas Amarillas del Ayuntamiento de Luanco**
GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

## Mecanismos automáticos

1. **GitHub → GitLab (inmediato):** `.github/workflows/mirror-a-gitlab.yml` en cada push de ramas/tags.
2. **GitLab → GitHub (inmediato):** job `mirror-a-github` en `.gitlab-ci.yml` en cada pipeline.
3. **GitLab → GitHub (programado, cada 15 min):** `.github/workflows/espejo-gitlab-a-github-programado.yml`
   (también manual con `workflow_dispatch`). Cubre el caso de cuota de runners de GitLab CI agotada;
   solo refleja referencias en las que GitLab va por delante (fast-forward).
4. **Local:** `scripts/mirror_sync.sh` (bidireccional; fusiona si divergen) y `scripts/mirror_push.sh`.

Los tres mecanismos comparan el SHA de destino antes de empujar y ninguno crea commits:
el espejo no forma bucles.

> Secretos (sin valores en el repo): `GITLAB_MIRROR_TOKEN` en GitHub y `GITHUB_TOKEN` (enmascarada) en GitLab,
> cargados desde las cuentas autenticadas de `gh`/`glab` (la creación de un PAT dedicado vía API
> devolvió 403 con el token OAuth de glab; el token configurado funciona para `git push`, ver pruebas).
> Para rotarlos: PAT de GitLab (`api`, `write_repository`) y PAT de GitHub (scope `repo`).

## Pruebas (2026-12-12)

- [x] **Pruebas del programa:** `bash scripts/probar.sh` → **35 PASS, 0 FAIL**
      (validación del CSV, Java, .NET, interactivo, códigos de salida, jar/exe autocontenidos).
      Un primer fallo fue una errata en la propia prueba (`Silvero` por `Silverio`), corregida y reverificada.
- [x] **GitHub → GitLab:** commit inicial `88557b3` subido solo a GitHub; la acción
      `Mirror GitHub -> GitLab` terminó en *success* en 9 s (run 48958735067) y
      `GitHub/main == GitLab/main == 88557b33b640effd7f346faac1b7eb24d88778f3`.
- [ ] **GitLab → GitHub:** en curso (este mismo archivo se sube primero solo a GitLab).
- [ ] **Sincronización local:** pendiente.

## Resultado

Pendiente de completar tras la prueba GitLab → GitHub y la release.
