input = File.read(File.join(__dir__, "02_input.txt")).chomp
# input = File.read(File.join(__dir__, "02_sample.txt")).chomp

input = "r" + input

def distance_between_colors(start, finish)
  colors = ["r", "o", "y", "g", "b", "v"]
  colors_length = colors.size

  distance = colors.index(finish) - colors.index(start)
  distance += colors_length if distance <= 0
  distance
end

def total_distance(input_array)
  distances = []
  input_array.each_with_index do |color, i|
    start_color, finish_color = color, input_array[i + 1]
    next if finish_color.nil?

    distances << distance_between_colors(start_color, finish_color)
  end
  distances.sum
end

p "Part 1"
p total_distance(input.chars)

colors_tally = input.chars.tally
new_input_array = []

until colors_tally.empty?
  max_distance = 0
  color_for_max_distance = ["", 0]
  colors_tally.map do |color, count|
    start_color = new_input_array.last || "r"
    current_distance = distance_between_colors(start_color, color)
    if current_distance > max_distance
      max_distance = current_distance
      color_for_max_distance = [color, count]
    end
  end
  new_input_array << Array.new(color_for_max_distance[1], color_for_max_distance[0])
  new_input_array.flatten!
  colors_tally.delete(color_for_max_distance[0])
end

p "Part 2"
p total_distance(new_input_array)
