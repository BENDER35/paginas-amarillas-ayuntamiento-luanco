# Gida didaktikoa — Luankoko Udalaren Orri Horiak

> **Luankoko Udalaren Orri Horiak** (**Páginas Amarillas del Ayuntamiento de Luanco**) doako programa bat da,
> **Gozón**go Udalaren (hiriburua **Luanco**, Asturias) kontaktu-datuak (telefonoa, posta elektronikoa,
> helbidea, webgunea eta ordutegia) eta erreferentziazko pertsonak bilatzeko. Behin deskargatuta
> **interneik gabe** funtzionatzen du: datuak programaren barruan doaz.

- Datuak: `ayto-gozon.org` webgune ofizialetik ateratako 56 kontaktu (2026-12-12an kontsultatuta).
- Bertsioak: **Linuxerako Java** (`.jar`) eta **Windowserako .NET** (`.exe`).
- Gidaren hizkuntzak: [Gaztelania](Guia_espanol.md) · [Ingelesa](Guia_english.md) · [Euskara](Guia_euskera.md) · [Bable / Asturiera](Guia_bable.md)

---

## 1. Zer behar dut?
| Sistema | Beharrezkoa | Egiaztatu |
|---|---|---|
| **Linux** | Java 17 edo berriagoa | Terminal batean: `java -version` |
| **Windows** | Ezertxo ere ez (`.exe`a nahikoa da); .NET 10 bakarrik zuk zeuk konpilatzeko | `dotnet --version` |

Linuxen Java instalatuta ez badago (Ubuntu/Debian):
```bash
sudo apt install default-jre   # edo default-jdk konpilatu nahi baduzu
```

## 2. Deskarga eta instalazioa
### A aukera — ZIP releasea (gomendatua, teknikorik ez)
1. Deskargatu `PaginasAmarillasAyuntamientoLuanco-v1.0.0.zip` GitHub edo GitLabetik (*Releases*).
2. Deskonprimitu nahi duzun lekuan (adibidez `~/Dokumentoak`).
3. Linuxen, eman exekuzio-baimena abiarazleari (behin bakarrik):
   ```bash
   chmod +x paginas-amarillas-luanco.sh
   ```

### B aukera — Iturritik (konpilatu nahi baduzu)
```bash
git clone https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco.git
cd paginas-amarillas-ayuntamiento-luanco
bash scripts/compilar.sh          # Java (.jar) + .NET (dll)
bash scripts/compilar.sh --win    # Windowseko .exe ere sortzen du
```

## 3. Linuxen erabilera (Java)
### Menu interaktiboa — modurik errazena
```bash
./paginas-amarillas-luanco.sh
# edo zuzenean:
java -jar PaginasAmarillasAyuntamientoLuanco.jar
```
```
[1] Buscar  [2] Persona de referencia  [3] Listar todo  [4] Categorias  [5] Salir >
```
- `1` + testu bat → testu hori eremu guztietan bilatzen du.
- `2` + izen bat → erreferentziazko pertsonaren edo karguaren arabera bilatzen du.
- `3` → 56 kontaktuak telefono eta posta elektronikoarekin zerrendatzen ditu.
- `4` → kategoriak zerrendatzen ditu (Osasuna, Kultura, Udal Korporazioa…).
- `5` → irten.

### Komando-lerroa (scriptetarako baliagarria)
```bash
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"     # azenturik gabe ere funtzionatzen du
./paginas-amarillas-luanco.sh --categoria salud
./paginas-amarillas-luanco.sh --telefono "985 88 35 08"
./paginas-amarillas-luanco.sh --id 34
./paginas-amarillas-luanco.sh --listar
./paginas-amarillas-luanco.sh --categorias
./paginas-amarillas-luanco.sh --help
```
Irteeraren adibidea:
```
[33] Policía Local de Luanco
  Tipo: Servicio esencial | Categoria: Seguridad ciudadana
  Telefono: 985 88 21 00 / 649 19 18 36 / 985 88 27 07
  Email: policialocal@ayto-gozon.org
  Direccion: Calle La Teya 4, 33440 Luanco (Gozón)
```

