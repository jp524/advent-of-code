file = File.open('01/01_input.txt')
ids = file.readlines.map { _1.chomp.to_i }
ids_by_count = ids.tally.sort_by { |k, v| -v }

most_common_ids_with_count = ids_by_count.first(3)
most_common_result = 1
most_common_ids_with_count.each do |num, count|
  most_common_result *= num
end
p most_common_result

least_common_ids_with_count = ids_by_count.last(3)
least_common_result = 1
least_common_ids_with_count.each do |num, count|
  least_common_result *= num
end
p least_common_result