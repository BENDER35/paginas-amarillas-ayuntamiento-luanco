# Didactic guide — Yellow Pages of the Luanco Town Council

> **Páginas Amarillas del Ayuntamiento de Luanco** (Yellow Pages of the Luanco Town Council)
> is a free program to search contact details (phone, email, address, website and opening
> hours) and the named reference people of the **Gozón** Town Council, whose capital is
> **Luanco** (Asturias, Spain). Once downloaded it works **offline**: the data travel inside the program.

- Data: 56 contacts taken from the official website `ayto-gozon.org` on 12 December 2026.
- Versions: **Linux in Java** (`.jar`) and **Windows in .NET** (`.exe`).
- Guide languages: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable / Asturianu](Guia_bable.md)

---

## 1. What do I need?
| System | Requirement | Check it with |
|---|---|---|
| **Linux** | Java 17 or newer | In a terminal: `java -version` |
| **Windows** | Nothing extra (the `.exe` is self-contained); .NET 10 only to build it yourself | `dotnet --version` |

If Java is missing on Linux (Ubuntu/Debian):
```bash
sudo apt install default-jre   # or default-jdk if you want to compile
```

## 2. Download and install
### Option A — ZIP release (recommended, non-technical)
1. Download `PaginasAmarillasAyuntamientoLuanco-v1.0.0.zip` from GitHub or GitLab (*Releases*).
2. Unzip it anywhere (e.g. `~/Documentos`).
3. On Linux, make the launcher executable (first time only):
   ```bash
   chmod +x paginas-amarillas-luanco.sh
   ```

### Option B — From source (if you want to compile)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco.git
cd paginas-amarillas-ayuntamiento-luanco
bash scripts/compilar.sh          # Java (.jar) + .NET (dll)
bash scripts/compilar.sh --win    # also builds the Windows .exe
```

## 3. Using it on Linux (Java)
### Interactive menu — the easiest way
```bash
./paginas-amarillas-luanco.sh
# or directly:
java -jar PaginasAmarillasAyuntamientoLuanco.jar
```
```
[1] Buscar  [2] Persona de referencia  [3] Listar todo  [4] Categorias  [5] Salir >
```
- `1` + a text → searches that text in every field.
- `2` + a name → searches by reference person or role.
- `3` → lists all 56 contacts with phone and email.
- `4` → lists the categories (Health, Culture, Municipal Corporation…).
- `5` → quit.

### Command line (handy for scripts)
```bash
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"     # accents are optional
./paginas-amarillas-luanco.sh --categoria salud
./paginas-amarillas-luanco.sh --telefono "985 88 35 08"
./paginas-amarillas-luanco.sh --id 34
./paginas-amarillas-luanco.sh --listar
./paginas-amarillas-luanco.sh --categorias
./paginas-amarillas-luanco.sh --help
```
Sample output:
```
[33] Policía Local de Luanco
  Tipo: Servicio esencial | Categoria: Seguridad ciudadana
  Telefono: 985 88 21 00 / 649 19 18 36 / 985 88 27 07
  Email: policialocal@ayto-gozon.org
  Direccion: Calle La Teya 4, 33440 Luanco (Gozón)
```

## 4. Using it on Windows (.NET)
Run `PaginasAmarillasAyuntamientoLuanco.exe` (interactive menu) or the launcher:
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
```
In PowerShell (if the execution policy blocks it, use this once):
```powershell
powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 --listar
```
To build it yourself you need the .NET 10 SDK: `dotnet build windows_dotnet -c Release`.

## 5. Search tips
- **Case- and accent-insensitive**: `policia`, `Policía` and `POLICÍA` all match the same.
- **Several words = all must appear**: `--buscar museo maritimo` requires both words.
- **Useful categories**: `salud`, `deportes`, `cultura`, `turismo`, `corporación municipal`, `seguridad ciudadana`, `servicios sociales`, `empleo y formación`.
- **Known reference people**: Jorge Suárez García (mayor), Jaime Oliver (Civil Protection), the councillors of PSOE, IU-IAS and PP…
- **Exit codes** (for scripts): `0` results found · `1` no results · `2` usage error.

## 6. Where do the data come from?
From the official pages consulted on 2026-12-12: `contacto`, `directorio-municipal`
(pages 1–4), `atencion-ciudadana`, `psoe`, `iu`, `pp`, `concejales-no-adscritos`,
`pleno-y-junta-de-gobierno`, `seguridad-ciudadana`, `sanidad`, `servicios-sociales`,
`centro-mayores` and `cultura` on `ayto-gozon.org`. Every CSV row keeps its source.

⚠️ The official site has minor inconsistencies (e.g. the “non-attached councillors” page
lists people whom the Plenary lists under the PP); the program warns about this in those
records. These are public institutional data: if they change at the council, update the CSV.

## 7. Updating the data (CSV)
`datos/contactos.csv` is plain text separated by `;` with 13 columns:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
- Edit it with any text editor. **Do not put `;` inside fields** (it would break the columns).
- Keep ids unique and the header untouched.
- The `.jar` and `.exe` embed a copy; when launching via the scripts, an external CSV
  (`--csv datos/contactos.csv`) takes precedence.

## 8. Build and test
```bash
bash scripts/probar.sh     # Linux: builds Java and .NET and runs ~25 checks
```
On Windows: `powershell -ExecutionPolicy Bypass -File scripts\probar.ps1`.
The tests cover: valid CSV (13 columns, unique ids), sample searches on both versions,
interactive mode, exit codes, and that jar/exe work without the external CSV.

## 9. Troubleshooting
| Problem | Solution |
|---|---|
| `java: command not found` | Install Java 17+ (`sudo apt install default-jre`). |
| `Permission denied` on Linux | `chmod +x paginas-amarillas-luanco.sh` |
| “CSV not found” | Run it from the project folder or pass `--csv datos/contactos.csv`. The jar/exe also embed the data. |
| PowerShell blocks the script | `powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 ...` |
| No results for something | Try without accents, singular, or check `--categorias` / `--listar` first. |
| A datum is outdated | Cross-check on `ayto-gozon.org` and fix `datos/contactos.csv` (see §7). |

## 10. Project layout
```
datos/contactos.csv              Database (56 contacts)
java_linux/…Luanco.java          Linux program (Java, no dependencies)
windows_dotnet/Program.cs        Windows program (.NET, no dependencies)
scripts/probar.sh | probar.ps1   Automatic tests
scripts/compilar.sh              Builds the jar (+ exe with --win)
scripts/crear_release.sh         Builds the release ZIP
scripts/mirror_sync.sh           Manual GitHub <-> GitLab sync
paginas-amarillas-luanco.sh      Linux launcher
buscar-luanco.cmd / .ps1         Windows launchers
```

## 11. Repositories and bidirectional mirror
Same code, automatically mirrored both ways:
- GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

Every GitHub push triggers `mirror-a-gitlab.yml` and every GitLab push triggers the
`mirror-a-github` job in `.gitlab-ci.yml`. Both compare the destination SHA before
pushing, so the mirror never loops. See `docs/MIRROR_VERIFICACION.md`.

---
*Built with public data from ayto-gozon.org (2026-12-12). If a phone or email changes, the source wins: report it or fix the CSV.*