## 4. Hasiera batean Windowsen erabilera (.NET)
Exekutatu `PaginasAmarillasAyuntamientoLuanco.exe` (menu interaktiboa) edo abiarazlea:
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
```
PowerShellen (exekuzio-politikak blokeatzen badu, erabili behin hau):
```powershell
powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 --listar
```
Zuk zeuk konpilatzeko .NET 10 SDKa behar duzu: `dotnet build windows_dotnet -c Release`.

## 5. Bilaketa-trukua
- **Azentuak eta maiuskulak bereizten ditu**: `policia`, `Policía` eta `POLICÍA` gauza bera aurkitzen dute.
- **Hitz bat baino gehiago = denek agertu behar dute**: `--buscar museo maritimo` bi hitzak eskatzen ditu.
- **Kategoria baliagarriak**: `salud`, `deportes`, `cultura`, `turismo`, `corporación municipal`, `seguridad ciudadana`, `servicios sociales`, `empleo y formación`.
- **Erreferentziazko pertsona ezagunak**: Jorge Suárez García (alkatea), Jaime Oliver (Babesa Zibila), PSOE, IU-IAS eta PPko zinegotziak…
- **Irteerako kodeak** (scriptetarako): `0` emaitzak daude · `1` emaitzarik ez · `2` erabilera-errorea.

## 6. Nondik datoz datuak?
2026-12-12an kontsultatutako orri ofizialetatik: `contacto`, `directorio-municipal` (1–4. orriak),
`atencion-ciudadana`, `psoe`, `iu`, `pp`, `concejales-no-adscritos`, `pleno-y-junta-de-gobierno`,
`seguridad-ciudadana`, `sanidad`, `servicios-sociales`, `centro-mayores` eta `cultura`
(`ayto-gozon.org`). CSVko errenkada bakoitzak bere iturria gordetzen du.

⚠️ Webgune ofizialak baditu ez-adostasunak (adibidez, «Concejales no adscritos» orriak PPn
zerrendatutako pertsonak aipatzen ditu); programak horren berri ematen du kontaktu horien
fitxetan. Datu publiko instituzionalak dira: udaletxean aldatzen badira, eguneratu CSVa.

## 7. Datuak eguneratzea (CSV)
`datos/contactos.csv` testu arrunta da, `;`ez bereizita, 13 zutabetan:
`id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente`
- Editatu edozein testu-editorekin. **Ez jarri `;` eremuen barruan** (zutabak hautsiko lituzke).
- Mantendu `id`ak bakarrak eta goiburua ukitu gabe.
- `.jar`ak eta `.exe`ak kopia bat daramate barruan; abiarazleen bidez abiaraztean, kanpoko
  CSVak du lehentasuna (`--csv datos/contactos.csv`).

## 8. Konpilatu eta probatu
```bash
bash scripts/probar.sh     # Linux: Java eta .NET konpilatzen ditu eta ~25 egiaztapen egiten ditu
```
Windowsen: `powershell -ExecutionPolicy Bypass -File scripts\probar.ps1`.
Probeek hau estaltzen dute: CSV baliozkoa (13 zutaba, id bakarrak), adibidezko bilaketak bi
bertsioetan, menu interaktiboa, irteerako kodeak, eta jar/exea kanpoko CSVrik gabe dabiltzala.

## 9. Arazoak konpontzea
| Arazoa | Irtenbidea |
|---|---|
| `java: command not found` | Instalatu Java 17+ (`sudo apt install default-jre`). |
| `Permission denied` Linuxen | `chmod +x paginas-amarillas-luanco.sh` |
| «CSV ez da aurkitu» | Exekutatu programa proiektuaren karpetatik edo pasa `--csv datos/contactos.csv`. Jar/exeak datuak barruan ere badituzte. |
| PowerShelleko scripta blokeatuta | `powershell -ExecutionPolicy Bypass -File .\buscar-luanco.ps1 ...` |
| Ezer ez aurkitu zerbaitentzat | Saiatu azenturik gabe, singularrean, edo begiratu lehenengo `--categorias` / `--listar`. |
| Datu bat zaharkituta dago | Egiaztatu `ayto-gozon.org`en eta zuzendu `datos/contactos.csv` (§7). |

## 10. Proiektuaren egitura
```
datos/contactos.csv              Datu-basea (56 kontaktu)
java_linux/…Luanco.java          Linuxerako programa (Java, mendekotasunik gabe)
windows_dotnet/Program.cs        Windowserako programa (.NET, mendekotasunik gabe)
scripts/probar.sh | probar.ps1   Proba automatikoak
scripts/compilar.sh              Jarra konpilatzen du (+ exe --win rekin)
scripts/crear_release.sh         Release ZIPa sortzen du
scripts/mirror_sync.sh           GitHub <-> GitLab eskuz sinkronizatzen du
paginas-amarillas-luanco.sh      Linuxeko abiarazlea
buscar-luanco.cmd / .ps1         Windowseko abiarazleak
```

## 11. Biltegiak eta norabide biko ispilua
Kode bera, bi norabideetan automatikoki ispilatuta:
- GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

GitHubeko push bakoitzak `mirror-a-gitlab.yml` aktibatzen du, eta GitLabeko push bakoitzak
`.gitlab-ci.yml`ko `mirror-a-github` lana. Biek helmugako SHAa alderatzen dute bultzatu
aurretik, beraz ispilua ez da begiztan sartzen. Egiaztapena: `docs/MIRROR_VERIFICACION.md`.

---
*ayto-gozon.org-eko datu publikoekin egina (2026-12-12). Telefono edo posta bat aldatzen bada, iturriak du azken hitza: jakinarazi edo zuzendu CSVa.*
