input = File.read(File.join(__dir__, "02_input.txt")).chomp
# input = File.read(File.join(__dir__, "02_sample.txt")).chomp

colors = ["r", "o", "y", "g", "b", "v"]
colors_length = colors.size

distances = []

input = "r" + input

input.chars.each_with_index do |color, i|
  start_color, finish_color =  color, input[i + 1]
  start_p = colors.index(start_color)
  finish_p = colors.index(finish_color)
  next if finish_p.nil?

  distance = finish_p - start_p
  distance += colors_length if distance <= 0
  distances << distance
end

p distances.sum