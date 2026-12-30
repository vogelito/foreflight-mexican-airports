# Usage: ruby .claude/skills/afac-update/scripts/new_values.rb OLD.xlsx NEW.xlsx
# Lists category values that appear in NEW but not OLD (case-insensitive), with
# the rows that use them. Each one needs an entry in the matching translation
# map in script/create_custom_pack.rb, or it will show up in Spanish.
# Columns are found by header name in each file, so a schema shift between the
# two files doesn't scramble the comparison.
require_relative 'afac_cols'

COLS = { 'TIPO AERÓDROMO' => 'type', 'TIPO DE OPERACIÓN' => 'operation',
         'TIPO DE SERVICIO' => 'service', 'CLASIFICACION' => 'classification',
         'TIPO DE SUPERFICIE' => 'surface', 'AERONAVE CRITICA' => 'critical aircraft',
         'DURACIÓN' => 'duration', 'SITUACIÓN' => 'status' }

# Returns { header => [[row_number, value, row], ...] }; headers missing from the
# file (e.g. AERONAVE CRITICA in some releases) map to an empty list.
def load(path)
  s = Roo::Excelx.new(path).sheet(0)
  hdrs = AfacCols.headers(s)
  rows = (3..s.last_row).map { |r| [r, s.row(r)] }
  COLS.keys.to_h do |h|
    i = hdrs.index { |x| x.start_with?(h) }
    [h, i ? rows.map { |r, row| [r, row[i].to_s.strip, row] } : []]
  end
end

old_data = load(ARGV[0])
new_data = load(ARGV[1])

COLS.each do |h, name|
  old_vals = old_data[h].map { |_, v, _| v.upcase }.uniq
  found = new_data[h].reject { |_, v, _| v.empty? || old_vals.include?(v.upcase) }
                     .map { |r, v, row| "row #{r}: #{v.inspect} [#{row[2]} #{row[3].to_s.gsub(/\s+/, ' ')}]" }
  puts found.empty? ? "#{name}: no new values" : "#{name}:\n  " + found.join("\n  ")
end
