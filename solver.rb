day = ARGV.shift.to_i
part = ARGV.shift.to_i

# Load all .rb files from the day's folder
day_folder = day.to_s.rjust(2, '0')
Dir.glob("#{day_folder}/*.rb").sort.each do |file|
  require_relative file
end

# Exit early if no input is provided (terminal mode with no args)
if ARGV.empty? && STDIN.tty?
  puts "Solution Day ##{day} loaded (tests run automatically)"
  exit 0
end

input = ARGF.read

puts(case part
     when 1
       part1(input)
     when 2
       part2(input)
     else
       "Error: Wrong part number - #{part}"
     end)