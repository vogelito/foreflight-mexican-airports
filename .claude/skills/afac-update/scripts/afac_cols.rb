# Shared helper: find AFAC columns by header name (row 2) instead of fixed
# index, so the check scripts keep working when AFAC adds or removes a column.
require 'roo'

module AfacCols
  def self.headers(sheet)
    sheet.row(2).map { |v| v.to_s.gsub(/\s+/, ' ').strip.upcase }
  end

  # Index of the first header starting with `prefix` (case-insensitive).
  # Aborts if the header is missing, so a renamed column can't go unnoticed.
  def self.index(sheet, prefix)
    i = headers(sheet).index { |h| h.start_with?(prefix.upcase) }
    abort "Column starting with #{prefix.inspect} not found in header row 2" unless i
    i
  end
end
