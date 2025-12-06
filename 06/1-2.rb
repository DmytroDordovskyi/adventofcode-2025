def part1(input)
  matrix, operations = parse1(input)

  matrix.each_with_index.sum do |vector, i|
    vector.reduce(operations[i].to_sym)
  end
end

def parse1(input)
  *matrix, operations = input.split("\n").map { it.strip.split(/\s+/) }
  matrix.map! { it.map(&:to_i) }

  [matrix.transpose, operations]
end

def part2(input)
  *num_data, op_data = input.split("\n").map { it.chars }

  num_starts = op_data.each_index.filter { |i| op_data[i] != ' ' }
  max_length = num_data.map { it.count }.max

  num_starts.each_with_index.sum do |current_start, i|
    next_start = num_starts[i + 1]
    # -2 => because of 1 space between columns
    current_finish = next_start ? next_start - 2 : max_length - 1

    numbers = current_finish.downto(current_start).map do |col_ind|
      num_data.map { |row| row[col_ind] }.join.to_i
    end

    numbers.reduce(op_data[current_start].to_sym)
  end
end

test = <<~TEST
  123 328  51 64 
   45 64  387 23 
    6 98  215 314
  *   +   *   +  
TEST

part1(test).
  then { fail "part1(test) returned #{it} instead of 4277556" if it != 4277556 }

part2(test).
  then { fail "part2(test) returned #{it} instead of 3263827" if it != 3263827 }
