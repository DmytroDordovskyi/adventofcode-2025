def part1(input)
  resolve(input, &method(:cond2))
end

def part2(input)
  resolve(input, &method(:cond_multi))
end

def resolve(input, &cond)
  parse(input).sum do |interval|
    interval.reduce(0) do |sum, num|
      cond.(num) ? sum + num : sum
    end
  end
end

def cond2(num)
  num_str = num.to_s
  mid = num_str.size / 2
  num_str[0...mid] == num_str[mid..-1]
end

def cond_multi(num)
  num_str = num.to_s.chars
  size = num_str.size

  (1..size / 2).any? do |chunk_size|
    next false unless size % chunk_size == 0

    num_str.each_slice(chunk_size).each_cons(2).all? { |c1, c2| c1 == c2 }
  end
end

def parse(input)
  input.split(',').
    map { |range| range.split('-').map(&:to_i) }.
    map { |from, to| from..to }
end

test = <<~TEST
  11-22,95-115,998-1012,1188511880-1188511890,222220-222224,
  1698522-1698528,446443-446449,38593856-38593862,565653-565659,
  824824821-824824827,2121212118-2121212124
TEST
part1(test).
  then { fail "part1(test) returned #{it} instead of 1227775554" if it != 1227775554 }

part2(test).
  then { fail "part2(test) returned #{it} instead of 4174379265" if it != 4174379265 }
