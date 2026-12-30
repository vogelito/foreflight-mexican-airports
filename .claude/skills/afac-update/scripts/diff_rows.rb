# Usage: ruby .claude/skills/afac-update/scripts/diff_rows.rb OLD.xlsx NEW.xlsx [--keys]
# Row-by-row diff of two AFAC releases, for the changelog. Rows are matched by
# file number (NO. DE EXPEDIENTE); duplicated file numbers are matched by
# file number + designator. Columns are matched by header name, and only
# columns present in BOTH files are compared (a column that was added or
# removed is not reported per row).
#
# Output sections: ADDED, REMOVED, CHANGED (each changed field as old -> new).
# With --keys, only prints key-uniqueness stats.
require_relative 'afac_cols'

old_path, new_path, flag = ARGV

def norm(v)
  s = v.is_a?(Float) && v == v.floor ? v.to_i.to_s : v.to_s
  s.gsub(/\s+/, ' ').strip
end

# Headers can repeat (NOMBRE is both name and owner): label by position-of-occurrence.
def label_headers(hdrs)
  seen = Hash.new(0)
  hdrs.map { |h| seen[h] += 1; seen[h] > 1 ? "#{h} (#{seen[h]})" : h }
end

def load_labeled(path)
  s = Roo::Excelx.new(path).sheet(0)
  hdrs = label_headers(AfacCols.headers(s))
  rows = (3..s.last_row).filter_map do |r|
    row = s.row(r)
    next if row.all? { |v| norm(v).empty? }
    { r: r, data: hdrs.each_with_index.to_h { |h, i| [h, norm(row[i])] } }
  end
  [hdrs, rows]
end

old_h, old_rows = load_labeled(old_path)
new_h, new_rows = load_labeled(new_path)

FILE_NO = old_h.find { |h| h.start_with?('NO. DE EXPEDIENTE') }
DESIG = 'DESIGNADOR'
NAME = 'NOMBRE'

def keyed(rows)
  counts = rows.map { |x| x[:data][FILE_NO] }.tally
  rows.group_by do |x|
    fn = x[:data][FILE_NO]
    counts[fn] > 1 || fn.empty? ? "#{fn}|#{x[:data][DESIG]}" : fn
  end
end

if flag == '--keys'
  [[old_path, old_rows], [new_path, new_rows]].each do |p, rows|
    k = keyed(rows)
    dups = k.select { |_, v| v.size > 1 }
    puts "#{p}: rows=#{rows.size} keys=#{k.size} still-ambiguous=#{dups.size}"
    dups.each { |key, v| puts "  #{key.inspect}: rows #{v.map { |x| x[:r] }.join(', ')}" }
  end
  exit
end

common = old_h & new_h
puts "Compared columns: #{common.size} (only in old: #{(old_h - new_h).inspect}, only in new: #{(new_h - old_h).inspect})"

ok = keyed(old_rows)
nk = keyed(new_rows)

def ident(d)
  "X#{d[DESIG]} #{d[NAME]} (#{d[FILE_NO]}, #{d['ESTADO']})".gsub(/\AX /, '(no ID) ')
end

added = (nk.keys - ok.keys).sort
removed = (ok.keys - nk.keys).sort
puts "\nADDED (#{added.sum { |k| nk[k].size }})"
added.each { |k| nk[k].each { |x| puts "  row #{x[:r]}: #{ident(x[:data])} | #{x[:data]['TIPO AERÓDROMO']} | #{x[:data]['SITUACIÓN']}" } }
puts "\nREMOVED (#{removed.sum { |k| ok[k].size }})"
removed.each { |k| ok[k].each { |x| puts "  row #{x[:r]}: #{ident(x[:data])} | #{x[:data]['TIPO AERÓDROMO']} | #{x[:data]['SITUACIÓN']}" } }

changed = []
(ok.keys & nk.keys).each do |k|
  if ok[k].size != nk[k].size
    puts "\nWARNING: key #{k.inspect} has #{ok[k].size} old row(s) and #{nk[k].size} new row(s); extras not compared"
  end
  ok[k].zip(nk[k]).each do |o, n|
    next unless o && n
    diffs = common.reject { |h| o[:data][h] == n[:data][h] }
    changed << [n, diffs.map { |h| "    #{h}: #{o[:data][h].inspect} -> #{n[:data][h].inspect}" }] unless diffs.empty?
  end
end
puts "\nCHANGED (#{changed.size})"
changed.sort_by { |n, _| n[:r] }.each do |n, lines|
  puts "  row #{n[:r]}: #{ident(n[:data])}"
  puts lines
end
