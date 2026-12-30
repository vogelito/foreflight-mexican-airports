---
name: afac-update
description: Use when AFAC has published a new aerodrome/heliport Excel database, or the user asks to refresh, update, or rebuild the FEMPPA ForeFlight custom pack with new AFAC data.
---

# AFAC Database Update

Refresh the FEMPPA custom pack from a new AFAC `.xlsx`. The mechanical edits are easy. The schema check is the step that matters: AFAC has changed the column layout several times (23 → 33 → 30 → 33 → 32 → 33 columns; `AERONAVE CRITICA` at column 24 comes and goes), and a missed shift silently corrupts airport data that pilots rely on.

## How to run commands here

- Use the scripts in `scripts/` for every spreadsheet or KML check. Do not write inline `ruby -e` code: it triggers permission prompts that allow rules can't silence. If you need a new check, add a script to `scripts/` instead.
- Run one command per Bash call (no `&&`, `;` or pipes chaining different tools), and use the Read tool to view files.
- Never read `~/Downloads` or other folders outside the repo. The one exception is the WebFetch save file in step 1, which you only `file` and `cp`.

## 1. Find and download the new file

Do this yourself; don't ask the user to download anything unless the fetch fails.

- Use **WebFetch** (not curl) on https://www.gob.mx/afac/acciones-y-programas/base-de-datos-de-aerodromos-y-helipuertos to find the `.xlsx` link and its publication date. gob.mx serves a JavaScript bot check to curl (and sometimes to browsers that paste the direct link), for both the page and the file. WebFetch gets past it.
- Compare against the newest file in `afac-sources/` (the date is in the filename, `DDMMYY`). If it is the same file, stop and tell the user there is nothing new.
- Use **WebFetch** on the direct `.xlsx` URL too. For binary content it saves the raw bytes to a file in the session's `tool-results/` directory, and a harness note after the fetch gives the path (e.g. `.../tool-results/webfetch-<id>.xlsx`). Use only the path from that harness note.
- Check the saved file with `file <saved path>`: it must say `Microsoft Excel 2007+` and be roughly 500 KB. If it says HTML (a ~2 KB file), the bot check was saved instead of the spreadsheet.
- `cp` it to `afac-sources/<name>.xlsx`, keeping AFAC's original filename from the URL. The spelling changes between releases (`aerodromos-y-helipuertos`, `aerodromo-helipuertos`, `aerodromos-helipuertos-pub-DDMMYY-DDMMYYYY`, `aeropuertos-y-aerodromos-pub-DDMMYY-DDMMYYYY`, …).
- `cp` it to `data/` as well, since that's the working copy the build script reads.
- Fallback only if WebFetch can't get a real spreadsheet: give the user the link and ask them to open the AFAC page in their browser, click the link there, and save the file into `afac-sources/`. Then run the same `file` check.

## 2. Check the schema (do not skip this)

```bash
ruby .claude/skills/afac-update/scripts/headers.rb afac-sources/<previous>.xlsx afac-sources/<new>.xlsx
```

- `SCHEMA: identical` → no parsing changes are needed.
- `SCHEMA CHANGED` → update the `row[N]` indices in `script/create_custom_pack.rb` (around line 273) to match. Status (`SITUACIÓN`) drives icon selection, and the lat/lon DMS columns drive placement, so check those first. Then update the column map in `CLAUDE.md`. Tell the user about the change explicitly.
- Then find category values that are new since the previous release:

  ```bash
  ruby .claude/skills/afac-update/scripts/new_values.rb afac-sources/<previous>.xlsx afac-sources/<new>.xlsx
  ```

  It finds columns by header name, so it works across a schema change. If a whole column is new (e.g. `AERONAVE CRITICA` coming back), every value in it is listed. Save the output to a file and grep for section headers instead of reading it all. Use `show_row.rb <xlsx> <ID> [ID ...]` to see every column of a row with a new value.

  This only shows values that are *new since the previous release*, which is handy for the changelog. The authoritative check is the build's `UNTRANSLATED VALUES` report in step 4, which catches every missing translation, old or new.

  For each new value, check the matching `*_map` at the top of `script/create_custom_pack.rb` (most lookups ignore case) and add an English translation if it's missing. A missing entry doesn't break the build; the value just shows in Spanish. A new status that isn't `VIGENTE` or `EN TRAMITE` automatically gets the grey inactive icon, so a new status that really means active or in process needs a translation that maps it to "Active" or "In Process".

## 3. Bump the version and dates

Decide the new version: previous + 0.1, e.g. v2.6 → v2.7 (check `git tag` and `CHANGELOG.md`). Always use X.Y, never a patch version like 2.6.1: the manifest `"version"` must be a plain number. The KMZ suffix is `MM-YY` of the AFAC publication date.

In `script/create_custom_pack.rb`:

| What | Example |
|------|---------|
| `excel_file` | `'data/<new>.xlsx'` |
| `custom_pack_zip` | `'FEMPPA-Mexican-Airports-v2.5.zip'` |
| manifest `"version"` | `2.5` |
| KMZ names in `FileUtils.cp` | `"FEMPPA Apts 10-26.kmz"`, `"FEMPPA Heli 10-26.kmz"` |

