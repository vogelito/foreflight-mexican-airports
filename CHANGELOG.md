# Changelog

All notable changes to the ForeFlight Mexican Airports Custom Pack will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.7] - 2026-12-30

### Changed

**Updated to December 2026 AFAC Database**
- Source file: `aeropuertos-y-aerodromos-pub-161226-16122026.xlsx` (was `aerodromos-helipuertos-pub-280926-29092026.xlsx`)
- Published: data as of December 16, 2026 (was September 28, 2026)
- Total entries: 2,202 (was 2,192) - net +10 facilities; 2,118 placemarks (was 2,109)
- Note: AFAC's filename now starts with `aeropuertos-y-aerodromos` instead of `aerodromos-helipuertos`

**KMZ Filenames**
- Updated from "09-26" to "12-26" to reflect December 2026 data
- `FEMPPA Apts 12-26.kmz` (was `FEMPPA Apts 09-26.kmz`)
- `FEMPPA Heli 12-26.kmz` (was `FEMPPA Heli 09-26.kmz`)

**Distribution Package**
- Updated from `FEMPPA-Mexican-Airports-v2.6.zip` to `FEMPPA-Mexican-Airports-v2.7.zip`

### Added

**Critical Aircraft is back**
- AFAC restored the `AERONAVE CRITICA` column, and popups show the "Critical Aircraft" row again
- Generic Spanish entries are translated (e.g. `NO ESPECIFICADA` → "Not Specified", `MONOMOTORES FUMIGADORES` → "Single-engine Crop Dusters"); aircraft model names are shown as-is

**Naval Air Bases**
- New aerodrome type `B.A.N.` (Base Aeronaval) → "Naval Air Base", shown in the Airports layer with the aerodrome icon
- XLPE La Pesca and XTUY Tulum, both status "Military" (grey icon), with a NOTAM closing them to civil operations

**New Translations**
- Surface type `PAVIMENTADA` → "Paved" (XTUY)
- `NO APLICA` → "Not Applicable" for issue date, permit duration and expiration date

### Facility Changes (September 28 → December 16, 2026)

This is every row that differs between the two AFAC files: 10 added, 0 removed, 59 changed. Rows were matched by AFAC file number (NO. DE EXPEDIENTE). The restored Critical Aircraft column isn't counted as a change. Statuses use the pack's English translations; dates are YYYY-MM-DD.

**⚠️ Reassigned identifiers.** AFAC took the designator away from four existing entries and gave each code to a new facility. If you search for these identifiers, you now get a different place:

| Identifier | September 2026 | December 2026 |
|---|---|---|
| XHSO | Helipuerto Sefuver (HP 259, Veracruz) | Plaza Carso II (HP-2213, Ciudad de México) |
| XTRR | El Terrero (SP 847, Sonora) | Terraire (SP-2214, Sinaloa) |
| XHCA | El Conchal (HP 1246, Veracruz) | Centro de Atención y de Servicios para el Pueblo (HP 2211, Hidalgo) |
| XHDG | Dirección General de Seguridad Pública (HP 1399, Chihuahua) | Sandunga (SP 2207, Campeche) |

The four old facilities now have no designator and appear on the map under their name. They had no other changes.

#### New Facilities (10)

| ID | Name | State | Type | Status | Notes |
|---|---|---|---|---|---|
| XHKC | Punto Central | Nuevo León | Heliport | In Process | |
| XHCA | Centro de Atención y de Servicios para el Pueblo | Hidalgo | Heliport | In Process | Reused identifier (see above) |
| XHSO | Plaza Carso II | Ciudad de México | Heliport | In Process | Reused identifier (see above) |
| XHDG | Sandunga | Campeche | Heliplatform | In Process | Reused identifier (see above) |
| XGMY | Guacamayas | Chiapas | Aerodrome | In Process | |
| XCHD | Cañón 1 | Coahuila | Aerodrome | In Process | **Not on the map**: AFAC published no coordinates |
| XSBD | San Bernardo | Durango | Aerodrome | In Process | Third-party service (diamond) |
| XTRR | Terraire | Sinaloa | Aerodrome | In Process | Third-party service (diamond); reused identifier (see above) |
| XLPE | La Pesca Base Aeronaval | Tamaulipas | Naval Air Base | Military | NOTAM: closed to civil operations |
| XTUY | Tulum Base Aeronaval | Quintana Roo | Naval Air Base | Military | NOTAM: closed to civil operations |

#### Status Changes (18): icon color changes

**Now Active (green), 10.** All of these now have a full permit:

