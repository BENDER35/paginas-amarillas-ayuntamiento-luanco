# Yellow Pages of the Luanco Town Council

> Search of **contact details and reference people** of the **Gozón** Town Council (capital: **Luanco**, Asturias, Spain).
> Official public data from [ayto-gozon.org](https://www.ayto-gozon.org) consulted on **2026-12-12** (56 contacts).

**Languages:** [Español](README.md) · [English](README_english.md) · [Euskara](README_euskera.md) · [Bable / Asturianu](README_bable.md) — Didactic guide: [Guia_english.md](Guia_english.md)

## What it does
- Free-text search over every field (name, phone, email, address, notes…), ignoring **case and accents**.
- Search by **reference person** (mayor, councillors, Civil Protection lead…), **category**, **type**, **phone** or **id**.
- **Interactive menu** with no arguments; **command-line** mode for scripts (exit codes 0/1/2).
- Works **offline**: data in `datos/contactos.csv`, also embedded in the `.jar` and `.exe`.
- **No external dependencies**: Java / .NET standard library only.

## Quick start
**Linux (Java 17+):**
```bash
chmod +x paginas-amarillas-luanco.sh
./paginas-amarillas-luanco.sh                      # interactive menu
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"
./paginas-amarillas-luanco.sh --categoria salud
```
**Windows (.NET — self-contained .exe in the release):**
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
```
Options: `--buscar`, `--persona`, `--categoria`, `--tipo`, `--telefono`, `--id`, `--listar`, `--categorias`, `--csv <path>`, `--version`, `--help`. A bare word means `--buscar`.

## Download
Release `v1.0.0` (GitHub/GitLab *Releases*) bundles the Linux `.jar`, Windows `.exe`, data, launchers and docs. Verify with `CHECKSUMS_SHA256.txt`. Full instructions: [Guia_english.md](Guia_english.md).

## Build and test
```bash
bash scripts/compilar.sh        # jar + local .NET dll
bash scripts/compilar.sh --win  # + self-contained Windows exe
bash scripts/probar.sh          # Java + .NET test suite (interactive, CSV, exit codes)
```

## Bidirectional mirror GitHub ↔ GitLab
- **GitHub:** https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- **GitLab:** https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

GitHub pushes trigger `.github/workflows/mirror-a-gitlab.yml`; GitLab pushes trigger the `mirror-a-github` job in `.gitlab-ci.yml`. Both check the destination SHA first (no loops). Manual sync: `bash scripts/mirror_sync.sh`. See `docs/MIRROR_VERIFICACION.md`.

## Data notes
Official sources (2026-12-12): `contacto`, `directorio-municipal` (pages 1–4), `atencion-ciudadana`, municipal groups (`psoe`, `iu`, `pp`, `concejales-no-adscritos`), `pleno-y-junta-de-gobierno`, `seguridad-ciudadana`, `sanidad`, `servicios-sociales`, `centro-mayores`, `cultura`. The site itself has minor inconsistencies, flagged in the relevant records. Highlights: switchboard `985 88 35 08` · Plaza de la Villa s/n, 33440 Luanco · `informacion@ayto-gozon.org`.

## Licence
MIT (see `LICENSE`). Contact data are public institutional data from ayto-gozon.org.
