def part1(input)
  board = parse(input)
  column = board[0].each_index.detect { board[0][it] == 'S' }

  start = [0, column]
  queue = [start]
  visited = {}
  splitters = Set.new

  while queue.length > 0
    current = queue.shift

    break if board.size - 1 == current[0]
    next if visited[current]

    visited[current] = true

    neighbors, splitter = neighbors_with_split(current, board)
    splitters.add(splitter) if splitter

    neighbors.each do |neighbor|
      queue.push(neighbor) unless visited[neighbor]
    end
  end

  splitters.size
end

def neighbors_with_split(current, board)
  below = [current[0] + 1, current[1]]

  neighbors = []
  if board_at(board, below) == '^'
    if current[1] > 0
      neighbors << [current[0] + 1, current[1] - 1]
    end
    if current[1] < board[0].size - 1
      neighbors << [current[0] + 1, current[1] + 1]
    end
    splitter = below if neighbors.any?
  else
    neighbors << below
    splitter = nil
  end

  [neighbors, splitter]
end

def part2(input)
  board = parse(input)
  cache = {}
  board[board.size - 1].each_index.sum do |col_index|
    path_count(board, [board.size - 1, col_index], cache)
  end
end

def path_count(board, pos, cache)
  return cache[pos] if cache[pos]
  return cache[pos] = 0 if pos[0] == 0

  above_pos = [pos[0] - 1, pos[1]]
  above = board_at(board, above_pos)
  return cache[pos] = 1 if above == 'S'

  cnt = 0
  if above != '^'
    cnt += path_count(board, above_pos, cache)
  end

  above_left_pos = [pos[0] - 1, pos[1] - 1]
  if board_at(board, above_left_pos) == '^'
    cnt += path_count(board, above_left_pos, cache)
  end

  above_right_pos = [pos[0] - 1, pos[1] + 1]
  if board_at(board, above_right_pos) == '^'
    cnt += path_count(board, above_right_pos, cache)
  end

  cache[pos] = cnt
end

def board_at(board, pos)
  board[pos[0]][pos[1]]
end

def parse(input)
  input.split("\n").map { it.split('') }
end

test = <<~TEST
  .......S.......
  ...............
  .......^.......
  ...............
  ......^.^......
  ...............
  .....^.^.^.....
  ...............
  ....^.^...^....
  ...............
  ...^.^...^.^...
  ...............
  ..^...^.....^..
  ...............
  .^.^.^.^.^...^.
  ...............
TEST

part1(test).then { fail "part1(test) returned #{it} instead of 21" if it != 21 }

part2(test).then { fail "part2(test) returned #{it} instead of 40" if it != 40 }
