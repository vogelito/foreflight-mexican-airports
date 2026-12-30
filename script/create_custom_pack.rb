#!/usr/bin/env ruby
require 'roo'
require 'builder'
require 'zip'
require 'fileutils'
require 'json'

# --- Configuration and Paths ---
excel_file       = 'data/aeropuertos-y-aerodromos-pub-161226-16122026.xlsx'

# Airports layer files
kml_file_apts    = 'data/custom_mexican_airports.kml'
kmz_file_apts    = 'data/custom_mexican_airports.kmz'

# Heliports layer files
kml_file_heli    = 'data/custom_mexican_heliports.kml'
kmz_file_heli    = 'data/custom_mexican_heliports.kmz'

build_dir        = 'build_pack'
navdata_dir      = File.join(build_dir, 'navdata')
custom_pack_zip  = 'FEMPPA-Mexican-Airports-v2.7.zip'

# --- Translation Maps ---
aerodrome_type_map = {
  "AERÓDROMO" => "Aerodrome",
  "AERÓDROMO ACUÁTICO" => "Seaplane Base",
  "AERÓDROMO HELIPUERTO" => "Aerodrome Heliport",
  "B.A.N." => "Naval Air Base",   # Base Aeronaval (SEMAR)
  "BARCO-HELIPUERTO" => "Heliport (Boat)",
  "HELIPUERTO" => "Heliport",
  "HELIPLATAFORMA" => "Heliplatform",
  "PLATAFORMA-HELIPUERTO" => "Heliport Platform",
  "ZONA DE DESPEGUE" => "Takeoff Zone"
}

operation_type_map = {
  "" => "",
  "DIRUNO" => "Daytime",      # corrected typo to Daytime
  "DIURNO" => "Daytime",
  "DIURNO Y NOCTURNO" => "Day and Night",
  "NOCTURNO" => "Night"
}

service_type_map = {
  "" => "",
  "SERVICIO PARTICULAR" => "Private Service",
  "SERVICIO PARTICULAR / EN TRAMITE SERV. A TERCERROS" => "Private / Pending Third-Party Service",
  "SERVICIO PARTICULAR Y A TERCEROS" => "Private and Third-Party Service"
}

active_map = {
  "NO" => "No",
  "SI" => "Yes"
}

status_map = {
  "CERRADO POR NOTAM" => "Closed by NOTAM",
  "CERRADO TEMPORALMENTE POR NOTAM" => "Temporarily Closed by NOTAM",
  "DESISTIMIENTO DEL  TRAMITE" => "Procedure Withdrawal",
  "DESISTIMIENTO DEL TRAMITE" => "Procedure Withdrawal",
  "EN TRAMITE" => "In Process",
  "EN TRAMITE DE CANCELACION" => "Cancellation in Process",
  "EN TRAMITE DE UN PERMISO DE SERV. PARTICULAR Y A TERCEROS" => "In Process (Private and Third-Party Service Permit)",
  "INOPERATIVO" => "Inoperative",
  "INOPERATIVO (FALLECIMIENTO DEL TITULAR)" => "Inoperative (Owner's Death)",
  "INOPERATIVO (RENUNCIA DEL TITULAR)" => "Inoperative (Owner Renunciation)",
  "INOPERATIVO POR SISMO" => "Inoperative Due to Earthquake",
  "MILITAR" => "Military",
  "SIN PERMISO POR FALLECIMIEMTO DE TITULAR" => "No Permit (Owner's Death)",
  "SIN PERMISO POR FALLECIMIENTO DE TITULAR" => "No Permit (Owner's Death)",
  "VIGEMTE" => "Active",
  "VIGENTE" => "Active",
  "VIGENTE (EN TRAMITE PARA LA PRESTACION DE SERV. A TERCEROS)" => "Active (Third-Party Service Permit in Process)"
}

# Additional translation maps for dates and duration.
issue_date_map = {
  "NO APLICA" => "Not Applicable",
  "PROYECTO" => "Project",
  "SIN AUTORIZACION" => "Not Authorized",
  "SIN AUTORIZACIÓN" => "Not Authorized",
  "SUSPENSIÓN DE ACTIVIDADES" => "Suspension of Activities"
}