| ID | Name | State | Was | Permit |
|---|---|---|---|---|
| XTZA | Tamazula | Durango | In Process (180-day permit, expired 2025-12-30) | Issued 2025-08-13, 14 years, expires 2039-04-30 |
| XHBW | Corporativo GBM | Ciudad de México | Inoperative (180-day permit, expired 2008-03-18) | Issued 2018-03-28, 15 years, expires 2033-03-28 |
| XPGL | El Pedregal | Baja California | In Process (180-day permit, expired 2022-04-26) | Issued 2022-06-09, 15 years, expires 2037-06-09 |
| XXIO | Loma Colorada | Sinaloa | In Process (180-day permit, expired 2026-01-31) | Issued 2026-03-13, 15 years, expires 2041-03-13 |
| XCHS | Chinipas | Chihuahua | In Process (Not Authorized) | Issued 2023-08-01, 15 years, expires 2038-08-01 |
| XFSA | Albatros (antes Francisco Sarabia) | Durango | In Process (Not Authorized) | Issued 2026-06-05, 15 years, expires 2041-01-28 |
| XHSU | Hospital Star Médica Querétaro | Querétaro | In Process (180-day permit, expired 2026-06-16) | Issued 2026-05-21, 12 years, expires 2038-10-31 |
| XTRQ | Terreros | Durango | In Process (180-day permit, expired 2025-08-24) | Issued 2025-08-13, 14 years, expires "30-04-20239"* |
| XHZJ | Torre Churubusco | Ciudad de México | In Process (180-day permit, expired 2025-11-15) | Issued 2026-06-09, 13 years, expires 2039-09-05 |
| XHDV | Árbol Grande | Campeche | In Process (180-day permit, expired 2026-01-14) | Issued 2026-05-11, 15 years, expires 2041-05-11 |

\* That's a typo in AFAC's file, almost certainly 2039-04-30 (the month and year columns say April 2039). The popup shows it as published.

**Now In Process (yellow), 6:**

| ID | Name | State | Was | Other changes |
|---|---|---|---|---|
| XSMA | San Miguel de Allende | Guanajuato | Inoperative | New owner: Municipio de San Miguel de Allende (was Amigos de la Aviación AC). Elevation 2040 → 2042 m. Latitude seconds 30.4 → 29.88, longitude seconds 9.8 → 9.11. Runway 1563.06 × 49 m → 1520 × 19.65 m. Surface Dirt → Asphalt |
| XCPQ | Copalquín | Durango | Inoperative | New owner: Municipio de Tamazula (was Héctor Rubio Orona). Elevation 1157 → 1166 m. Latitude seconds 6.87 → 7, longitude seconds 48.98 → 50. Runway orientation Not Applicable → 02/20. Runway 360 × 16 m → 315 × 8 m. Coordination airport Durango → Culiacán |
| XRFB | Los Ajos | Coahuila | Active | Name now "Los Ajos (Fallecimiento del titular)" (owner deceased). Active? Yes → No |
| XESL | El Sauzal | Chihuahua | Active | Active? Yes → No |
| XHFR | Magnocentro 26 | Estado de México | Active | Active? Yes → No |
| XHVK | Villa Ángeles III | Morelos | Active | Active? Yes → No |

**Now inactive (grey), 2:**

| ID | Name | State | Was | Now |
|---|---|---|---|---|
| XLAR | Península de los Sueños | Baja California Sur | Active | Inoperative (Owner Renunciation). Name now "Península de los Sueños (Renuncia del titular)". Active? Yes → No |
| XSIG | San Ignacio | Sinaloa | In Process | Inoperative |

#### Third-Party Service Changes (11): icon shape changes

Now Private and Third-Party Service (circle → diamond), 10:
- XGRN Aeropuerto Regional de Guerrero Negro (Baja California)
- XLCS Las Cruces (Baja California Sur)
- XEPM El Palmar (Coahuila)
- XRCX Rancho San Cristóbal (Baja California Sur)
- XVAE Vista Alegre (Tamaulipas)
- XBAI Bacis (Durango)
- XRGZ Rincón de los Garza (Coahuila)
- XSPA Huizopa de Dolores (Chihuahua)
- XDDD Ganadería 21 de Enero (Tamaulipas)
- XSBY Scorpion Bay (Baja California Sur)

Now Private Service only (diamond → circle), 1:
- XSQA San Pedro de la Cueva (Sonora)

#### Permit Renewals Without a Status Change (2)

Both keep the status "In Process (Private and Third-Party Service Permit)" and its yellow diamond:
- XMUZ Múzquiz (Coahuila): new 180-day permit issued 2026-09-20, expires 2027-03-20 (was 2025-09-19 to 2026-03-19). Active? No → Yes
- XCUC Constitucionalista (Coahuila): new 180-day permit issued 2026-09-20, expires 2027-03-20 (was 2026-04-15 to 2026-10-15)

#### Location and Runway Corrections (2)

- XHVW Residencial Puerto Morelos (Quintana Roo): elevation now 5 m (was blank). Latitude seconds 24 → 23.4, longitude seconds 41 → 40.58
- XSMW Rancho Santa Mónica (Chihuahua): runway surface Dirt → Asphalt

