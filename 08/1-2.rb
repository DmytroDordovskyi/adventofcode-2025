# Alternative solutions: use TSort#strongly_connected_components, not faster, but less code

def part1(input, connections = 1000)
  points = parse(input)
  sorted_edges = all_distances(points).sort_by(&:last)[0..connections - 1]

  graph = sorted_edges.each_with_object({}) do |(p1, p2, _dist), acc|
    acc[p1] ||= []
    acc[p1] << p2
    acc[p2] ||= []
    acc[p2] << p1
  end

  build_components(graph).map(&:size).sort.last(3).reduce(:*)
end

def build_components(graph)
  components = []
  visited = Set.new

  graph.each_key do |p1|
    next if visited.include?(p1)

    component = Set.new
    queue = [p1]
    while queue.any?
      current = queue.shift
      next if visited.include?(current)

      component << current
      visited << current

      graph[current].each do |neighbor|
        next if visited.include?(neighbor)
        queue.push(neighbor)
      end
    end
    components << component
  end

  components
end

def part2(input)
  points = parse(input)
  lengths = all_distances(points)

  sorted_edges = lengths.sort_by(&:last)

  sorted_edges.each_with_object({}) do |(p1, p2, _dist), graph|
    graph[p1] ||= []
    graph[p1] << p2
    graph[p2] ||= []
    graph[p2] << p1

    # No need to check unless all points were added
    next if graph.count < points.count

    return p1[0] * p2[0] if connected?(graph, points.count)
  end

  0 # not connected graph
end

def connected?(graph, points_count)
  start = graph.first.first # start from any key

  queue = [start]
  visited = Set.new

  while queue.any?
    current = queue.shift
    next if visited.include?(current)
    visited << current

    (graph[current] || []).each do |neighbor|
      next if visited.include?(neighbor)
      queue.push(neighbor)
    end
  end

  visited.count == points_count
end

def all_distances(points)
  points.combination(2).map { |p1, p2| [p1, p2, dist(p1, p2)] }
end

def dist(p1, p2)
  # sqrt is monotone, no need to apply to compare the real dist
  (p1[0] - p2[0]) ** 2 + (p1[1] - p2[1]) ** 2 + (p1[2] - p2[2]) ** 2
end

def parse(input)
  input.split("\n").map { it.split(',').map(&:to_i) }
end

test = <<~TEST
  162,817,812
  57,618,57
  906,360,560
  592,479,940
  352,342,300
  466,668,158
  542,29,236
  431,825,988
  739,650,466
  52,470,668
  216,146,977
  819,987,18
  117,168,530
  805,96,715
  346,949,466
  970,615,88
  941,993,340
  862,61,35
  984,92,344
  425,690,689
TEST

part1(test, 10).then { fail "part1(test, 10) returned #{it} instead of 40" if it != 40 }

part2(test).then { fail "part2(test) returned #{it} instead of 25272" if it != 25272 }
