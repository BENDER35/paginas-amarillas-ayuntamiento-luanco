# Guía didautiva — Páxines marielles del conceyu de Lluanco

> **Páxines marielles del conceyu de Lluanco** (**Páginas Amarillas del Ayuntamiento de Luanco**) ye un
> programa de baldre pa buscar los datos de contautu (teléfonu, corréu, direición, web y horariu) y
> les persones de referencia del Conceyu de **Gozón**, que la so capital ye **Lluanco** (Asturies).
> Una vegada descargáu funciona **ensin internet**: los datos van dientro del programa.

- Datos: 56 contautos sacaos de la web oficial `ayto-gozon.org` el 12 d'avientu de 2026.
- Versiones: **Linux en Java** (`.jar`) y **Windows en .NET** (`.exe`).
- Idiomes d'esta guía: [Español](Guia_espanol.md) · [English](Guia_english.md) · [Euskera](Guia_euskera.md) · [Bable / Asturianu](Guia_bable.md)

---

## 1. ¿Qué preciso pa usalu?
| Sistema | Qué precises | Compruébalo |
|---|---|---|
| **Linux** | Java 17 o superior | Nún terminal: `java -version` |
| **Windows** | Nada más (l'`.exe` ye autoconteníu) o .NET 10 pa compilalu tu | `dotnet --version` (solo pa compilar) |

Si Java nun ta instaláu en Linux (Ubuntu/Debian):
```bash
sudo apt install default-jre   # o default-jdk si quies compilar
```

## 2. Descarga ya instalación
### Opción A — Release en ZIP (recomendada, nun téunica)
1. Descarga `PaginasAmarillasAyuntamientoLuanco-v1.0.0.zip` dende GitHub o GitLab (pestaña *Releases*).
2. Descomprimilu onde quies (por exemplu en `~/Documentos`).
3. En Linux da-y permisu d'execución al llanzador (solo la primera vegada):
   ```bash
   chmod +x paginas-amarillas-luanco.sh
   ```

### Opción B — Dende'l códigu (pa quien quier compilar)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco.git
cd paginas-amarillas-ayuntamiento-luanco
bash scripts/compilar.sh          # Java (.jar) + .NET (dll)
bash scripts/compilar.sh --win    # amás xenera l'.exe de Windows
```

## 3. Usu en Linux (Java)
### Mou interactivo (menú) — lo más senciellu
```bash
./paginas-amarillas-luanco.sh
# o, direutamente:
java -jar PaginasAmarillasAyuntamientoLuanco.jar
```
```
[1] Buscar  [2] Persona de referencia  [3] Listar todo  [4] Categorias  [5] Salir >
```
- `1` + un testu → busca esi testu en todos los campos.
- `2` + un nome → busca por persona de referencia o cargu.
- `3` → llista los 56 contautos con teléfonu y corréu.
- `4` → llista les categoríes (Salud, Cultura, Corporación municipal…).
- `5` → salir.

### Mou de comandos (útil pa facer scripts)
```bash
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"     # ensin acentos tamién funciona
./paginas-amarillas-luanco.sh --categoria salud
./paginas-amarillas-luanco.sh --telefono "985 88 35 08"
./paginas-amarillas-luanco.sh --id 34
./paginas-amarillas-luanco.sh --listar
./paginas-amarillas-luanco.sh --categorias
./paginas-amarillas-luanco.sh --help
```
Exemplu de salida:
```
[33] Policía Local de Luanco
  Tipo: Servicio esencial | Categoria: Seguridad ciudadana
  Telefono: 985 88 21 00 / 649 19 18 36 / 985 88 27 07
  Email: policialocal@ayto-gozon.org
  Direccion: Calle La Teya 4, 33440 Luanco (Gozón)
```

## 4. Usu en Windows (.NET)
Executa `PaginasAmarillasAyuntamientoLuanco.exe` (menú interactivo) o'l llanzador:
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
```
En PowerShell (si la política d'execución lo bloquia, usa primero una vegada):
```powershell
powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 --listar
```
Pa compilalu tu necesitas el SDK de .NET 10: `dotnet build windows_dotnet -c Release`.

## 5. Trucos de busca
- **Nun importa acentos nin mayúscules**: `policia`, `Policía` y `POLICÍA` atopen lo mesmo.
- **Varies pallabres = tienen qu'apaecer toes**: `--buscar museo maritimo` esixe dambes pallabres.
- **Categoríes útiles**: `salud`, `deportes`, `cultura`, `turismo`, `corporación municipal`, `seguridad ciudadana`, `servicios sociales`, `empleo y formación`.
- **Persones de referencia** conocíes: Jorge Suárez García (alcalde), Jaime Oliver (Proteición Civil), les conceyales y conceyales de PSOE, IU-IAS y PP…
- **Códigos de salida** (pa scripts): `0` hai resultados · `1` ensin resultados · `2` error d'usu.

## 6. ¿D'ónde vienen los datos?
De les páxines oficiales consultaes el 12-12-2026: `contacto`, `directorio-municipal`
(páxines 1 a 4), `atencion-ciudadana`, `psoe`, `iu`, `pp`, `concejales-no-adscritos`,
`pleno-y-junta-de-gobierno`, `seguridad-ciudadana`, `sanidad`, `servicios-sociales`,
`centro-mayores` y `cultura` de `ayto-gozon.org`. Cada fila del CSV guarda la so fonte.

⚠️ La web oficial tien dalguna discrepancia (p. ex. la páxina de «Concejales no adscritos»
cita persones que'l Plenu llista nel PP); el programa avísalu nes fiches d'esos contautos.
Son datos públicos institucionales: si camuden nel conceyu, actualiza'l CSV.

## 7. Anovar los datos (CSV)
L'archivu `datos/contactos.csv` ye testu planu separáu por `;` con 13 columnes:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
- Edítalu con cualquier editor de testu. **Nun metas `;` dientro de los campos** (rompería les columnes).
- Dexa l'`id` únicu y la cabecera intacta.
- L'`.jar` y l'`.exe` llevan una copia dientro; si edites el CSV esternu, los llanzadores
  usen primero'l CSV esternu (`--csv datos/contactos.csv`).

## 8. Compilar y probar
```bash
bash scripts/probar.sh     # Linux: compila Java y .NET y executa ~25 comprobaciones
```
En Windows: `powershell -ExecutionPolicy Bypass -File scripts\probar.ps1`.
Les pruebes cubren: CSV válidu (13 columnes, ids únicos), busques d'exemplu en dambes
versiones, mou interactivo, códigos de salida y que'l jar/exe funcionan ensin el CSV esternu.

## 9. Solución de problemes
| Problema | Solución |
|---|---|
| `java: command not found` | Instala Java 17+ (`sudo apt install default-jre`). |
| `Permission denied` en Linux | `chmod +x paginas-amarillas-luanco.sh` |
| «Nun s'atopa'l CSV indicáu» | Executa'l programa dende la carpeta del proyeutu o pasa `--csv datos/contactos.csv`. El jar/exe tamién traen los datos dientro. |
| PowerShell bloquia'l script | `powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 ...` |
| Ensin resultados pa daqué | Prueba ensin acentos, en singular, o mira primero `--categorias` y `--listar`. |
| Un datu ta desactualizáu | Contrástalu con `ayto-gozon.org` y corrige `datos/contactos.csv` (ver §7). |

## 10. Estructura del proyeutu
```
datos/contactos.csv              Base de datos (56 contautos)
java_linux/…Luanco.java          Programa pa Linux (Java, ensin dependencies)
windows_dotnet/Program.cs        Programa pa Windows (.NET, ensin dependencies)
scripts/probar.sh | probar.ps1   Pruebes automátiques
scripts/compilar.sh              Compila'l jar (+ exe con --win)
scripts/crear_release.sh         Crea'l ZIP de release
scripts/mirror_sync.sh           Sincroniza GitHub <-> GitLab a mano
paginas-amarillas-luanco.sh      Llanzador Linux
buscar-luanco.cmd / .ps1         Llanzadores Windows
```

## 11. Repositorios y espeyu bidireccional
El mesmo códigu, espeyáu automáticamente en dambos sentíos:
- GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

Cada push en GitHub dispara `mirror-a-gitlab.yml` y cada push en GitLab dispara'l trabayu
`mirror-a-github` de `.gitlab-ci.yml`. Dambos comparen el SHA de destín antes d'empobinar,
asina que l'espeyu nun entra en bucle. Verificación en `docs/MIRROR_VERIFICACION.md`.

---
*Fecho colos datos públicos d'ayto-gozon.org (12-12-2026). Si un teléfonu o corréu camuda, la fonte manda: avísalu o corrige'l CSV.*