(XSMA and XCPQ also have location and runway changes; they're listed under status changes above.)

#### Aerodrome Type Reclassifications (22)

These don't change the map: all stay in the Heliports layer with the same icon.

Heliport Platform (`PLATAFORMA-HELIPUERTO`) → Heliplatform (`HELIPLATAFORMA`), 18 offshore platforms:
- XHII Centenario GR (Veracruz)
- XHIJ Bicentenario (Veracruz)
- XHPR Safe Regency (Campeche)
- XHJU Júpiter I (Campeche)
- XHSY Safe Hibernia (Campeche)
- XHBN Plataforma Autoelevable Grijalva (Campeche)
- XHBO Plataforma Autoelevable Tonalá (Campeche)
- XHBP Plataforma Autoelevable Pánuco (Campeche)
- XHBQ Plataforma Autoelevable Tuxpan (Campeche)
- XHIP Independencia I (Campeche)
- XHRR Cantarell I (Tabasco)
- XHRS Cantarell II (Tabasco)
- XHUI Semi 1 (Campeche)
- XHEB Semi 2 (Campeche)
- XHJZ JAP Driller 1 (Tabasco)
- XHJQ Jindal Pioneer (Tabasco)
- XHWN Amoca WHP 1 (Tabasco)
- XHSH Titania FE (Campeche)

Heliplatform (`HELIPLATAFORMA`) → Heliport (Boat) (`BARCO-HELIPUERTO`), 4 vessels:
- XHTU Tehuana (Campeche)
- XHKA La Bamba (Campeche)
- XHWG Blue Giant (Campeche)
- XHWY Blue Stingray (Campeche)

### Technical Changes

**Schema change**: December 2026 has 33 columns (was 32). `AERONAVE CRITICA` is back at column 24, which shifts every later column right by one: Issue Date is now 25 and Status is 31 (was 30). The column mapping in the build script was updated to match.

### Data Source

**AFAC (Agencia Federal de Aviación Civil) Aerodrome Database**
- File: `aeropuertos-y-aerodromos-pub-161226-16122026.xlsx`
- Published: December 16, 2026
- Entries: 2,202 Mexican facilities
- Columns: 33
- Source: https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos

### Installation

**Upgrading from a previous version:**
1. In ForeFlight, go to More > Content
2. Find the old FEMPPA pack, swipe left and delete it
3. Download `FEMPPA-Mexican-Airports-v2.7.zip`
4. Transfer to your device and open ForeFlight > More > Content > Import
5. Select the ZIP file to import
6. Toggle layers: Map > Layers > FEMPPA Mexican Airports / FEMPPA Mexican Heliports

> **Note:** ForeFlight does not support in-place pack updates — always delete the old pack first to avoid duplicates.

**Optional:** Disable auto-zoom in More > Settings > Layer Selector > Auto-Zoom to Custom Content

## [2.6] - 2026-10-24

Same September 2026 AFAC data as 2.5 (2,192 entries), plus third-party service icons and translation fixes. 2.5 was tagged but never published as a release; 2.6 is the first published release with the September 2026 data.

### Added

**Third-Party Service Icons**
- Aerodromes and heliports with a third-party service permit (`SERVICIO PARTICULAR Y A TERCEROS`) now use a **diamond** icon instead of a circle, in the same status colors (green active, yellow in process, grey inactive)
- 97 entries use the diamond (76 aerodromes, 20 heliports, 1 combined aerodrome-heliport)
- New popup row: "Third-Party Services: Yes/No"

### Fixed

**Wrong icon colors**: three entries with qualified statuses fell through to the grey inactive icon
- XRCF Aeropista de la Región Carbonífera, `VIGENTE (EN TRAMITE PARA LA PRESTACION DE SERV. A TERCEROS)`: now green ("Active (Third-Party Service Permit in Process)")
- XMUZ Múzquiz and XCUC Constitucionalista, `EN TRAMITE DE UN PERMISO DE SERV. PARTICULAR Y A TERCEROS`: now yellow ("In Process (Private and Third-Party Service Permit)")

**Missing translation**
- `INOPERATIVO (FALLECIMIENTO DEL TITULAR)` → "Inoperative (Owner's Death)" (XLUN La Luna, XMGS Los Mangos)

### Technical Changes

- The build now reports every spreadsheet value missing from the translation maps as its last output and exits with status 1, so untranslated AFAC terms can't ship unnoticed
- Icon color is chosen by status prefix ("Active…", "In Process…") instead of exact match
- KMZ filenames unchanged from 2.5 (`FEMPPA Apts 09-26.kmz`, `FEMPPA Heli 09-26.kmz`); distribution package is `FEMPPA-Mexican-Airports-v2.6.zip`

### Installation

In ForeFlight, delete the old FEMPPA pack first (More > Content, swipe left), then import `FEMPPA-Mexican-Airports-v2.6.zip`.

## [2.5] - 2026-10-24

### Changed

**Updated to September 2026 AFAC Database**
- Source file: `aerodromos-helipuertos-pub-280926-29092026.xlsx` (was `aerodromo-helipuertos-pub-290726.xlsx`)
- Published: September 29, 2026, data as of September 28, 2026 (was July 29, 2026)
- Total entries: 2,192 (was 2,186) - net +6 facilities
- Note: AFAC's filename is back to the `aerodromos-helipuertos-pub-DDMMYY-DDMMYYYY` form

**KMZ Filenames**
- Updated from "07-26" to "09-26" to reflect September 2026 data
- `FEMPPA Apts 09-26.kmz` (was `FEMPPA Apts 07-26.kmz`)
- `FEMPPA Heli 09-26.kmz` (was `FEMPPA Heli 07-26.kmz`)

**Distribution Package**
- Updated from `FEMPPA-Mexican-Airports-v2.4.zip` to `FEMPPA-Mexican-Airports-v2.5.zip`

### Added

**New Translations**
- Surface type `ACERO` → "Steel" (offshore heliports HWG Blue Giant and HWY Blue Stingray)
- Status `CERRADO TEMPORALMENTE POR NOTAM` → "Temporarily Closed by NOTAM" (ZON El Corazón; shown with the inactive icon)

### Technical Changes

**No schema change** — September 2026 uses the same 32-column layout as April and July 2026 (AERONAVE CRITICA still absent, Status at column 30). No column-mapping changes were required in the build script.

### Data Source

**AFAC (Agencia Federal de Aviación Civil) Aerodrome Database**
- File: `aerodromos-helipuertos-pub-280926-29092026.xlsx`
- Published: September 29, 2026
- Entries: 2,192 Mexican facilities
- Columns: 32
- Source: https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos

### Installation

**Upgrading from a previous version:**
1. In ForeFlight, go to More > Content
2. Find the old FEMPPA pack, swipe left and delete it
3. Download `FEMPPA-Mexican-Airports-v2.5.zip`
4. Transfer to your device and open ForeFlight > More > Content > Import
5. Select the ZIP file to import
6. Toggle layers: Map > Layers > FEMPPA Mexican Airports / FEMPPA Mexican Heliports

> **Note:** ForeFlight does not support in-place pack updates — always delete the old pack first to avoid duplicates.

**Optional:** Disable auto-zoom in More > Settings > Layer Selector > Auto-Zoom to Custom Content

## [2.4] - 2026-07-31

### Changed

**Updated to July 2026 AFAC Database**
- Source file: `aerodromo-helipuertos-pub-290726.xlsx` (was `aerodromos-y-helipuertos-pub-210426.xlsx`)
- Published: July 29, 2026 (was April 21, 2026)
- Total entries: 2,186 (was 2,177) - net +9 facilities
- Note: AFAC reverted the filename to the hyphenated `aerodromo-helipuertos` form (no "y")

**KMZ Filenames**
- Updated from "04-26" to "07-26" to reflect July 2026 data
- `FEMPPA Apts 07-26.kmz` (was `FEMPPA Apts 04-26.kmz`)
- `FEMPPA Heli 07-26.kmz` (was `FEMPPA Heli 04-26.kmz`)

**Distribution Package**
- Updated from `FEMPPA-Mexican-Airports-v2.3.zip` to `FEMPPA-Mexican-Airports-v2.4.zip`

### Technical Changes

**No schema change** — July 2026 uses the same 32-column layout as April 2026 (AERONAVE CRITICA still absent, Status at column 30). No column-mapping changes were required in the build script.

### Data Source

**AFAC (Agencia Federal de Aviación Civil) Aerodrome Database**
- File: `aerodromo-helipuertos-pub-290726.xlsx`
- Published: July 29, 2026
- Entries: 2,186 Mexican facilities
- Columns: 32
- Source: https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos

### Installation

**Upgrading from a previous version:**
1. In ForeFlight, go to More > Content
2. Find the old FEMPPA pack, swipe left and delete it
3. Download `FEMPPA-Mexican-Airports-v2.4.zip`
4. Transfer to your device and open ForeFlight > More > Content > Import
5. Select the ZIP file to import
6. Toggle layers: Map > Layers > FEMPPA Mexican Airports / FEMPPA Mexican Heliports

> **Note:** ForeFlight does not support in-place pack updates — always delete the old pack first to avoid duplicates.

**Optional:** Disable auto-zoom in More > Settings > Layer Selector > Auto-Zoom to Custom Content

## [2.3] - 2026-04-29

### Changed

**Updated to April 2026 AFAC Database**
- Source file: `aerodromos-y-helipuertos-pub-210426.xlsx` (was `aerodromos-helipuertos-pub-020326.xlsx`)
- Published: April 21, 2026 (was March 2, 2026)
- Total entries: 2,177 (was 2,174) - net +3 facilities
- Note: AFAC renamed their file slightly (`aerodromos-y-helipuertos` with "y" vs prior hyphen format)

**KMZ Filenames**
- Updated from "03-26" to "04-26" to reflect April 2026 data
- `FEMPPA Apts 04-26.kmz` (was `FEMPPA Apts 03-26.kmz`)
- `FEMPPA Heli 04-26.kmz` (was `FEMPPA Heli 03-26.kmz`)

**Distribution Package**
- Updated from `FEMPPA-Mexican-Airports-v2.2.zip` to `FEMPPA-Mexican-Airports-v2.3.zip`

### Technical Changes

**Database Schema Change (32-column format)**
- AERONAVE CRITICA (Critical Aircraft) removed again — was restored in March 2026, absent again in April 2026
- All columns after index 23 shift left by 1 vs v2.2:
  - Issue Date: column 25 → 24
  - Permit Duration: column 26 → 25
  - Expiration Date: column 27 → 26
  - MES (Month): column 28 → 27
  - AÑO (Year): column 29 → 28
  - Active?: column 30 → 29
  - **Status (SITUACIÓN): column 31 → 30** (critical for icon color assignment)
  - Coordination Airport: column 32 → 31
- MES and AÑO remain present (unlike November 2025 which dropped all three)
- Critical Aircraft row removed from placemark HTML descriptions

### Data Source

**AFAC (Agencia Federal de Aviación Civil) Aerodrome Database**
- File: `aerodromos-y-helipuertos-pub-210426.xlsx`
- Published: April 21, 2026
- Entries: 2,177 Mexican facilities
- Columns: 32
- Source: https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos

### Installation

**Upgrading from a previous version:**
1. In ForeFlight, go to More > Content
2. Find the old FEMPPA pack, swipe left and delete it
3. Download `FEMPPA-Mexican-Airports-v2.3.zip`
4. Transfer to your device and open ForeFlight > More > Content > Import
5. Select the ZIP file to import
6. Toggle layers: Map > Layers > FEMPPA Mexican Airports / FEMPPA Mexican Heliports

> **Note:** ForeFlight does not support in-place pack updates — always delete the old pack first to avoid duplicates.

**Optional:** Disable auto-zoom in More > Settings > Layer Selector > Auto-Zoom to Custom Content

### Historical Database Archive

All AFAC source databases are preserved in the `afac-sources/` directory:
- `base-aerodromo-helipuertos-pub-28022025.xlsx` (February 2025)
- `aerodromos-helipuertos-pub-300925-01102025.xlsx` (September 2025)
- `aerodromos-helipuertos-pub-301125-02122025.xlsx` (November 2025)
- `aerodromos-helipuertos-pub-020326.xlsx` (March 2026)
- `aerodromos-y-helipuertos-pub-210426.xlsx` (April 2026)

---

## [2.2] - 2026-03-23

### Changed

**Updated to March 2026 AFAC Database**
- Source file: `aerodromos-helipuertos-pub-020326.xlsx` (was `aerodromos-helipuertos-pub-301125-02122025.xlsx`)
- Published: March 2, 2026 (was November 30, 2025)
- Total entries: 2,174 (was 2,170) - net +4 facilities

**KMZ Filenames**
- Updated from "11-25" to "03-26" to reflect March 2026 data
- `FEMPPA Apts 03-26.kmz` (was `FEMPPA Apts 11-25.kmz`)
- `FEMPPA Heli 03-26.kmz` (was `FEMPPA Heli 11-25.kmz`)

**Distribution Package**
- Updated from `FEMPPA-Mexican-Airports-v2.1.zip` to `FEMPPA-Mexican-Airports-v2.2.zip`

### Technical Changes

**Database Schema Revert (33-column format restored)**
- AFAC restored three columns that were absent in the November 2025 format:
  - **AERONAVE CRITICA** (Critical Aircraft) — back at column 24
  - **MES** (Month) — back at column 28
  - **AÑO** (Year) — back at column 29
- Date and status columns shifted right due to restored columns:
  - Issue Date: column 24 → 25
  - Permit Duration: column 25 → 26
  - Expiration Date: column 26 → 27
  - Active?: column 27 → 30
  - **Status (SITUACIÓN): column 28 → 31** (critical for icon color assignment)
  - Coordination Airport: column 29 → 32
- Script updated to handle restored 33-column structure

**Critical Aircraft field restored in placemark descriptions**
- "Critical Aircraft" row re-added to the HTML description table
- Data was available in v2.0 but absent in v2.1 when AFAC removed the column

**New Surface Type Translations (21 added)**
- New combinations and spelling variants appearing in March 2026 data:
  - Asphalt variants: "Asphalt and Dirt", "Asphalt and Grass", "Asphalt and Hydraulic Concrete", "Asphalt and Compacted Tucuruguay", "Compact Asphalt and Dirt"
  - Mixed surfaces: "Mixed: Asphalt and Dirt", "Mixed Concrete", "Mixed: Hydraulic Concrete and Dirt", "Mixed: Concrete and Natural Terrain", "Mixed: Hydraulic Concrete and Asphalt", "Mixed: Concrete 1175m / Dirt 200m"
  - Other: "Flexible Pavement", "Pavement and Dirt", "Cement and Grass", "Compacted Tucuruguay", "Concrete and Compacted Tucuruguay", "Dirt and Asphalt", "Dirt and Grass"

### Data Source

**AFAC (Agencia Federal de Aviación Civil) Aerodrome Database**
- File: `aerodromos-helipuertos-pub-020326.xlsx`
- Published: March 2, 2026
- Entries: 2,174 Mexican facilities
- Columns: 33 (restored from 30 in November 2025 format)
- Source: https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos

### Installation

**Upgrading from a previous version:**
1. In ForeFlight, go to More > Content
2. Find the old FEMPPA pack, swipe left and delete it
3. Download `FEMPPA-Mexican-Airports-v2.2.zip`
4. Transfer to your device and open ForeFlight > More > Content > Import
5. Select the ZIP file to import
6. Toggle layers: Map > Layers > FEMPPA Mexican Airports / FEMPPA Mexican Heliports

> **Note:** ForeFlight does not support in-place pack updates — importing a new version always creates a separate entry. Always delete the old pack first to avoid duplicates.

**Optional:** Disable auto-zoom in More > Settings > Layer Selector > Auto-Zoom to Custom Content

### Historical Database Archive

All AFAC source databases are preserved in the `afac-sources/` directory:
- `base-aerodromo-helipuertos-pub-28022025.xlsx` (February 2025)
- `aerodromos-helipuertos-pub-300925-01102025.xlsx` (September 2025)
- `aerodromos-helipuertos-pub-301125-02122025.xlsx` (November 2025)
- `aerodromos-helipuertos-pub-020326.xlsx` (March 2026)

---

## [2.1] - 2025-12-11

### Changed

**Updated to November 2025 AFAC Database**
- Source file: `aerodromos-helipuertos-pub-301125-02122025.xlsx` (was `aerodromos-helipuertos-pub-300925-01102025.xlsx`)
- Published: November 30, 2025 (was September 30, 2025)
- Total entries: 2,170 (was 2,162) - net +8 facilities
- Major data quality improvements: 99.7% of entries corrected for column alignment issues

**New Facilities Added (15 total)**
- **MAC** - Rancho Mariquita (Tamaulipas) - Aerodrome
- **SAC** - San Antonio (Tabasco) - Aerodrome (spelling corrected from "San António")
- **SUT** - Sunset (Baja California) - Aerodrome
- **PNS** - Pinos Altos (Durango) - Aerodrome
- **ZSOL** - Al Sol Globos (Estado de Mexico) - Takeoff Zone
- **HSL** - Hospital Star Medica Leon (Guanajuato) - Heliport
- **HSI** - Servicios Aereos Ilsa (Baja California Sur) - Heliport
- **VBS** - Valle de Banderas (Revocación) (Nayarit) - Aerodrome (status updated)
- **BNZ** - Bonanza (Fallecimiento de Titular) (Baja California) - Aerodrome (status updated)
- Hotel Solaris (Morelos) - Heliport
- Helicopters Air Space (Jalisco) - Heliport
- **HXU** - Campeche (Campeche) - Heliplatform
- **HXV** - Chihuahua (Campeche) - Heliplatform
- **HXW** - Tabasco (Campeche) - Heliplatform
- **HXX** - Zacatecas (Campeche) - Heliplatform

**Facilities Removed (7 total)**
- Entries were cleaned up, updated with proper designators, or marked with updated statuses

**KMZ Filenames**
- Updated from "09-25" to "11-25" to reflect November 2025 data
- `FEMPPA Apts 11-25.kmz` (was `FEMPPA Apts 09-25.kmz`)
- `FEMPPA Heli 11-25.kmz` (was `FEMPPA Heli 09-25.kmz`)

**Distribution Package**
- Updated from `FEMPPA-Mexican-Airports-v2.0.zip` to `FEMPPA-Mexican-Airports-v2.1.zip`

### Technical Changes

**Database Schema Updates**
- AFAC removed three columns from the November 2025 format:
  - **AERONAVE CRITICA** (Critical Aircraft) - Column removed entirely
  - **MES** (Month) - Column removed entirely
  - **AÑO** (Year) - Column removed entirely
- Date and status columns shifted left due to removed columns
- Script updated to handle new column structure (columns 24-29 instead of 25-32)

**Coordinate System Standardization**
- 605 entries updated from "WGS 84" to "WGS-84" format for consistency
- Improves data uniformity across the database

**Data Quality Improvements**
- Fixed column misalignment issues that affected date fields in previous version
- Issue dates, expiration dates, and permit durations now correctly parsed
- Active status and coordination airport fields properly aligned

### Data Source

**AFAC (Agencia Federal de Aviación Civil) Aerodrome Database**
- File: `aerodromos-helipuertos-pub-301125-02122025.xlsx`
- Published: November 30, 2025
- Entries: 2,170 Mexican facilities
- Columns: 30 (reduced from 33 due to removed fields)
- Source: https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos

### Installation

**Upgrading from a previous version:** Delete the old pack in ForeFlight (More > Content > swipe left to delete) before importing.

1. Download `FEMPPA-Mexican-Airports-v2.1.zip`
2. Transfer to your device and open ForeFlight > More > Content > Import
3. Select the ZIP file to import
4. Toggle layers: Map > Layers > FEMPPA Mexican Airports / FEMPPA Mexican Heliports

**Optional:** Disable auto-zoom in More > Settings > Layer Selector > Auto-Zoom to Custom Content

### Historical Database Archive

Starting with v2.1, all AFAC source databases are preserved in the `afac-sources/` directory:
- `base-aerodromo-helipuertos-pub-28022025.xlsx` (February 2025)
- `aerodromos-helipuertos-pub-300925-01102025.xlsx` (September 2025)
- `aerodromos-helipuertos-pub-301125-02122025.xlsx` (November 2025)

---

## [2.0] - 2025-11-19

### Breaking Changes

**Dual-Layer Architecture**
- Custom pack now provides two separate layers instead of one:
  - **FEMPPA Mexican Airports** (`FEMPPA Apts 09-25.kmz`) - Aerodromes, seaplane bases, and mixed-use facilities
  - **FEMPPA Mexican Heliports** (`FEMPPA Heli 09-25.kmz`) - Heliports, heliplatforms, takeoff zones, and boat/platform heliports
- Users can now toggle airports and heliports independently in ForeFlight's layer selector
- "Aerodrome Heliport" facilities appear in both layers with appropriate icons (aerodrome icon in Airports layer, heliport icon in Heliports layer)

**Layer Naming**
- Previous: "Mexican Airports"
- New: "FEMPPA Mexican Airports" and "FEMPPA Mexican Heliports"
- Organization: FEMPPA (Federación Mexicana de Pilotos y Propietarios de Aeronaves)

### Added

**Geographic Data Validation**
- Implemented coordinate validation to filter out data errors
- Valid range: Latitude 14°-33°N, Longitude 86°-119°W (Mexico's geographic boundaries)
- Eliminates erroneous entries (e.g., facilities with incorrect coordinates like XAGA's 11° longitude)
- Ensures all displayed facilities are within Mexican territory

**3D Elevation Data for Flight Planning**
- KML coordinates now include actual elevation values in meters (previously hardcoded to 0)
- Enables ForeFlight to calculate proper climb/descent paths when planning routes to/from these waypoints
- Provides accurate terrain awareness and Profile View display
- Supports fuel calculation based on altitude changes

**Dual-Unit Runway Measurements**
- Runway dimensions now display in both imperial and metric units
- Format example: "3,937 ft (1,200 m) × 98 ft (30 m)"
- Improves usability for pilots familiar with either measurement system
- Maintains consistency with elevation display format (feet first, meters in parentheses)

**ForeFlight User Documentation**
- Added guidance for managing ForeFlight's auto-zoom behavior
- Instructions for disabling "Auto-Zoom to Custom Content" setting
- Prevents unwanted zoom-out when toggling 2,000+ facility layers
- Path documented: More > Settings > Layer Selector > Auto-Zoom to Custom Content

### Changed

**Icon Assignment**
- Heliplatforms now use heliport icons (previously used takeoff_zone icons)
- Aerodrome Heliport facilities use layer-appropriate icons (aerodrome in Airports layer, heliport in Heliports layer)

**Layer Names Optimized**
- Shortened from "Mexican Airports (02-2025)" to "FEMPPA Apts 09-25"
- Fits better in ForeFlight's Map Layers menu without truncation
- Date format simplified (09-25 instead of 02-2025)

**Organization Branding**
- Updated from "VogelitoAir" to "FEMPPA"
- Reflects FEMPPA's role as Mexico's aviation pilot and aircraft owner federation

**Distribution Package**
- Custom pack filename changed from `CustomMexicanAirportsCustomPack.zip` to `FEMPPA-Mexican-Airports-v2.0.zip`
- New naming convention: clearer branding, includes version number, removes redundant "Custom" terminology
- Future releases will follow pattern: `FEMPPA-Mexican-Airports-v[version].zip`

### Fixed

**Coordinate Accuracy**
- Removed facilities with invalid coordinates that appeared outside Mexico
- Proper handling of zero-coordinate entries (0,0)
- Eliminated Atlantic Ocean pan issue caused by erroneous longitude values

**Display Consistency**
- Runway dimensions formatting improved for readability
- Elevation displayed consistently across all fields
- Layer names no longer truncated in ForeFlight UI

### Technical Improvements

**Code Architecture**
- Refactored KML generation into reusable `generate_kml_for_layer()` method
- Added `belongs_to_layer?()` filter function for type-based layer assignment
- Translation maps now passed as hash parameter for better maintainability
- Supports future expansion to additional layer types

**Data Quality**
- Comprehensive translation maps for Spanish-to-English term mappings (200+ terms)
- Enhanced data validation pipeline:
  1. Zero-coordinate filtering
  2. Geographic boundary validation
  3. Layer-specific filtering
- Consistent coordinate system handling (WGS 84/NAD 27 documented)

**Performance**
- Processes 2,162+ aerodrome entries from AFAC database
- Generates two optimized KMZ files with embedded style icons
- Maintains fast ForeFlight load times despite dual-layer architecture

### Migration Notes (v1.0 → v2.0)

**For Users:**
- Previous single layer "Mexican Airports" is replaced by two layers
- Both layers are included in the custom pack ZIP file
- Import once, then toggle each layer independently as needed
- Consider which layer(s) suit your flight operations (most pilots will only need Airports layer)
- No data loss - all facilities from v1.0 are included across the two layers

**For Developers:**
- Script now generates both layers in a single execution
- Layer filtering occurs during placemark iteration
- Dual KMZ generation adds ~10-15 seconds to build time
- New helper function structure improves code reusability

### Data Source

**AFAC (Agencia Federal de Aviación Civil) Aerodrome Database**
- File: `aerodromos-helipuertos-pub-300925-01102025.xlsx`
- Published: October 2025
- Entries: 2,162+ Mexican facilities
- Columns: 33 (vs. 23 in previous format)
- Source: https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos

**New Data Fields (added in v1.0-2.0 cycle):**
- Runway orientation, length, width, surface type
- Critical aircraft specifications
- Classification (Land-based, Elevated, Surface, etc.)
- Owner/permit holder names
- Coordinate system documentation
- Permit dates and status

### Installation

1. Download `FEMPPA-Mexican-Airports-v2.0.zip`
2. Transfer to your device with ForeFlight
3. Open ForeFlight > More > Content > Import
4. Select the ZIP file to import
5. Toggle layers: Map > Layers > FEMPPA Mexican Airports / FEMPPA Mexican Heliports

**Optional:** Disable auto-zoom in More > Settings > Layer Selector > Auto-Zoom to Custom Content

### Known Limitations

**ForeFlight Custom Content Constraints:**
- Zoom-based progressive loading (like ForeFlight's built-in Aeronautical layer) is not available for custom KML content
- All placemarks in a layer are always visible regardless of zoom level
- Custom waypoints remain "user waypoints" and don't integrate into ForeFlight's official airport database search
- KML `<Region>` and `<Lod>` elements are not supported by ForeFlight

**Workarounds:**
- Use the dual-layer system to toggle visibility as needed
- Airports and Heliports can be viewed independently to reduce clutter
- Disable auto-zoom setting to maintain current view when toggling

### Contributors

Published by FEMPPA (Federación Mexicana de Pilotos y Propietarios de Aeronaves)

Data source: AFAC (Agencia Federal de Aviación Civil)

---

## [1.0] - 2025-02-03

### Initial Release

**Features:**
- Single custom layer with all Mexican aerodromes
- Basic placemark information (name, type, location)
- Excel-to-KML conversion from AFAC database
- ForeFlight custom pack packaging

---

[2.6]: https://github.com/vogelito/foreflight-mexican-airports/compare/v2.5...v2.6
[2.5]: https://github.com/vogelito/foreflight-mexican-airports/compare/v2.4...v2.5
[2.4]: https://github.com/vogelito/foreflight-mexican-airports/compare/v2.3...v2.4
[2.3]: https://github.com/vogelito/foreflight-mexican-airports/compare/v2.2...v2.3
[2.2]: https://github.com/vogelito/foreflight-mexican-airports/compare/v2.1...v2.2
[2.1]: https://github.com/vogelito/foreflight-mexican-airports/compare/v2.0...v2.1
[2.0]: https://github.com/vogelito/foreflight-mexican-airports/compare/v1.0...v2.0
[1.0]: https://github.com/vogelito/foreflight-mexican-airports/releases/tag/v1.0
