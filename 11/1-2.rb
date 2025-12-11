def part1(input)
  count_paths('you', 'out', parse(input))
end

def part2(input)
  graph = parse(input)

  middle = count_paths('fft', 'dac', graph)

  # Positive : svr -> fft -> dac -> out
  # Zero     : svr -> dac -> fft -> out
  if middle.positive?
    count_paths('svr', 'fft', graph) *
      middle *
      count_paths('dac', 'out', graph)
  else
    count_paths('svr', 'dac', graph) *
      count_paths('dac', 'fft', graph) *
      count_paths('fft', 'out', graph)
  end
end

def count_paths(from, to, graph, cache = {})
  return cache[[from, to]] if cache[[from, to]]
  return 1 if from == to
  return 0 if from == 'out'

  cache[[from, to]] = graph[from].reduce(0) do |acc, node|
    acc + count_paths(node, to, graph, cache)
  end
end

def parse(input)
  input.split("\n").each_with_object({}) do |line, acc|
    from, to = line.split(': ')
    acc[from] = to.split(' ')
  end
end

test1 = <<~TEST
  aaa: you hhh
  you: bbb ccc
  bbb: ddd eee
  ccc: ddd eee fff
  ddd: ggg
  eee: out
  fff: out
  ggg: out
  hhh: ccc fff iii
  iii: out
TEST

part1(test1).then { fail "part1(test1) returned #{it} instead of 5" if it != 5 }

test2 = <<~TEST
  svr: aaa bbb
  aaa: fft
  fft: ccc
  bbb: tty
  tty: ccc
  ccc: ddd eee
  ddd: hub
  hub: fff
  eee: dac
  dac: fff
  fff: ggg hhh
  ggg: out
  hhh: out
TEST

part2(test2).then { fail "part2(test2) returned #{it} instead of 2" if it != 2 }
