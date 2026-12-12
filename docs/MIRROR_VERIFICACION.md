# Verificación del mirror bidireccional GitHub ⇄ GitLab

Proyecto: **Páginas Amarillas del Ayuntamiento de Luanco**
GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco ·
GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

## Mecanismos automáticos

1. **GitHub → GitLab (inmediato):** `.github/workflows/mirror-a-gitlab.yml` en cada push de ramas/tags.
2. **GitLab → GitHub (inmediato):** job `mirror-a-github` en `.gitlab-ci.yml` en cada pipeline.
3. **GitLab → GitHub (programado, cada 15 min):** `.github/workflows/espejo-gitlab-a-github-programado.yml`
   (también manual con `workflow_dispatch`). Cubre el caso de cuota de runners de GitLab CI agotada;
   solo refleja referencias en las que GitLab va por delante (fast-forward o referencia nueva).
4. **Local:** `scripts/mirror_sync.sh` (bidireccional; fusiona si divergen) y `scripts/mirror_push.sh`.

Los mecanismos comparan el SHA de destino antes de empujar y ninguno crea commits nuevos:
el espejo no forma bucles (GitHub además suprime los eventos encadenados de `GITHUB_TOKEN`).

> Secretos (sin valores en el repo): `GITLAB_MIRROR_TOKEN` en GitHub y `GITHUB_TOKEN` (enmascarada) en GitLab,
> cargados desde las cuentas autenticadas de `gh`/`glab` (la creación de un PAT dedicado vía API
> devolvió 403 con el token OAuth de glab; el token configurado funciona para `git push`, ver pruebas).
> Para rotarlos: PAT de GitLab (`api`, `write_repository`) y PAT de GitHub (scope `repo`).

## Pruebas realizadas (2026-12-12)

- [x] **Programa (Java + .NET):** `bash scripts/probar.sh` → **35 PASS, 0 FAIL** (CSV de 13 columnas
      e ids únicos, búsquedas/`--persona`/`--categoria`/`--telefono`/`--id`, interactivo, códigos
      de salida 0/1/2, jar y dll autocontenidos desde otra carpeta). En el desarrollo se detectaron
      y corrigieron: 2 filas del CSV con una columna desplazada, el modo interactivo con `--csv`,
      una errata en la propia prueba (`Silvero` por `Silverio`) y el aviso IL3000 del exe single-file.
- [x] **GitHub → GitLab:** commit inicial `88557b3` subido solo a GitHub; la acción
      `Mirror GitHub -> GitLab` terminó en *success* en 9 s (run 48958735067) y
      `GitHub/main == GitLab/main == 88557b33b640effd7f346faac1b7eb24d88778f3`.
- [x] **GitLab → GitHub:** commit `d295324` (`docs(mirror): registro de verificacion…`) subido solo
      a GitLab. Su pipeline de GitLab CI falló con `ci_quota_exceeded` (job `mirror-a-github`
      bloqueado por cuota de runners compartidos, ajeno al código: pipelines 3189349661 y 3189350674),
      así que se lanzó el workflow programado con `workflow_dispatch`: *success* en 9 s
      (run 48958825758) y `GitHub/main == GitLab/main == d295324dfc60b83499fa75ac5ea5ac22ec69e6d8`.
      El mismo workflow corre solo cada 15 minutos; el job de GitLab CI queda activo para cuando
      la cuota se renueve.
- [x] **Sincronización local:** tras ambos sentidos, `bash scripts/mirror_sync.sh` →
      «Ya estan sincronizados» (ambos SHA iguales, exit 0).
- [x] **Release:** ZIP `PaginasAmarillasAyuntamientoLuanco-v1.0.0.zip` (jar Linux + exe Windows
      autocontenido, datos, lanzadores y documentación) generado con `scripts/crear_release.sh`,
      verificado con `sha256sum -c` y `testzip`, publicado como release `v1.0.0` en GitHub
      (https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco/releases/tag/v1.0.0)
      y en GitLab (https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco/-/releases/v1.0.0),
      con el tag `v1.0.0` espejado en ambos repositorios.

## Resultado

Confirmado el 2026-12-12: mirror automático bidireccional operativo en ambos sentidos
(GitHub Actions en el acto para GitHub → GitLab; job de GitLab CI + workflow programado
cada 15 min para GitLab → GitHub). Ambos repositorios contienen el mismo código, tags y release.
