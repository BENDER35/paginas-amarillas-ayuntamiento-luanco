# Luankoko Udalaren Orri Horiak

> **Gozón**go Udalaren (hiriburua: **Luanco**, Asturias) **kontaktu-datuen eta erreferentziazko pertsonen** bilatzailea.
> [ayto-gozon.org](https://www.ayto-gozon.org) webgune publikoko datu ofizialak, **2026-12-12**an kontsultatuta (56 kontaktu).

**Hizkuntzak:** [Gaztelania](README.md) · [Ingelesa](README_english.md) · [Euskara](README_euskera.md) · [Bable / Asturiera](README_bable.md) — Gida didaktikoa: [Guia_euskera.md](Guia_euskera.md)

## Zer egiten du
- Testu libreko bilaketa eremu guztietan (izena, telefonoa, posta, helbidea, oharrak…), **azentuei eta maiuskulei jaramonik egin gabe**.
- **Erreferentziazko pertsonaren** (alkatea, zinegotziak, Babesa Zibileko arduraduna…), **kategoriaren**, **moten**, **telefonoaren** edo **id**aren araberako bilaketa.
- Argumenturik gabe **menu interaktiboa**; scriptetarako **komando-lerroa** (irteera-kodeak 0/1/2).
- **Internik gabe** funtzionatzen du: datuak `datos/contactos.csv` fitxategian, eta `.jar` eta `.exe` barruan ere bai.
- **Kanpoko mendekotasunik ez**: Java / .NET liburutegi estandarra bakarrik.

## Hasiera azkarra
**Linux (Java 17+):**
```bash
chmod +x paginas-amarillas-luanco.sh
./paginas-amarillas-luanco.sh                      # menu interaktiboa
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"
./paginas-amarillas-luanco.sh --categoria salud
```
**Windows (.NET — releaseko `.exe` autonomoa):**
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
```
Aukerak: `--buscar`, `--persona`, `--categoria`, `--tipo`, `--telefono`, `--id`, `--listar`, `--categorias`, `--csv <bidea>`, `--version`, `--help`. Hitz bakarrak `--buscar` esan nahi du.

## Deskarga
`v1.0.0` releaseak (GitHub/GitLab *Releases*) Linuxeko `.jar`, Windowseko `.exe`, datuak, abiarazleak eta dokumentazioa biltzen ditu. Egiaztatu `CHECKSUMS_SHA256.txt`rekin. Argibide osoak: [Guia_euskera.md](Guia_euskera.md).

## Konpilatu eta probatu
```bash
bash scripts/compilar.sh        # jar + tokiko .NET dll
bash scripts/compilar.sh --win  # + Windowseko exe autonomoa
bash scripts/probar.sh          # Java + .NET proba-suitea (interaktiboa, CSV, kodeak)
```

## Norabide biko ispilu GitHub ↔ GitLab
- **GitHub:** https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- **GitLab:** https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

GitHubeko push-eek `.github/workflows/mirror-a-gitlab.yml` aktibatzen dute; GitLabeko push-eek `.gitlab-ci.yml`ko `mirror-a-github` lana. Biek helmugako SHAa alderatzen dute lehenengo (begiztarik ez). Eskuzko sinkronizazioa: `bash scripts/mirror_sync.sh`. Ikus `docs/MIRROR_VERIFICACION.md`.

## Datuen oharrak
Iturri ofizialak (2026-12-12): `contacto`, `directorio-municipal` (1.–4. orriak), `atencion-ciudadana`, udal taldeak (`psoe`, `iu`, `pp`, `concejales-no-adscritos`), `pleno-y-junta-de-gobierno`, `seguridad-ciudadana`, `sanidad`, `servicios-sociales`, `centro-mayores`, `cultura`. Webguneak berak ez-adostasun txikiak ditu, fitxa egokietan adierazita. Nabarmenenak: zentralitxoa `985 88 35 08` · Plaza de la Villa s/n, 33440 Luanco · `informacion@ayto-gozon.org`.

## Lizentzia
MIT (ikus `LICENSE`). Kontaktuen datuak ayto-gozon.org-eko datu publiko instituzionalak dira.

---

## Lege-oharra

- **Izaki ez-ofiziala:** Proiektu hau herritarren ekimen informatiboa da, eta ez du loturarik datuak biltzen diren administrazio, erakunde edo enpresarekin. Ez da arreta edo tramiteetarako bide ofizial bat.
- **Egiazintasuna eta eguneratzea:** Datuak iturri publiko eta ofizialetatik datoz, hala adierazita dagoenean, baina akatsak izan ditzakete edo eguneratu gabe gelditu daitezke aurretiko abisurik gabe. Egiaztatu informazioa beti iturri ofizialean, erabilera ofizial edo garrantzitsuren aurretik.
- **Datu pertsonalak:** Harremanetarako datu publikoak bakarrik sartzen dira (kargu publikoak, zentralitako eta zerbitzuetako telefonoak, eta erakunde-webguneak). Kaltetutako pertsona bazara eta zure datuen zuzenketa, eguneratzea edo ezabatzea eskatu nahi baduzu, ireki *issue* bat biltegi honetan edo jarri harremanetan proiektuaren titularrarekin. Tratamendua (EB) 2016/679 Erregelamenduaren (DBEO/GDPR) eta 3/2018 Lege Organikoaren (LOPDGDD) arabera egiten da.
- **Jabetza intelektuala eta berrerabilpena:** Kodea `LICENSE` fitxategian adierazitako lizentziaren babesean banatzen da, halakorik badago. Hirugarrenen datuak eta edukiak dagozkien titularrenak dira, eta iturri bakoitzak argitaratutako baldintzak errespetatuz berrerabili behar dira (adibidez, open data baldintzak edo ODbL lizentzia, hala dagokionean).
- **Erantzukizuna:** Egilea ez da informazioaren erabileraz, horretan oinarritutako erabakietatik sortutako kalteez, ezta estekatutako guneetako edukiez ere erantzule egiten. Proiektu hau erabiltzeak lege-oharra onartzea dakar.
- **Larrialdiak eta curriculumak bidaltzea:** Ez erabili direktorio honetako telefonoak, helbide elektronikoak ezta helbideak ere larrialdietarako edo erakunderen edo enpresaren giza baliabideen sailera zure curriculuma bidaltzeko. Larrialdi-kasu batean deitu 112 zenbakira edo jarri harremanetan zuzenean dagokion zerbitzu ofizialarekin, eta zure curriculuma bidaltzeko erabili erakunde edo enpresa bakoitzaren lan-kanal ofizialak bakarrik. Proiektu hau informazio-direktorio bat baino ez da, eta ez da arreta, izapide edo langileen hautaketarako bide ofizial bat.

<!-- email-linkedin-v1.1.0 -->
## Posta elektronikoaren eta LinkedInen bidezko bilaketa (v1.1.0, 2026-12-13)

Serie honetako datu-base guztiek posta elektronikoaren eta LinkedIn kontuaren bidezko bilaketa onartzen dute. Mendekotasunik gabeko tresna komun:

```bash
python3 buscar_contactos.py --email testua
python3 buscar_contactos.py --linkedin enpresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

`email_verificacion` zutabeak posta bakoitzaren egoera erakusten du (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) eta `linkedin` zutabeak egiaztatutako enpresa orria dauka existitzen bada. Xehetasunak: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
