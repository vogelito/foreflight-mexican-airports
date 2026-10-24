# ForeFlight Mexican Airports Custom Pack

This repository contains a Ruby script to convert the [AFAC Mexican Aerodrome Excel file](https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos) into a KML file that can then be packaged as a custom pack for ForeFlight to display airport data on its maps.

## Features

- Reads an Excel file with airport data.
- Filters for valid aerodromes.
- Generates dual-layer KML files (Airports and Heliports) with placemarks for each facility, including:
  - Basic information (name, type, location, elevation)
  - Runway data (orientation, dimensions, surface type)
  - Operating status and permit information, including whether third-party services are offered
  - Owner and classification details
- Icons show each facility's status by color and its service type by shape (see [Map Icons](#map-icons)).
- Translates AFAC's Spanish terms to English, and flags any term it doesn't know yet so nothing ships untranslated.
- Processes 2,190+ facilities from the latest AFAC database (September 2026).

## Map Icons

| | Active | In process | Inactive |
|---|---|---|---|
| **Private service** (circle) | ![](assets/aerodrome_active.png) | ![](assets/aerodrome_in_permit.png) | ![](assets/aerodrome_inactive.png) |
| **Third-party service** (diamond) | ![](assets/aerodrome_3p_active.png) | ![](assets/aerodrome_3p_in_permit.png) | ![](assets/aerodrome_3p_inactive.png) |

- **Color** is the permit status from AFAC: green for active (`VIGENTE`), yellow for in process (`EN TRAMITE`), grey for everything else (inoperative, closed, etc.).
- **Shape** is the service type: a diamond means the facility's permit covers third-party services (`SERVICIO PARTICULAR Y A TERCEROS`), not just private use.
- Heliports use the same scheme with a helicopter instead of an airplane. Seaplane bases and takeoff zones have their own symbols and always use the circle.

## Getting Started

### Prerequisites

- [Ruby](https://www.ruby-lang.org/en/downloads/)
- Gems: `roo`, `builder`, `rubyzip`
- Only to regenerate icons: [librsvg](https://wiki.gnome.org/Projects/LibRsvg) for `rsvg-convert` (`brew install librsvg`)

Install the required gems:

```bash
gem install roo builder rubyzip
```

### Usage
1. Download the latest Excel file from [AFAC's website](https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos) **in a web browser**. The site uses a bot check that blocks `curl` and similar tools. Keep AFAC's original filename.
1. Save it in `afac-sources/` (the archive of every AFAC release) and copy it to `data/` (the working copy the script reads), e.g. `aerodromos-helipuertos-pub-280926-29092026.xlsx`.
1. Update `excel_file` in `script/create_custom_pack.rb` to the new filename.
1. Run the Ruby script:
   ```bash
   ruby script/create_custom_pack.rb
   ```
1. The script will generate:
   - `data/custom_mexican_airports.kml` - KML file with airports
   - `data/custom_mexican_heliports.kml` - KML file with heliports
   - `data/custom_mexican_airports.kmz` - Compressed KMZ with airports
   - `data/custom_mexican_heliports.kmz` - Compressed KMZ with heliports
   - `FEMPPA-Mexican-Airports-v2.6.zip` - Final ForeFlight custom pack
1. Check the last line of the output. It must be `UNTRANSLATED VALUES: none`. Otherwise it lists AFAC terms that have no English translation yet: add them to the translation maps at the top of the script and run it again.

Maintainers using [Claude Code](https://claude.com/claude-code) can run `/afac-update` to go through the full update (schema check, version bump, build checks, changelog).

### Regenerating Icons
Icons are drawn as SVGs in `assets/` and exported to PNGs in every status color:
```bash
./png_generator.sh
```

## Installing in ForeFlight

1. Download `FEMPPA-Mexican-Airports-v2.6.zip` from the [latest release](https://github.com/vogelito/foreflight-mexican-airports/releases/latest).
1. If you have an older FEMPPA pack, delete it first: in ForeFlight go to **More** > **Content**, swipe left on the pack and delete it. ForeFlight doesn't update packs in place, so skipping this leaves duplicate points on the map.
1. Transfer the ZIP to your device and import it in ForeFlight via **More** > **Content** > **Import**.
1. Turn the layers on in **Map** > **Layers**: FEMPPA Mexican Airports and FEMPPA Mexican Heliports.

## ForeFlight Usage Tips

### Preventing Auto-Zoom When Toggling Layers

By default, ForeFlight zooms out to show all Mexican airports when you toggle the FEMPPA layers on. To prevent this behavior and keep your current map view:

1. Open ForeFlight
2. Go to **More** > **Settings** > **Layer Selector**
3. Toggle OFF **"Auto-Zoom to Custom Content"**

This allows you to toggle the FEMPPA Apts and FEMPPA Heli layers without changing your current map view or zoom level.

**Note:** This is a ForeFlight setting that affects all custom content layers, not just FEMPPA layers.

## Version History

See [CHANGELOG.md](CHANGELOG.md) for detailed release notes.

**Current Version:** 2.6 (October 2026)

### Recent Updates
- **v2.6** (October 2026): September 2026 AFAC database with 2,192 facilities (+6 net new entries). Diamond icons for facilities with third-party service permits, icon color fixes, and a build check that flags untranslated AFAC terms
- **v2.5** (October 2026): September 2026 AFAC database (tagged but not published as a release; superseded by v2.6)
- **v2.4** (July 2026): July 2026 AFAC database with 2,186 facilities (+9)
- **v2.3** (April 2026): April 2026 AFAC database with 2,177 facilities (+3)
- **v2.2** (March 2026): March 2026 AFAC database with 2,174 facilities (+4)
- **v2.1** (December 2025): Updated to November 2025 AFAC database with 2,170 facilities (+8 net new entries), data quality improvements
- **v2.0** (November 2025): Dual-layer architecture (Airports/Heliports), geographic validation, enhanced data fields

## Contributing
See [CONTRIBUTING.md](CONTRIBUTING.md) for details on how to contribute.
