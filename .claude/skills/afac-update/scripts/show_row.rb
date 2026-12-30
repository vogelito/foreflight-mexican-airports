# Usage: ruby .claude/skills/afac-update/scripts/show_row.rb FILE.xlsx ID [ID ...]
# Prints every column (index, header, value) of each row whose designator
# matches ID. IDs may be given with or without the X prefix (XTUY or TUY).
require_relative 'afac_cols'

file, *ids = ARGV
s = Roo::Excelx.new(file).sheet(0)
hdrs = AfacCols.headers(s)
ids = ids.map { |id| id.upcase.sub(/\AX/, '') }

(3..s.last_row).each do |r|
  row = s.row(r)
  next unless ids.include?(row[2].to_s.strip.upcase)
  puts "== row #{r}: X#{row[2].to_s.strip}"
  row.each_with_index { |v, i| puts "  #{i}: #{hdrs[i]} = #{v.to_s.gsub(/\s+/, ' ').strip.inspect}" }
end
