file = File.open(File.join(__dir__, "01_input.txt"))
ids = file.readlines.map { it.chomp.to_i }
ids_by_count_desc = ids.tally.sort_by { |k, v| -v }.map(&:first)

most_common_ids = ids_by_count_desc.first(3)
p most_common_ids.reduce(:*)

least_common_ids = ids_by_count_desc.last(3)
p least_common_ids.reduce(:*)