expiration_date_map = {
  "NO APLICA" => "Not Applicable",
  "PROYECTO" => "Project",
  "SIN AUTORIZACION" => "Not Authorized",
  "SIN AUTORIZACIÓN" => "Not Authorized",
  "SUSPENSIÓN DE ACTIVIDADES" => "Suspension of Activities"
}

duration_units_map = {
  "DIAS" => "Days",
  "DÍAS" => "Days",
  "AÑO" => "Year",
  "AÑOS" => "Years",
  "MESES" => "Months",
  "SIN AUTORIZACIÓN" => "Not Authorized",
  "UNICA OCACIÓN" => "One Time",
  "NO APLICA" => "Not Applicable",
  "SUSPENSIÓN DE ACTIVIDADES" => "Suspension of Activities",
  "PROYECTO" => "Project"
}

classification_map = {
  "TERRESTRE" => "Land-based",
  "ELEVADO" => "Elevated",
  "SUPERFICIE" => "Surface",
  "HELIPUERTO MIXTO" => "Mixed Heliport",
  "ACUATICO" => "Aquatic",
  "METALICA" => "Metallic"
}

surface_type_map = {
  "TERRACERÍA" => "Dirt",
  "TERRACERIA" => "Dirt",
  "TERRAERIA" => "Dirt",
  "ASFALTO" => "Asphalt",
  "CONCRETO" => "Concrete",
  "cONCRETO" => "Concrete",
  "CONCRETO HIDRAULICO" => "Hydraulic Concrete",
  "CONCRETO HIDRÁULICO" => "Hydraulic Concrete",
  "CONCRETO HIDRAHULICO Y TERRACERIA" => "Hydraulic Concrete and Dirt",
  "CONCRETO HIDRÁULICO Y TERRACERIA" => "Hydraulic Concrete and Dirt",
  "METALICA" => "Metal",
  "METÁLICA" => "Metal",
  "ALUMINIO" => "Aluminum",
  "ACERO" => "Steel",
  "PASTO" => "Grass",
  "AGUA" => "Water",
  "ACUÁTICA" => "Aquatic",
  "MIXTA" => "Mixed",
  "TERRENO NATURAL" => "Natural Terrain",
  "SUELO COMPACTADO" => "Compacted Soil",
  "PIEDRA COMPACTADA" => "Compacted Stone",
  "TEPETATE COMPACTADO" => "Compacted Tepetate",
  "PLACA METALICA" => "Metal Plate",
  "TERRACERIA COMPACTADA" => "Compacted Dirt",
  "TERRACERÍA COMPACTADA" => "Compacted Dirt",
  "PAVIMENTADA" => "Paved",
  "PAVIMENTO ASFALTICO" => "Asphalt Pavement",
  "PAVIMENTO FLEXIBLE" => "Flexible Pavement",
  "PAVIMENTO Y TERRACERIA" => "Pavement and Dirt",
  "TERRENO NATURAL CON PASTO" => "Natural Terrain with Grass",
  "TERRENO NATURAL DE ARCILLA COMPACTADA" => "Natural Compacted Clay Terrain",
  "TUCURUGUAY COMPACTADO" => "Compacted Tucuruguay",
  "ASFALTO Y TERRACERIA" => "Asphalt and Dirt",
  "ASFALTO Y PASTO" => "Asphalt and Grass",
  "ASFALTO Y CONCRETO HIDRAULICO" => "Asphalt and Hydraulic Concrete",
  "ASFALTO Y TUCURUGUAY COMPACTADO" => "Asphalt and Compacted Tucuruguay",
  "ASFALTO / TERRACERIA" => "Asphalt and Dirt",
  "ASFALTO-TERRACERIA" => "Asphalt and Dirt",
  "ASFALTO COMPACTO Y TERRACERIA" => "Compact Asphalt and Dirt",
  "TERRACERIA  Y ASFALTO" => "Dirt and Asphalt",
  "TERRACERÍA Y PASTO" => "Dirt and Grass",
  "CEMENTO / PASTO" => "Cement and Grass",
  "CONCRETO Y TUCURUGUAY COMPACTADO" => "Concrete and Compacted Tucuruguay",
  "MIXTA ASFALTO Y TERRACERIA" => "Mixed: Asphalt and Dirt",
  "MIXTA: ASFALTO / TERRACERÍA" => "Mixed: Asphalt and Dirt",
  "MIXTA CONCRETO" => "Mixed Concrete",
  "MIXTA CONCRETO HIDRAHULICO-TERRACERIA" => "Mixed: Hydraulic Concrete and Dirt",
  "MIXTA CONCRETO Y TERRENO NATURAL" => "Mixed: Concrete and Natural Terrain",
  "MIXTA 1175 M CONCRETO, 200 M TERRACERIA" => "Mixed: Concrete 1175m / Dirt 200m",
  "MIXTO CONCRETO HIDRÁHULICO / ASFALTO" => "Mixed: Hydraulic Concrete and Asphalt"
}

