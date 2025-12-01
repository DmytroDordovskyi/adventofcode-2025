START_POINT = 50
POINTS_COUNT = 100

def part1(input)
  current = START_POINT
  parse(input).reduce(0) do |count, turn|
    current = (current + turn) % POINTS_COUNT
    current.zero? ? count + 1 : count
  end
end

def part2(input)
  parse(input).reduce([0, START_POINT]) do |(count, current), turn|
    current_new = current + turn

    [count + cross_count(current, current_new),
     current_new % POINTS_COUNT]
  end.first
end

def parse(input)
  input.split("\n").map { |x| (x[0] == 'R' ? 1 : -1) * x[1..].to_i }
end

def cross_count(current, current_new)
  if current.zero?
    (current_new.abs / POINTS_COUNT)
  elsif current_new >= POINTS_COUNT
    (current_new / POINTS_COUNT)
  elsif current_new <= 0
    count = (current_new / POINTS_COUNT).abs
    count += 1 if current_new % POINTS_COUNT == 0
    count
  else
    0
  end
end

test = <<~TEST
  L68
  L30
  R48
  L5
  R60
  L55
  L1
  L99
  R14
  L82
TEST
part1(test).
  then { fail "part1(test) returned #{it} instead of 3" if it != 3 }

part2(test).
  then { fail "part2(test) returned #{it} instead of 6" if it != 6 }
