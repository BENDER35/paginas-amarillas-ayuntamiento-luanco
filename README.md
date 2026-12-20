# Páginas Amarillas del Ayuntamiento de Luanco

> Buscador de **datos de contacto y personas de referencia** del Ayuntamiento de **Gozón** (capital: **Luanco**, Asturias).
> Datos públicos oficiales de [ayto-gozon.org](https://www.ayto-gozon.org) consultados el **2026-12-12** (56 contactos).

**Idiomas / Languages / Hizkuntzak / Idiomes:** [Español](README.md) · [English](README_english.md) · [Euskara](README_euskera.md) · [Bable / Asturianu](README_bable.md) — Guía didáctica: [ES](Guia_espanol.md) · [EN](Guia_english.md) · [EU](Guia_euskera.md) · [BABLE](Guia_bable.md)

## ✨ Qué hace

- Busca por **texto libre** en todos los campos (nombre, teléfono, correo, dirección, notas…), ignorando **acentos y mayúsculas**.
- Busca por **persona de referencia** (alcalde, concejalas/concejales, responsable de Protección Civil…), por **categoría**, **tipo**, **teléfono** o **id**.
- Modo **interactivo** (menú) si se ejecuta sin argumentos; modo **línea de comandos** para scripts (códigos de salida 0/1/2).
- Funciona **sin internet**: los datos van en `datos/contactos.csv` y además incrustados en el `.jar` y en el `.exe`.
- **Sin dependencias** externas: solo biblioteca estándar de Java / .NET.

## 🚀 Uso rápido

**Linux (Java 17+):**
```bash
chmod +x paginas-amarillas-luanco.sh
./paginas-amarillas-luanco.sh                      # menú interactivo
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"
./paginas-amarillas-luanco.sh --categoria salud
./paginas-amarillas-luanco.sh --listar
```

**Windows (.NET — exe autocontenido en la release):**
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
PaginasAmarillasAyuntamientoLuanco.exe --listar
```

Ambas versiones aceptan: `--buscar`, `--persona`, `--categoria`, `--tipo`, `--telefono`, `--id`, `--listar`, `--categorias`, `--csv <ruta>`, `--version`, `--help`. Un texto suelto equivale a `--buscar`.

**Ejemplo:**
```
$ ./paginas-amarillas-luanco.sh --buscar policia
[33] Policía Local de Luanco
  Tipo: Servicio esencial | Categoria: Seguridad ciudadana
  Telefono: 985 88 21 00 / 649 19 18 36 / 985 88 27 07
  Email: policialocal@ayto-gozon.org
  Direccion: Calle La Teya 4, 33440 Luanco (Gozón)
```

## 📦 Descarga (release ZIP)

La release `v1.0.0` incluye el `.jar` (Linux), el `.exe` (Windows), los datos, los lanzadores y esta documentación. Está en la pestaña **Releases** de GitHub y GitLab. Verifícala con `CHECKSUMS_SHA256.txt`.

## 🛠️ Compilar y probar

```bash
bash scripts/compilar.sh        # jar + dll .NET local
bash scripts/compilar.sh --win  # además: exe Windows win-x64 autocontenido
bash scripts/probar.sh          # batería de pruebas Java + .NET, interactivo y CSV
```
Windows: `powershell -ExecutionPolicy Bypass -File scripts\probar.ps1`.

## 📂 Estructura

| Ruta | Contenido |
|---|---|
| `datos/contactos.csv` | 56 contactos (`;`, 13 columnas, con fuente por fila) |
| `java_linux/PaginasAmarillasAyuntamientoLuanco.java` | Versión Linux (Java 17+, un solo archivo) |
| `windows_dotnet/Program.cs` (+ `.csproj`, net10.0) | Versión Windows (.NET) |
| `scripts/` | `compilar.sh`, `probar.sh/.ps1`, `crear_release.sh`, `mirror_sync.sh`, `mirror_push.sh` |
| `paginas-amarillas-luanco.sh`, `buscar-luanco.cmd/.ps1` | Lanzadores |
| `Guia_*.md`, `README_*.md` | Documentación en ES / EN / EU / Bable |

Datos destacados: centralita `985 88 35 08` · Plaza de la Villa s/n, 33440 Luanco · `informacion@ayto-gozon.org` · Alcaldía `985 88 36 36` (Jorge Suárez García) · Policía Local `985 88 21 00`.

## 🔀 Mirror bidireccional GitHub ↔ GitLab

Este mismo código vive en dos sitios, **sincronizados automáticamente en ambos sentidos**:

- **GitHub:** https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- **GitLab:** https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

- Push en GitHub → workflow `.github/workflows/mirror-a-gitlab.yml` → GitLab.
- Push en GitLab → job `mirror-a-github` de `.gitlab-ci.yml` → GitHub, **más** el workflow programado cada 15 min `.github/workflows/espejo-gitlab-a-github-programado.yml` (respaldo si la cuota de runners de GitLab CI está agotada; solo fast-forward).
- Todos comparan el SHA destino antes de empujar (sin bucle). Sincronización manual: `bash scripts/mirror_sync.sh`. Detalle y evidencias en [`docs/MIRROR_VERIFICACION.md`](docs/MIRROR_VERIFICACION.md).

## 📝 Notas sobre los datos

Fuentes oficiales (12-12-2026): `contacto`, `directorio-municipal` (págs. 1–4), `atencion-ciudadana`, grupos municipales (`psoe`, `iu`, `pp`, `concejales-no-adscritos`), `pleno-y-junta-de-gobierno`, `seguridad-ciudadana`, `sanidad`, `servicios-sociales`, `centro-mayores`, `cultura`.
La propia web presenta discrepancias menores (p. ej. «no adscritos» frente al Pleno); el programa las señala en la ficha. Si un dato cambia en el ayuntamiento, manda la fuente: corrige `datos/contactos.csv`.

## 📄 Licencia

MIT (ver `LICENSE`). Los datos de contacto son datos públicos institucionales de ayto-gozon.org.

---

### English (summary)
Yellow Pages for the Luanco Town Council (Gozón, Asturias): offline search of official contact details and reference people. **Linux/Java** (`java -jar … --buscar policia`) and **Windows/.NET** (`buscar-luanco.cmd --persona "Jorge Suarez"`). Full guide in English: [Guia_english.md](Guia_english.md).

### Euskera (laburpena)
Luankoko Udalaren Orri Horiak (Gozón, Asturias): udal kontaktuen eta erreferentziazko pertsonen bilatzaile ofiziala, internik gabe. **Linux/Java** eta **Windows/.NET**. Gida osoa euskaraz: [Guia_euskera.md](Guia_euskera.md).

### Bable / Asturianu (resumen)
Páxines marielles del conceyu de Lluanco (Gozón, Asturies): buscador oficial de contautos y persones de referencia, ensin internet. **Linux/Java** y **Windows/.NET**. Guía completa en bable: [Guia_bable.md](Guia_bable.md).

---

## Aviso legal

- **Carácter no oficial:** Este proyecto es una iniciativa ciudadana e informativa, sin vinculación con la administración, organismo o empresa cuyos datos se recopilan. No es un canal oficial de atención ni de tramitación.
- **Veracidad y actualización:** Los datos proceden de fuentes públicas y oficiales cuando así se indica, pero pueden contener errores o quedar desactualizados sin previo aviso. Verifica siempre la información en la fuente oficial antes de cualquier uso oficial o relevante.
- **Datos personales:** Solo se incluyen datos de contacto públicos (cargos, teléfonos de centralita/servicios y webs institucionales). Si eres una persona afectada y quieres solicitar la corrección, actualización o eliminación de tus datos, abre un *issue* en este repositorio o contacta con la persona titular del proyecto. El tratamiento se realiza conforme al Reglamento (UE) 2016/679 (RGPD) y la Ley Orgánica 3/2018 (LOPDGDD).
- **Propiedad intelectual y reutilización:** El código se distribuye bajo la licencia indicada en `LICENSE`, si existe. Los datos y contenidos de terceros pertenecen a sus respectivos titulares y deben reutilizarse respetando las condiciones publicadas por cada fuente (por ejemplo, términos de *open data* o licencia ODbL cuando proceda).
- **Responsabilidad:** La persona autora no responde del uso que se haga de la información ni de los daños derivados de decisiones tomadas basándose en ella, ni de los contenidos de los sitios enlazados. El uso de este proyecto implica aceptar este aviso.
- **Emergencias y envío de currículums:** No utilices los teléfonos, correos electrónicos ni direcciones de este directorio para casos de emergencia ni para enviar tu currículum al departamento de recursos humanos de ningún organismo o empresa. En caso de emergencia llama al 112 o contacta directamente con el servicio oficial correspondiente, y para enviar tu currículum utiliza únicamente los canales oficiales de empleo de cada organismo o empresa. Este proyecto es solo un directorio informativo y no es un canal oficial de atención, tramitación ni selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Búsqueda por correo y LinkedIn (v1.1.0, 2026-12-13)

Todas las bases de datos de esta serie aceptan búsqueda por correo electrónico y por cuenta de LinkedIn. Herramienta común sin dependencias:

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` indica el estado de cada correo (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contiene la página corporativa verificada cuando existe. Detalle por repositorio: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Qué incluye (cuando aplica)
- `*-lowres-linux-x86_64.zip` / `.tar.gz`: paquete portable para Linux (incluye scripts `.py`/`.sh`, `.jar` Java si existe, y datos). Funciona en PCs antiguos con Linux 32/64-bit y pocos recursos.
- `*_lowres_amd64.deb`: paquete Debian/Ubuntu (amd64) que instala el contenido en `/opt/<app>/` y un lanzador en `/usr/local/bin/`.
- Para repos con Java: se incluye JAR ejecutable (`java -jar ...`) compatible con JRE 8+ (apto para equipos antiguos).
- Para repos con Python: script ejecutable con Python 3 (sin dependencias pesadas).
- Para repos con .NET: se incluye código fuente y se recomienda la build framework-dependent para bajo consumo; binarios self-contained solo en arquitecturas soportadas.

### Recomendaciones para equipos antiguos / bajos recursos
- Linux: usar el `.deb` o el `.tar.gz` portable. Preferir el JAR/script (mínimo consumo de RAM).
- Windows antiguo: usar el `.jar` con JRE 8+ o el `.exe` si se incluye.
- Evitar ejecutar varias búsquedas en paralelo; usar `--help` para opciones de límite.
- No requiere GPU ni servicios en segundo plano.
