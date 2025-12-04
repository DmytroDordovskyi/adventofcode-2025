def part1(input)
  board = parse(input)
  find_to_remove(board).count
end

def part2(input)
  board = parse(input)

  all_removed = []

  loop do
    to_remove = find_to_remove(board)
    break unless to_remove.any?

    to_remove.each { |i, j| board[i][j] = 'x' }
    all_removed += to_remove
  end

  all_removed.count
end

def find_to_remove(board)
  to_remove = []
  board.each_with_index do |row, i|
    row.each_with_index do |cell, j|
      if cell == '@' && paper_neighbors(board, i, j).count < 4
        to_remove << [i, j]
      end
    end
  end
  to_remove
end

def paper_neighbors(board, i, j)
  [[i - 1, j - 1],
   [i - 1, j],
   [i - 1, j + 1],
   [i, j - 1],
   [i, j + 1],
   [i + 1, j - 1],
   [i + 1, j],
   [i + 1, j + 1]].filter do |di, dj|
    di >= 0 && di < board.length &&
      dj >= 0  && dj < board[0].length &&
      board[di][dj] == '@'
  end
end

def parse(input)
  input.split("\n").map(&:chars)
end

test = <<~TEST
  ..@@.@@@@.
  @@@.@.@.@@
  @@@@@.@.@@
  @.@@@@..@.
  @@.@@@@.@@
  .@@@@@@@.@
  .@.@.@.@@@
  @.@@@.@@@@
  .@@@@@@@@.
  @.@.@@@.@.
TEST
part1(test).
  then { fail "part1(test) returned #{it} instead of 13" if it != 13 }

part2(test).
  then { fail "part2(test) returned #{it} instead of 43" if it != 43 }