aircraft_generic_map = {
  "NO DISPONIBLE" => "Not Available",
  "SE DESCONOCE" => "Unknown",
  "PENDIENTE" => "Pending",
  "ULTRALIGEROS" => "Ultralight",
  "MONOMOTORES" => "Single-engine",
  "MONOMOTORAS" => "Single-engine",
  "MONOMOTOR" => "Single-engine",
  "BIMOTORES" => "Twin-engine",
  # Free-text Spanish entries from the December 2026 AERONAVE CRITICA column.
  # Aircraft model names (CESSNA 206, BELL 407, ...) are shown as-is.
  "NO ESPECIFICA" => "Not Specified",
  "NO ESPECIFICADA" => "Not Specified",
  "SIN ESPECIFICAR" => "Not Specified",
  "NO INDICA" => "Not Specified",
  "DEBERA ESPECIFICAR" => "To Be Specified",
  "POR DEFINIR" => "To Be Defined",
  "RESCATE" => "Rescue",
  "BIMOTOR LIVIANO" => "Light Twin-engine",
  "BEECHCRAFT BIMOTOR" => "Beechcraft Twin-engine",
  "CESSNA MONOMOTOR" => "Cessna Single-engine",
  "MONOMOTOR CESSNA 150" => "Single-engine Cessna 150",
  "MONOMOTORES FUMIGADORES" => "Single-engine Crop Dusters",
  "MONOMOTORES Y BIMOTORES DE PISTON" => "Single- and Twin-engine Piston",
  "EXCLUSIVO AVIONES FUMIGACIÓN" => "Crop-dusting Aircraft Only",
  "MENORES DE 1.6 TONS." => "Under 1.6 Tons",
  "ENVERGADURA 15 M" => "15 m Wingspan",
  "TWIN OTTER ANFIBIO" => "Twin Otter Amphibian",
  "ULTRALIGEROS COSMOS" => "Cosmos Ultralights",
  "PRETENDEN OPERAR KING AIR 350I" => "Planned: King Air 350i"
}

# Spreadsheet values that have no entry in their translation map, by field.
# Filled in during the build and reported at the end, so new AFAC terminology
# is never silently published in Spanish.
UNTRANSLATED = Hash.new { |h, k| h[k] = Hash.new(0) }

# Look up key in map; if missing, record the raw value under field and return it untranslated.
def translate(map, key, field, value = key)
  return map[key] if map.key?(key)
  UNTRANSLATED[field][value] += 1 unless value.to_s.strip.empty?
  value
end

def translate_duration(duration, duration_units_map)
  duration = duration.strip
  return duration if duration.empty?
  if duration =~ /^(\d+)\s*([[:alpha:]]+)/
    number = $1
    unit = $2
    translated_unit = translate(duration_units_map, unit.upcase, "Permit duration unit", unit)
    "#{number} #{translated_unit}"
  else
    translate(duration_units_map, duration.upcase, "Permit duration", duration)
  end
end

# Dates are passed through as-is; only words (e.g. PROYECTO) need translating.
def translate_date(map, value, field)
  value =~ /[[:alpha:]]/ ? translate(map, value.upcase, field, value) : value
end

