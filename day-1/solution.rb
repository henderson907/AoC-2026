input = File.read("input.txt").split.map(&:to_i)

# Part 1
input_hash = input.each_with_object(Hash.new(0)) { |num, hash| hash[num] += 1 }
top_3 = input_hash.sort_by { |num, count| count }.last(3).to_h

solution = top_3.keys.reduce(:*)
p solution # 112105312

# Part 2
bottom_3 = input_hash.sort_by { |num, count| count }.first(3).to_h
solution_2 = bottom_3.keys.reduce(:*)
p solution_2 #142554384
