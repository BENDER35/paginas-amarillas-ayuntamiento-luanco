# Guía didáctica — Páginas Amarillas del Ayuntamiento de Luanco

> **Páginas Amarillas del Ayuntamiento de Luanco** es un programa gratuito para buscar
> los datos de contacto (teléfono, correo, dirección, web y horario) y las personas
> de referencia del Ayuntamiento de **Gozón**, cuya capital es **Luanco** (Asturias).
> Funciona **sin internet** una vez descargado: los datos van dentro del programa.

- Datos: 56 contactos extraídos de la web oficial `ayto-gozon.org` el 12 de diciembre de 2026.
- Versiones: **Linux en Java** (`.jar`) y **Windows en .NET** (`.exe`).
- Idiomas de esta guía: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable / Asturianu](Guia_bable.md)

---

## 1. ¿Qué necesito para usarlo?

| Sistema | Qué necesitas | Comprobación |
|---|---|---|
| **Linux** | Java 17 o superior | En una terminal: `java -version` |
| **Windows** | Nada más (el `.exe` es autocontenido) o .NET 10 para compilar | `dotnet --version` (solo para compilar) |

Si Java no está instalado en Linux (Ubuntu/Debian):
```bash
sudo apt install default-jre   # o default-jdk si quieres compilar
```

## 2. Descarga e instalación

### Opción A — Release en ZIP (recomendada, no técnica)
1. Descarga `PaginasAmarillasAyuntamientoLuanco-v1.0.0.zip` desde GitHub o GitLab (pestaña *Releases*).
2. Descomprímelo donde quieras (por ejemplo `~/Documentos`).
3. En Linux dale permiso de ejecución al lanzador (solo la primera vez):
   ```bash
   chmod +x paginas-amarillas-luanco.sh
   ```

### Opción B — Desde el código (para quien quiera compilar)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco.git
cd paginas-amarillas-ayuntamiento-luanco
bash scripts/compilar.sh          # Java (.jar) + .NET (dll)
bash scripts/compilar.sh --win    # ademas genera el .exe de Windows
```

## 3. Uso en Linux (Java)

### Modo interactivo (menú) — lo más sencillo
```bash
./paginas-amarillas-luanco.sh
# o, directamente:
java -jar PaginasAmarillasAyuntamientoLuanco.jar
```
Verás un menú:
```
[1] Buscar  [2] Persona de referencia  [3] Listar todo  [4] Categorias  [5] Salir >
```
- `1` + un texto → busca ese texto en todos los campos.
- `2` + un nombre → busca por persona de referencia o cargo.
- `3` → lista los 56 contactos con teléfono y correo.
- `4` → lista las categorías (Salud, Cultura, Corporación municipal…).
- `5` → salir.

### Modo comandos (útil para hacer scripts)
```bash
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"     # sin acentos también funciona
./paginas-amarillas-luanco.sh --categoria salud
./paginas-amarillas-luanco.sh --telefono "985 88 35 08"
./paginas-amarillas-luanco.sh --id 34
./paginas-amarillas-luanco.sh --listar
./paginas-amarillas-luanco.sh --categorias
./paginas-amarillas-luanco.sh --help
```

Ejemplo de salida:
```
[33] Policía Local de Luanco
  Tipo: Servicio esencial | Categoria: Seguridad ciudadana
  Persona de referencia: Jefatura de Policía Local (Jefatura de Policía Local)
  Telefono: 985 88 21 00 / 649 19 18 36 / 985 88 27 07
  Email: policialocal@ayto-gozon.org
  Direccion: Calle La Teya 4, 33440 Luanco (Gozón)
```

## 4. Uso en Windows (.NET)

Ejecuta `PaginasAmarillasAyuntamientoLuanco.exe` (menú interactivo) o el lanzador:
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
```
En PowerShell (si tu política de ejecución lo bloquea, usa primero una vez):
```powershell
powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 --listar
```
Para compilar tú mismo necesitas el SDK de .NET 10: `dotnet build windows_dotnet -c Release`.

