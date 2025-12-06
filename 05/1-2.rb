def part1(input)
  ranges, ingredients = parse(input)

  ingredients.count do |ingredient|
    ranges.any? { |range| range.cover?(ingredient) }
  end
end

def part2(input)
  ranges, _ = parse(input)
  ranges.sort_by!(&:begin)

  merged = ranges.each_with_object([]) do |range, acc|
    previous = acc.last

    if previous.nil? || previous.end < range.begin
      acc << range
    else
      acc[-1] = (previous.begin..[previous.end, range.end].max)
    end
  end

  merged.sum(&:count)
end

def parse(input)
  ranges_data, ingredients_data = input.split("\n\n")
  ranges = ranges_data.split("\n").map do |range|
    from, to = range.split('-')
    (from.to_i..to.to_i)
  end

  ingredients = (ingredients_data || '').split("\n").map(&:to_i)
  [ranges, ingredients]
end

test = <<~TEST
  3-5
  10-14
  16-20
  12-18

  1
  5
  8
  11
  17
  32
TEST
part1(test).
  then { fail "part1(test) returned #{it} instead of 3" if it != 3 }

test2 = <<~TEST
  3-5
  10-14
  16-20
  12-18
TEST
part2(test2).
  then { fail "part2(test2) returned #{it} instead of 14" if it != 14 }
