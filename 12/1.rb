def part1(input)
  shapes, tasks = parse(input)
  all_shapes = shapes.map { rotations_and_flips(it) }

  shapes_densities = shapes.map do |shape|
    shape.flatten.count('#')
  end

  tasks.count do |task|
    rows, cols, present_ids = task

    cells_to_put = present_ids.each_with_index.sum do |count, i|
      shapes_densities[i] * count
    end

    rows * cols >= cells_to_put && shapes_fit_region?(task, all_shapes)
  end
end

def shapes_fit_region?(task, all_shapes)
  rows, cols, present_ids = task

  presents_to_put = present_ids.each_with_index.reduce([]) { |acc, (e, i)| acc + [i] * e }

  board = Array.new(rows) { Array.new(cols) { '.' } }

  solve(board, presents_to_put, 0, all_shapes)
end

def solve(board, presents_to_put, id, all_shapes)
  shape_id = presents_to_put[id]

  return true if shape_id.nil?

  all_shapes[shape_id].each do |shape|
    (0..board.size - shape.size).each do |start_i|
      (0..board[0].size - shape[0].size).each do |start_j|
        if can_fit?(board, shape, start_i, start_j)
          new_board = board.map(&:clone)
          shape.each_with_index do |shape_row, si|
            shape_row.each_with_index do |shape_cell, sj|
              if shape_cell != '.'
                new_board[si + start_i][sj + start_j] = '#'
              end
            end
          end

          return true if solve(new_board, presents_to_put, id + 1, all_shapes)
        end
      end
    end
  end

  false
end

def can_fit?(board, shape, start_i, start_j)
  fit = true

  shape.each_with_index do |row, si|
    break unless fit
    row.each_with_index do |cell, sj|
      if cell != '.' && board[si + start_i][sj + start_j] != '.'
        fit = false
        break
      end
    end
  end

  fit
end

def rotations_and_flips(shape)
  rotations_and_flips = [shape, shape.map(&:reverse)]

  3.times do
    # 90, 180, 270
    shape = shape.transpose.reverse
    rotations_and_flips << shape
    rotations_and_flips << shape.map(&:reverse)
  end

  rotations_and_flips.uniq
end

def parse(input)
  *shapes_data, tasks_data = input.split("\n\n")

  shapes = shapes_data.each_with_object([]) do |shape_data, acc|
    num, *board = shape_data.split("\n")
    acc[num.to_i] = board.map(&:chars)
  end

  tasks = tasks_data.split("\n").map do |region_data|
    rows, cols, present_ids = region_data.match(/(\d+)x(\d+): (.*)/).captures
    [rows.to_i, cols.to_i, present_ids.split(' ').map(&:to_i)]
  end

  [shapes, tasks]
end

test = <<~TEST
  0:
  ###
  ##.
  ##.

  1:
  ###
  ##.
  .##

  2:
  .##
  ###
  ##.

  3:
  ##.
  ###
  ##.

  4:
  ###
  #..
  ###

  5:
  ###
  .#.
  ###

  4x4: 0 0 0 0 2 0
  12x5: 1 0 1 0 2 2
  12x5: 1 0 1 0 3 2
TEST

part1(test).then { fail "part1(test) returned #{it} instead of 2" if it != 2 }
