def part1(input)
  parse(input).combination(2).map { area(*it) }.max
end

def part2(input)
  points = parse(input)
  points << points[0].dup

  verticals = []
  horizontals = []

  points.each_cons(2) do |p1, p2|
    if p1[0] == p2[0]
      verticals << [p1, p2]
    elsif p1[1] == p2[1]
      horizontals << [p1, p2]
    end
  end

  points.combination(2).filter_map do |(p1, p2)|
    next if p1[0] == p2[0] || p1[1] == p2[1]

    area(p1, p2) if inside?(p1, p2, verticals, horizontals)
  end.max
end

# Check if rectangle has intersections with horizontals or verticals
# it is fine if a line is on the border
# Use usual segment inequalities
# min < t*a + (1-t)*b < max where t on (0,1) should have a solution
# t > (min - b) / (a - b) && t < (max - b) / (a - b)
def inside?(p1, p2, verticals, horizontals)
  x_min, x_max = [p1[0], p2[0]].minmax
  y_min, y_max = [p1[1], p2[1]].minmax

  intersects = verticals.detect do |v1, v2|
    next false if v1[0] >= x_max || v1[0] <= x_min

    from = (y_min - v2[1]).to_f / (v1[1] - v2[1])
    to = (y_max - v2[1]).to_f / (v1[1] - v2[1])
    [from, to].min < 1 && [from, to].max > 0
  end
  return false if intersects

  intersects = horizontals.detect do |v1, v2|
    next false if v1[1] >= y_max || v1[1] <= y_min

    from = (x_min - v2[0]).to_f / (v1[0] - v2[0])
    to = (x_max - v2[0]).to_f / (v1[0] - v2[0])
    [from, to].min < 1 && [from, to].max > 0
  end

  !intersects
end

def area(p1, p2)
  ((p1[0] - p2[0]).abs + 1) * ((p1[1] - p2[1]).abs + 1)
end

def parse(input)
  input.split("\n").map { it.split(',').map(&:to_i) }
end

test = <<~TEST
  7,1
  11,1
  11,7
  9,7
  9,5
  2,5
  2,3
  7,3
TEST

part1(test).then { fail "part1(test) returned #{it} instead of 50" if it != 50 }

part2(test).then { fail "part2(test) returned #{it} instead of 24" if it != 24 }