# Layer filter function - determines which layer(s) an aerodrome belongs to
def belongs_to_layer?(aerodrome_type, layer)
  airports_types = ["Aerodrome", "Seaplane Base", "Aerodrome Heliport", "Naval Air Base"]
  heliports_types = ["Heliport", "Heliport (Boat)", "Heliport Platform",
                     "Takeoff Zone", "Heliplatform", "Aerodrome Heliport"]

  case layer
  when :airports
    airports_types.include?(aerodrome_type)
  when :heliports
    heliports_types.include?(aerodrome_type)
  else
    false
  end
end

# Conversion factor: 1 meter = 3.28084 feet
METER_TO_FEET = 3.28084

# Icon base names; each has _active, _in_permit and _inactive PNGs in assets/.
# The _3p (third-party service, diamond) variants exist for these bases only.
THIRD_PARTY_BASES = ["aerodrome", "heliport"]
ICON_BASES = ["aerodrome", "heliport", "seaplane_base", "takeoff_zone"] +
             THIRD_PARTY_BASES.map { |b| "#{b}_3p" }

# Method to generate KML for a specific layer
def generate_kml_for_layer(excel_file, kml_file, kmz_file, layer_type, layer_name, maps)
  puts "Generating #{layer_name} KML..."
  xlsx = Roo::Excelx.new(excel_file)
  sheet = xlsx.sheet(0)

  File.open(kml_file, "w") do |file|
    xml = Builder::XmlMarkup.new(target: file, indent: 2)
    xml.instruct! :xml, version: "1.0", encoding: "UTF-8"
    xml.kml(xmlns: "http://www.opengis.net/kml/2.2") do
      xml.Document do
        xml.name(layer_name)

      # --- Add Styles for each combination of Aerodrome Type and Status ---
      # Define styles for each base type and status version.
      ICON_BASES.each do |base|
        ["active", "in_permit", "inactive"].each do |suffix|
          style_id = "#{base}_#{suffix}"
          icon_href = "files/#{base}_#{suffix}.png"
          xml.Style(:id => style_id) do
            xml.IconStyle do
              xml.colorMode("normal")
              xml.scale("1")
              xml.heading("0")
              xml.Icon do
                xml.href(icon_href)
              end
            end
          end
        end
      end

      # Iterate over rows, skipping the first two header rows.
      # Expected column indices (0-based) and translations (December 2026 format):
      #  0: NO. DE EXPEDIENTE         → File Number
      #  1: TIPO AERÓDROMO            → Aerodrome Type
      #  2: DESIGNADOR                → Identifier
      #  3: NOMBRE                    → Name
      #  4: ESTADO                    → State
      #  5: MUNICIPIO                 → Municipality
      #  6: TIPO DE OPERACIÓN         → Type of Operation
      #  7: TIPO DE SERVICIO          → Type of Service
      #  8: CLASIFICACION             → Classification
      #  9: CLAVE DE REFERENCIA       → Reference Key
      # 10: NOMBRE                    → Owner
      # 11: ELEV (M)                  → Elevation (M) [to be converted to feet]
      # 12: SISTEMA                   → Coordinate System
      # 13: LATITUD °                → Latitude (Degrees)
      # 14: LATITUD '                → Latitude (Minutes)
      # 15: LATITUD ''               → Latitude (Seconds)
      # 16: LONGITUD °               → Longitude (Degrees)
      # 17: LONGITUD '               → Longitude (Minutes)
      # 18: LONGITUD ''              → Longitude (Seconds)
      # 19: ORIENTACION 1A            → Runway Orientation 1
      # 20: ORIENTACION 2A            → Runway Orientation 2
      # 21: LONGITUD DE PISTA A       → Runway Length
      # 22: ANCHO DE PISTA A          → Runway Width
      # 23: TIPO DE SUPERFICIE A      → Surface Type
      # 24: AERONAVE CRITICA          → Critical Aircraft
      # 25: FECHA DE EXPEDICIÓN       → Issue Date
      # 26: DURACIÓN DEL PERMISO/AUTORIZACIÓN → Permit/Authorization Duration
      # 27: FECHA DE VENCIMIENTO      → Expiration Date
      # 28: MES                       → Month
      # 29: AÑO                       → Year
      # 30: ¿VIGENTE?                → Active?
      # 31: SITUACIÓN                 → Status
      # 32: AEROPUERTO DE CORDINACIÓN → Coordination Airport
      #
      # Note: AERONAVE CRITICA restored in December 2026 (present in March 2026,
      # absent April–September 2026), shifting columns 24+ right by one.

      (1..sheet.last_row).each do |i|
        next if i < 3  # Skip header rows

        row = sheet.row(i)

        file_number       = row[0].to_s.strip
        aerodrome_type    = row[1].to_s.strip
        identifier        = "X#{row[2].to_s.strip}"
        name              = row[3].to_s.strip
        state             = row[4].to_s.strip
        municipality      = row[5].to_s.strip
        type_of_operation = row[6].to_s.strip
        type_of_service   = row[7].to_s.strip
        classification    = row[8].to_s.strip
        reference_key     = row[9].to_s.strip
        owner             = row[10].to_s.strip
        elevation_m       = row[11].to_f
        coord_system      = row[12].to_s.strip
        lat_deg           = row[13].to_f
        lat_min           = row[14].to_f
        lat_sec           = row[15].to_f
        lon_deg           = row[16].to_f
        lon_min           = row[17].to_f
        lon_sec           = row[18].to_f
        runway_orient_1   = row[19].to_s.strip
        runway_orient_2   = row[20].to_s.strip
        runway_length     = row[21].to_s.strip
        runway_width      = row[22].to_s.strip
        surface_type      = row[23].to_s.strip

        # Convert runway dimensions from meters to feet
        runway_length_ft = runway_length.empty? ? '' : (runway_length.to_f * METER_TO_FEET).round(0)
        runway_width_ft = runway_width.empty? ? '' : (runway_width.to_f * METER_TO_FEET).round(0)

        critical_aircraft = row[24].to_s.strip   # AERONAVE CRITICA restored in December 2026
        issue_date        = row[25].to_s.strip
        permit_duration   = row[26].to_s.strip
        expiration_date   = row[27].to_s.strip
        month             = row[28].to_s.strip
        year              = row[29].to_s.strip
        active            = row[30].to_s.strip
        status            = row[31].to_s.strip
        coordination_apt  = row[32].to_s.strip
        
        # Apply translations using mapping hashes.
        # Aerodrome type is translated before the layer filter, so only record misses
        # once (in the airports pass) to avoid double counting.
        translated_aerodrome_type = maps[:aerodrome_type_map][aerodrome_type] ||
          (layer_type == :airports ? translate(maps[:aerodrome_type_map], aerodrome_type, "Aerodrome type") : aerodrome_type)

        # Filter: Skip this aerodrome if it doesn't belong to the current layer
        next unless belongs_to_layer?(translated_aerodrome_type, layer_type)

        translated_operation_type  = translate(maps[:operation_type_map], type_of_operation, "Type of operation")
        translated_service_type    = translate(maps[:service_type_map], type_of_service, "Type of service")
        translated_active          = translate(maps[:active_map], active.upcase, "Active?", active)
        translated_status          = translate(maps[:status_map], status.upcase, "Status", status)

        # Translate date and duration fields.
        translated_issue_date = translate_date(maps[:issue_date_map], issue_date, "Issue date")
        translated_expiration_date = translate_date(maps[:expiration_date_map], expiration_date, "Expiration date")
        translated_permit_duration = translate_duration(permit_duration, maps[:duration_units_map])

        # Translate new fields.
        translated_classification = translate(maps[:classification_map], classification.upcase, "Classification", classification)
        translated_surface_type = translate(maps[:surface_type_map], surface_type.upcase, "Surface type", surface_type)
        translated_aircraft = maps[:aircraft_generic_map][critical_aircraft.upcase] || critical_aircraft

        # Third-party service permits get a diamond icon instead of a circle.
        third_party = translated_service_type == "Private and Third-Party Service"

        # Convert elevation from meters to feet.
        elevation_ft = (elevation_m * METER_TO_FEET).round(2)
        
        # Convert DMS (Degrees, Minutes, Seconds) to decimal degrees.
        decimal_latitude  = lat_deg + (lat_min / 60.0) + (lat_sec / 3600.0)
        decimal_longitude = -(lon_deg + (lon_min / 60.0) + (lon_sec / 3600.0))

        # Skip invalid coordinates
        next if decimal_latitude == 0 && decimal_longitude == 0

        # Skip coordinates outside valid Mexico range (filters data errors like XAGA's 11° longitude)
        next if decimal_latitude < 14 || decimal_latitude > 33
        next if decimal_longitude > -86 || decimal_longitude < -119

        # Determine the base icon name from the aerodrome type.
        case translated_aerodrome_type
        when "Aerodrome"
          base = "aerodrome"
        when "Heliport", "Heliport (Boat)", "Heliport Platform", "Heliplatform"
          base = "heliport"
        when "Seaplane Base"
          base = "seaplane_base"
        when "Takeoff Zone"
          base = "takeoff_zone"
        when "Aerodrome Heliport"
          # Use heliport icon in heliports layer, aerodrome icon in airports layer
          base = (layer_type == :heliports) ? "heliport" : "aerodrome"
        else
          base = "aerodrome"
        end

        # Determine which icon status to use: active, in_permit, or inactive.
        # Prefix match so qualified statuses like "Active (Third-Party Service
        # Permit in Process)" keep their color.
        if translated_status.start_with?("Active")
          icon_suffix = "active"
        elsif translated_status.start_with?("In Process")
          icon_suffix = "in_permit"
        else
          icon_suffix = "inactive"
        end

        base = "#{base}_3p" if third_party && THIRD_PARTY_BASES.include?(base)
        style_id = "#{base}_#{icon_suffix}"
        
        # Build a nicely formatted HTML description
        description = <<~HTML
          <head>
            <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
            <style>
              /* Basic styling reminiscent of ForeFlight */
              body {
                font-family: "Helvetica Neue", Helvetica, Arial, sans-serif;
                margin: 0;
                padding: 0;
                color: #333;
              }
              .airport-info {
                padding-top: 1px;
              }
              .airport-title {
                background-color: #1e374f;
                color: #fff;
                font-size: 40px;
                padding: 8px;
                margin-bottom: 1px;
              }
              table {
                width: 100%;
                border-collapse: collapse;
                padding-top: 1px;
                padding-bottom: 1px;
              }
              .label {
                width: 40%;
                font-weight: 600;
                padding: 4px;
                background-color: #f2f2f2;
                font-size: 40px;
              }
              .value {
                width: 60%;
                padding: 4px;
                font-size: 40px;
              }
              .spacer {
                height: 1px;
              }
            </style>
          </head>
          <body>
            <div class="airport-info">
              <div class="airport-title">#{name} (#{identifier})</div>
              <table>
                <tr>
                  <td class="label">File Number</td>
                  <td class="value">#{file_number}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Aerodrome Type</td>
                  <td class="value">#{translated_aerodrome_type}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Identifier</td>
                  <td class="value">#{identifier}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Name</td>
                  <td class="value">#{name}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">State</td>
                  <td class="value">#{state}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Municipality</td>
                  <td class="value">#{municipality}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Type of Operation</td>
                  <td class="value">#{translated_operation_type}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Type of Service</td>
                  <td class="value">#{translated_service_type}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Third-Party Services</td>
                  <td class="value">#{third_party ? 'Yes' : 'No'}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Classification</td>
                  <td class="value">#{translated_classification}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Reference Key</td>
                  <td class="value">#{reference_key}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Owner</td>
                  <td class="value">#{owner}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Elevation</td>
                  <td class="value">#{elevation_ft} ft (#{elevation_m} m)</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Coordinate System</td>
                  <td class="value">#{coord_system}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Latitude</td>
                  <td class="value">#{lat_deg}° #{lat_min}' #{lat_sec}"</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Longitude</td>
                  <td class="value">#{lon_deg}° #{lon_min}' #{lon_sec}"</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Runway Orientation</td>
                  <td class="value">#{runway_orient_1}#{runway_orient_2.empty? ? '' : ' / ' + runway_orient_2}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Runway Dimensions</td>
                  <td class="value">#{runway_length.empty? ? 'N/A' : runway_length_ft.to_s + ' ft (' + runway_length.to_s.sub('.0', '') + ' m)'}#{runway_width.empty? ? '' : ' × ' + runway_width_ft.to_s + ' ft (' + runway_width.to_s.sub('.0', '') + ' m)'}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Runway Surface</td>
                  <td class="value">#{translated_surface_type}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Critical Aircraft</td>
                  <td class="value">#{translated_aircraft}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Issue Date</td>
                  <td class="value">#{translated_issue_date}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Permit/Authorization Duration</td>
                  <td class="value">#{translated_permit_duration}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Expiration Date</td>
                  <td class="value">#{translated_expiration_date}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Active?</td>
                  <td class="value">#{translated_active}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Status</td>
                  <td class="value">#{translated_status}</td>
                </tr>
                <tr>
                  <td colspan="2" class="spacer"></td>
                </tr>
                <tr>
                  <td class="label">Coordination Airport</td>
                  <td class="value">#{coordination_apt}</td>
                </tr>
              </table>
            </div>
          </body>
        HTML

        # Build a description string using the translated field names and values.
        description2 = <<~DESC
          File Number: #{file_number}
          Aerodrome Type: #{translated_aerodrome_type}
          Identifier: #{identifier}
          Name: #{name}
          State: #{state}
          Municipality: #{municipality}
          Type of Operation: #{translated_operation_type}
          Type of Service: #{translated_service_type}
          Third-Party Services: #{third_party ? 'Yes' : 'No'}
          Classification: #{translated_classification}
          Reference Key: #{reference_key}
          Owner: #{owner}
          Elevation: #{elevation_ft} ft (#{elevation_m} m)
          Coordinate System: #{coord_system}
          Latitude: #{lat_deg}° #{lat_min}' #{lat_sec}"
          Longitude: #{lon_deg}° #{lon_min}' #{lon_sec}"
          Runway Orientation: #{runway_orient_1}#{runway_orient_2.empty? ? '' : ' / ' + runway_orient_2}
          Runway Dimensions: #{runway_length.empty? ? 'N/A' : runway_length_ft.to_s + ' ft (' + runway_length.to_s.sub('.0', '') + ' m)'}#{runway_width.empty? ? '' : ' × ' + runway_width_ft.to_s + ' ft (' + runway_width.to_s.sub('.0', '') + ' m)'}
          Runway Surface: #{translated_surface_type}
          Critical Aircraft: #{translated_aircraft}
          Issue Date: #{translated_issue_date}
          Permit/Authorization Duration: #{translated_permit_duration}
          Expiration Date: #{translated_expiration_date}
          Active?: #{translated_active}
          Status: #{translated_status}
          Coordination Airport: #{coordination_apt}
        DESC

        puts description2

        # Create a Placemark for this row.
        xml.Placemark do
          # Some rows don't include an identifier, so use the name for those
          id_value = identifier == "X" ? name : identifier
          xml.name(id_value)
          xml.styleUrl("##{style_id}")
          # Use CDATA to preserve formatting and special characters.
          xml.description("<![CDATA[#{description}]]>")
          xml.Point do
            # KML requires coordinates in "longitude,latitude,altitude" format (altitude in meters).
            xml.coordinates("#{decimal_longitude},#{decimal_latitude},#{elevation_m}")
          end
        end
      end
    end
  end
  end
  puts "KML file created successfully: #{kml_file}"

  # --- Package the KML as a KMZ File ---
  puts "Packaging KML into KMZ file..."
  # Remove existing KMZ file if it exists.
  FileUtils.rm_f(kmz_file)
  # A KMZ is a ZIP file containing the KML file named "doc.kml"
  Zip::File.open(kmz_file, create: true) do |zipfile|
    zipfile.add("doc.kml", kml_file)
    # Add a "files" folder with all the icon PNGs inside the KMZ.
    zipfile.mkdir("files") unless zipfile.find_entry("files/")
    ICON_BASES.each do |base|
      ["active", "in_permit", "inactive"].each do |suffix|
        icon_path = "assets/#{base}_#{suffix}.png"
        zipfile.add("files/#{base}_#{suffix}.png", icon_path)
      end
    end
  end
  puts "KMZ file created successfully: #{kmz_file}"