## 5. Trucos de búsqueda
- **Ignora acentos y mayúsculas**: `policia`, `Policía` y `POLICÍA` encuentran lo mismo.
- **Varias palabras = todas deben aparecer**: `--buscar museo maritimo` exige ambas palabras.
- **Categorías útiles**: `salud`, `deportes`, `cultura`, `turismo`, `corporación municipal`, `seguridad ciudadana`, `servicios sociales`, `empleo y formación`.
- **Personas de referencia** conocidas: Jorge Suárez García (alcalde), Jaime Oliver (Protección Civil), las concejalas y concejales de PSOE, IU-IAS y PP…
- **Códigos de salida** (para scripts): `0` hay resultados · `1` sin resultados · `2` error de uso.

## 6. ¿De dónde salen los datos?
De las páginas oficiales consultadas el 12-12-2026: `contacto`, `directorio-municipal`
(páginas 1 a 4), `atencion-ciudadana`, `psoe`, `iu`, `pp`, `concejales-no-adscritos`,
`pleno-y-junta-de-gobierno`, `seguridad-ciudadana`, `sanidad`, `servicios-sociales`,
`centro-mayores` y `cultura` de `ayto-gozon.org`. Cada fila del CSV guarda su fuente.

⚠️ La web oficial tiene alguna discrepancia (p. ej. la página de «Concejales no adscritos»
cita a personas que el Pleno lista en el PP); el programa lo avisa en la ficha de esos
contactos. Son datos públicos institucionales: si cambian en el ayuntamiento, actualiza el CSV.

## 7. Actualizar los datos (CSV)
El archivo `datos/contactos.csv` es texto plano separado por `;` con 13 columnas:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
- Edítalo con cualquier editor de texto. **No uses `;` dentro de los campos** (rompería las columnas).
- Deja el `id` único y la cabecera intacta.
- El `.jar` y el `.exe` llevan una copia dentro; si editas el CSV externo, los lanzadores
  usan primero el CSV externo (`--csv datos/contactos.csv`).

## 8. Compilar y probar
```bash
bash scripts/probar.sh     # Linux: compila Java y .NET y ejecuta ~25 comprobaciones
```
En Windows: `powershell -ExecutionPolicy Bypass -File scripts\probar.ps1`.
Las pruebas cubren: CSV válido (13 columnas, ids únicos), búsquedas de ejemplo en ambas
versiones, modo interactivo, códigos de salida y que el jar/exe funcionan sin el CSV externo.

## 9. Solución de problemas
| Problema | Solución |
|---|---|
| `java: command not found` | Instala Java 17+ (`sudo apt install default-jre`). |
| `Permission denied` en Linux | `chmod +x paginas-amarillas-luanco.sh` |
| «No se encuentra el CSV indicado» | Ejecuta el programa desde la carpeta del proyecto o pasa `--csv datos/contactos.csv`. El jar/exe también traen los datos dentro. |
| PowerShell bloquea el script | `powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 ...` |
| Sin resultados para algo | Prueba sin acentos, en singular, o mira `--categorias` y `--listar` primero. |
| Un dato está desactualizado | Contrasta con `ayto-gozon.org` y corrige `datos/contactos.csv` (ver §7). |

## 10. Estructura del proyecto
```
datos/contactos.csv              Base de datos (56 contactos)
java_linux/…Luanco.java          Programa para Linux (Java, sin dependencias)
windows_dotnet/Program.cs        Programa para Windows (.NET, sin dependencias)
scripts/probar.sh | probar.ps1   Pruebas automáticas
scripts/compilar.sh              Compila jar (+ exe con --win)
scripts/crear_release.sh         Crea el ZIP de release
scripts/mirror_sync.sh           Sincroniza GitHub <-> GitLab a mano
paginas-amarillas-luanco.sh      Lanzador Linux
buscar-luanco.cmd / .ps1         Lanzadores Windows
```

## 11. Repositorios y mirror bidireccional
Mismo código, espejado automáticamente en ambos sentidos:
- GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

Cada push en GitHub dispara `mirror-a-gitlab.yml` y cada push en GitLab dispara el job
`mirror-a-github` de `.gitlab-ci.yml`. Los dos comparan el SHA de destino antes de empujar,
así que el espejo no entra en bucle. Verificación en `docs/MIRROR_VERIFICACION.md`.

---
*Hecho con los datos públicos de ayto-gozon.org (12-12-2026). Si un teléfono o correo cambia, la fuente manda: avísalo o corrige el CSV.*
