def part1(input)
  parse(input).sum { find_max(it, 2) }
end

def part2(input)
  parse(input).sum { find_max(it, 12) }
end

def parse(input)
  input.split("\n").map { it.chars.map(&:to_i) }
end

def find_max(bank, count)
  start_pos = 0
  digits = []

  count.times do |n|
    end_pos = bank.length - count + n

    max_index = (start_pos..end_pos).max_by { bank[it] }

    digits << bank[max_index]
    start_pos = max_index + 1
  end

  digits.join.to_i
end

test = <<~TEST
  987654321111111
  811111111111119
  234234234234278
  818181911112111
TEST
part1(test).
  then { fail "part1(test) returned #{it} instead of 357" if it != 357 }

part2(test).
  then { fail "part2(test) returned #{it} instead of 3121910778619" if it != 3121910778619 }
