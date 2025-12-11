def part1(input)
  parse(input).sum do |task|
    indicator, buttons, _ = task

    current_state = [false] * indicator.size
    steps = 0
    queue = [[current_state, [], steps]]
    visited = Set.new

    while queue.any?
      current, current_button, steps = queue.shift

      new_current = toggle(current, current_button)

      next if visited.include?(new_current)
      visited.add new_current

      break if new_current == indicator

      buttons.each do |button|
        queue << [new_current, button, steps + 1]
      end
    end

    steps
  end
end

def toggle(current, current_button)
  new_current = current.clone
  current_button.each do |ind|
    new_current[ind] = !new_current[ind]
  end
  new_current
end

def parse(input)
  input.split("\n").map do
    indicator, buttons, counters = it.match(/\[(.*)\] (.+) \{(.+)\}/).captures
    [
      indicator.chars.map { it == '#' },
      buttons.split(' ').map { it.scan(/\d+/).map(&:to_i) },
      counters.split(',').map(&:to_i)
    ]
  end
end

test = <<~TEST
  [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
  [...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
  [.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}
TEST

part1(test).then { fail "part1(test) returned #{it} instead of 7" if it != 7 }