## 4. Build and sanity-check

```bash
ruby script/create_custom_pack.rb
```

The build prints every entry, so its output is long. The last two lines must be:

```
Custom pack ZIP file created successfully: FEMPPA-Mexican-Airports-vX.Y.zip
UNTRANSLATED VALUES: none
```

If it lists untranslated values instead (and exits with status 1), add an English entry for each one to the matching map, then rebuild until the report says `none`. Use `find_rows.rb <xlsx> <col> <text>` to see which entries use a value. For a status, the translation also decides the icon color: it must start with "Active" or "In Process" if AFAC means active or pending, or the entry shows grey.

```bash
ruby .claude/skills/afac-update/scripts/check_build.rb afac-sources/<new>.xlsx XGRN <ids from new_values.rb>
```

- Compare `source data rows` with the previous release (the `CLAUDE.md` "Script processes N entries" line). A swing of more than about 2% suggests a parsing problem, not real-world change. Investigate before continuing.
- The `icons:` line counts placemarks per icon. `_3p` (diamond) icons should total roughly the number of third-party entries (`value_counts.rb <xlsx> 7`).
- For each ID, the KML coordinates must match the source DMS values and the icon must match the status (`VIGENTE…` → `_active`, `EN TRAMITE…` → `_in_permit`, anything else → `_inactive`; `_3p` when the service type includes third parties). Include the IDs of rows with new values. Major airports like `XMEX` are not in this database, so don't use them.

## 5. Update the docs

- `CHANGELOG.md`: add a new top entry, following the format of the previous release (source file, publish date, entry count and net change, KMZ names, ZIP name, schema notes, data source, installation steps).
- The entry must list **every facility that changed**, exhaustively (see the v2.7 "Facility Changes" section for the format). Get the full list with:

  ```bash
  ruby .claude/skills/afac-update/scripts/diff_rows.rb afac-sources/<previous>.xlsx afac-sources/<new>.xlsx
  ```

  It matches rows by file number and columns by header name, and skips columns that were added or removed. Group the rows by what matters to pilots: new/removed facilities, status changes (icon color), service changes (icon shape), permit renewals, location/runway corrections, type reclassifications. Call out designators that disappeared or were reused for a different facility, new entries missing from the map (no coordinates; check with `check_build.rb`), and obvious AFAC typos. Use the pack's English translations. The section counts must add up to the script's ADDED/REMOVED/CHANGED totals.
- `CLAUDE.md`: update the input filename (it appears in several places), the ZIP name, the KMZ names in the build tree, the "Format" heading and change notes, the entry count, and the archive list under "Historical Database Archive".

## 6. Commit

Make one commit titled `Update to vX.Y with <Month Year> AFAC database`. Include the new `afac-sources/` file and leave out the generated ZIP and `build_pack/`.

## 7. Release (only when the user asks)

Releases are GitHub releases with the ZIP attached, matching earlier ones (`gh release view v2.4`):

1. Tag locally: `git tag vX.Y`
2. **Never run `git push` yourself.** Tell the user to run `git push origin main vX.Y` and wait until they confirm.
3. Then create the release:

   ```bash
   gh release create vX.Y FEMPPA-Mexican-Airports-vX.Y.zip --title "vX.Y - <Month Year> AFAC Database" --notes "<one-line summary>. See CHANGELOG for full details."
   ```

## 8. WhatsApp announcement (after the release)

Draft a message the user can paste into both FEMPPA WhatsApp groups: Spanish first, then an English version. Use WhatsApp formatting (`*bold*`, `_italic_`, no Markdown headers or links syntax), with these parts in this order:

1. Title: `✈️ *Nueva versión: Aeropuertos de México para ForeFlight vX.Y*`
2. One line saying which AFAC database date it's based on.
3. *Novedades*: entry count with net change, plus the 2–3 changes that matter most to pilots (restored or removed fields, new facility types, notable new facilities).
4. ⚠️ Warnings from the CHANGELOG "Facility Changes" section that could mislead a pilot: **designators reused for a different facility** (old → new place), designators removed, new facilities missing from the map. Leave this out if there are none.
5. *Descarga*: the GitHub release URL (`https://github.com/vogelito/foreflight-mexican-airports/releases/tag/vX.Y`) and the ZIP filename.
6. *Instalación*: delete the old pack (More > Content, swipe left), import the ZIP, turn on the two layers in Map > Layers.
7. ⚠️ Delete the old version first, or entries show up twice.
8. 💡 Auto-zoom tip (More > Settings > Layer Selector > Auto-Zoom to Custom Content).
9. `¡Buenos vuelos! 🛩️` / `Happy flying! 🛩️`

Keep it short enough to read on a phone. Exhaustive details belong in the CHANGELOG, not the message.

## Report back

Tell the user the new version, source filename and publish date, entry count (with net change), whether the schema changed, and the path to the ZIP to distribute.
