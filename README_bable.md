# Páxines marielles del conceyu de Lluanco

> Buscador de **datos de contautu y persones de referencia** del Conceyu de **Gozón** (capital: **Lluanco**, Asturies).
> Datos públicos oficiales de [ayto-gozon.org](https://www.ayto-gozon.org) consultaos el **2026-12-12** (56 contautos).

**Idiomes:** [Español](README.md) · [English](README_english.md) · [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md) — Guía didautiva: [Guia_bable.md](Guia_bable.md)

## Qué fai
- Busca por **testu llibre** en tolos campos (nome, teléfonu, corréu, direición, notes…), ignorando **acentos y mayúscules**.
- Busca por **persona de referencia** (alcalde, conceyales/conceyalas, responsable de Proteición Civil…), **categoría**, **tipu**, **teléfonu** o **id**.
- **Menú interactivo** ensin argumentos; **línea de comandos** pa scripts (códigos de salida 0/1/2).
- Funciona **ensin internet**: los datos van en `datos/contactos.csv` y tamién incrustados nel `.jar` y nel `.exe`.
- **Ensin dependencies** esternes: solo biblioteca estándar de Java / .NET.

## Usu rápidu
**Linux (Java 17+):**
```bash
chmod +x paginas-amarillas-luanco.sh
./paginas-amarillas-luanco.sh                      # menú interactivo
./paginas-amarillas-luanco.sh --buscar policia
./paginas-amarillas-luanco.sh --persona "Jorge Suarez"
./paginas-amarillas-luanco.sh --categoria salud
```
**Windows (.NET — exe autoconteníu na release):**
```bat
buscar-luanco.cmd
buscar-luanco.cmd --buscar policia
buscar-luanco.cmd --persona "Maria Aranzazu Pelaez"
```
Opciones: `--buscar`, `--persona`, `--categoria`, `--tipo`, `--telefono`, `--id`, `--listar`, `--categorias`, `--csv <ruta>`, `--version`, `--help`. Un testu sueltu equival a `--buscar`.

## Descarga
La release `v1.0.0` (pestaña *Releases* de GitHub y GitLab) inclúi el `.jar` de Linux, l'`.exe` de Windows, los datos, los llanzadores y esta documentación. Verifícala con `CHECKSUMS_SHA256.txt`. Instrucciones completes: [Guia_bable.md](Guia_bable.md).

## Compilar y probar
```bash
bash scripts/compilar.sh        # jar + dll .NET local
bash scripts/compilar.sh --win  # amás: exe Windows win-x64 autoconteníu
bash scripts/probar.sh          # batería de pruebes Java + .NET, interactivo y CSV
```

## Espeyu bidireccional GitHub ↔ GitLab
- **GitHub:** https://github.com/BENDER35/paginas-amarillas-ayuntamiento-luanco
- **GitLab:** https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-luanco

Los push en GitHub disparen `.github/workflows/mirror-a-gitlab.yml`; los de GitLab, el trabayu `mirror-a-github` de `.gitlab-ci.yml`. Dambos comparen el SHA de destín antes d'empobinar (ensin bucle). Sincronización manual: `bash scripts/mirror_sync.sh`. Detalle en `docs/MIRROR_VERIFICACION.md`.

## Notes sobre los datos
Fuentes oficiales (12-12-2026): `contacto`, `directorio-municipal` (páx. 1–4), `atencion-ciudadana`, grupos municipales (`psoe`, `iu`, `pp`, `concejales-no-adscritos`), `pleno-y-junta-de-gobierno`, `seguridad-ciudadana`, `sanidad`, `servicios-sociales`, `centro-mayores`, `cultura`. La propia web presenta discrepancies menores, señalaes nes fiches correspondientes. Destacáu: centralita `985 88 35 08` · Plaza de la Villa s/n, 33440 Lluanco · `informacion@ayto-gozon.org`.

## Llicencia
MIT (ver `LICENSE`). Los datos de contautu son datos públicos institucionales d'ayto-gozon.org.

---

## Avisu llegal

- **Carácter non oficial:** Esti proyeutu ye una iniciativa ciudadana ya informativa, ensin vinculación cola alministración, organismu o empresa de la que se recueyen los datos. Nun ye un canal oficial d'atención nin de tramitación.
- **Veracidá y actualización:** Los datos vienen de fontes públiques y oficiales cuando asina s'indica, pero pueden contener fallos o quedar desactualizaos ensin preavisu. Verifica siempre la información na fonte oficial enantes de cualquier usu oficial o relevante.
- **Datos personales:** Solo s'inclúin datos de contautu públicos (cargos, teléfonos de centralina/servicios y webs institucionales). Si yes una persona afeutada y quies solicitar la correición, actualización o eliminación de los tos datos, abre un *issue* nesti repositoriu o contauta cola persona titular del proyeutu. El tratamientu realízase conforme al Reglamentu (UE) 2016/679 (RGPD) y la Llei Orgánica 3/2018 (LOPDGDD).
- **Propiedá intelectual y reutilización:** El códigu distribúise baxo la llicencia indicada en `LICENSE`, si esiste. Los datos y conteníos de terceros pertenecen a los sos correspondientes titulares y tienen que reutilizase respetando les condiciones publicaes por cada fonte (por exemplu, términos d'*open data* o llicencia ODbL cuando proceda).
- **Responsabilidá:** La persona autora nun responde del usu que se faiga de la información nin de los daños derivaos de decisiones tomaes basándose nella, nin de los conteníos de los sitios enllazaos. L'usu d'esti proyeutu implica aceptar esti avisu.
- **Emerxencies y unviu de currículums:** Nun uses los teléfonos, correos electrónicos nin direiciones d'esti direutoriu pa casos d'emerxencia nin pa unviar el tos currículum al departamentu de recursos humanos de nengún organismu nin empresa. Nuna emerxencia llama al 112 o contauta direutamente col serviciu oficial correspondiente, y pa unviar el tos currículum usa namái los canales oficiales d'emplegu de cada organismu o empresa. Esti proyeutu ye namái un direutoriu informativu y nun ye un canal oficial d'atención, tramitación nin selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