end

# --- Main Execution: Generate both layers ---
# Prepare translation maps hash
translation_maps = {
  aerodrome_type_map: aerodrome_type_map,
  operation_type_map: operation_type_map,
  service_type_map: service_type_map,
  active_map: active_map,
  status_map: status_map,
  issue_date_map: issue_date_map,
  expiration_date_map: expiration_date_map,
  duration_units_map: duration_units_map,
  classification_map: classification_map,
  surface_type_map: surface_type_map,
  aircraft_generic_map: aircraft_generic_map
}

# Generate Airports Layer
puts "=== Generating Airports Layer ==="
generate_kml_for_layer(excel_file, kml_file_apts, kmz_file_apts, :airports, "FEMPPA Mexican Airports", translation_maps)

# Generate Heliports Layer
puts "=== Generating Heliports Layer ==="
generate_kml_for_layer(excel_file, kml_file_heli, kmz_file_heli, :heliports, "FEMPPA Mexican Heliports", translation_maps)

# --- Step 3: Create the Custom Pack Folder Structure and manifest.json ---
puts "Creating custom pack folder structure..."
# Remove any existing build directory.
FileUtils.rm_rf(build_dir) if Dir.exist?(build_dir)
FileUtils.mkdir_p(navdata_dir)

# Create the manifest.json content with dynamic dates.
today = Date.today
expiration = today >> 4  # 4 months from today
manifest_content = {
  "name" => "Mexican Airports",
  "version" => 2.7,
  "expirationDate" => expiration.strftime("%Y%m%dT000000"),
  "effectiveDate" => today.strftime("%Y%m%dT000000"),
  "noShare" => "true",
  "organizationName" => "FEMPPA"
}
File.write(File.join(build_dir, "manifest.json"), JSON.pretty_generate(manifest_content))

# Copy both KMZ files into the navdata directory.
FileUtils.cp(kmz_file_apts, File.join(navdata_dir, "FEMPPA Apts 12-26.kmz"))
FileUtils.cp(kmz_file_heli, File.join(navdata_dir, "FEMPPA Heli 12-26.kmz"))
puts "Custom pack structure created successfully in '#{build_dir}'"

# --- Step 4: Package the Custom Pack as a ZIP File ---
puts "Packaging the custom pack into a ZIP file..."
# Remove existing custom pack ZIP if it exists.
FileUtils.rm_f(custom_pack_zip)
def zip_directory(input_dir, output_file)
  entries = Dir.entries(input_dir) - %w[. ..]
  Zip::File.open(output_file, create: true) do |zipfile|
    write_entries(entries, input_dir, '', zipfile)
  end
end

def write_entries(entries, path, parent_path, zipfile)
  entries.each do |entry|
    full_path = File.join(path, entry)
    zip_entry = parent_path.empty? ? entry : File.join(parent_path, entry)
    if File.directory?(full_path)
      zipfile.mkdir(zip_entry)
      sub_entries = Dir.entries(full_path) - %w[. ..]
      write_entries(sub_entries, full_path, zip_entry, zipfile)
    else
      zipfile.add(zip_entry, full_path)
    end
  end
end

zip_directory(build_dir, custom_pack_zip)
puts "Custom pack ZIP file created successfully: #{custom_pack_zip}"

# --- Step 5: Report values that are missing from the translation maps ---
# Printed last so it's visible at the end of the (very long) build output.
if UNTRANSLATED.empty?
  puts "UNTRANSLATED VALUES: none"
else
  puts "UNTRANSLATED VALUES: #{UNTRANSLATED.values.sum(&:size)} - add them to the translation maps and rebuild"
  UNTRANSLATED.each do |field, values|
    values.each { |value, count| puts "  #{field}: #{value.inspect} (#{count}x)" }
  end
  exit 1
end
