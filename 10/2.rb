require 'matrix'
require_relative '1'

def part2(input)
  parse(input).sum do |task|
    _, buttons, result = task

    max_coeffs = max_coeffs_per_vector(buttons, result)
    vectors = max_coeffs.keys.sort_by(&:sum) # sort for speeding up only
    solve(vectors, result, max_coeffs)
  end
end

def solve(vectors, result, max_coeffs)
  rank = Matrix.rows(vectors).rank

  basis = vectors.combination(rank).detect do |possible_basis|
    Matrix.rows(possible_basis).rank == rank
  end

  dependent_vectors = vectors - basis
  solutions = []

  if result.size == rank
    main_det = Matrix.rows(basis).det

    if dependent_vectors.empty?
      return int_cramer(basis, result, main_det).sum
    else
      all_cases = dependent_vectors_coeff_possibilities(dependent_vectors, max_coeffs)
      all_cases.filter_map do |coeffs|
        dependent_component = dependent_vectors.zip(coeffs).map { |v, c| v * c }.reduce(:+)

        final_result = (0...dependent_component.size).map { |i| result[i] - dependent_component[i] }

        solution = int_cramer(basis, final_result, main_det)
        if solution
          solutions << solution + coeffs
        end
      end
    end
  else
    if dependent_vectors.empty?
      (0...result.size).to_a.combination(result.size - rank).each do |dependent_coords|
        new_basis = basis.map do |vec|
          vec.to_a.each_with_index.reject { |_, i| dependent_coords.include?(i) }.map(&:first)
        end

        main_det = Matrix.rows(new_basis).det
        next if main_det.zero?

        final_result = result.to_a.each_with_index.reject { |_, i| dependent_coords.include?(i) }.map(&:first)

        solution = int_cramer(new_basis, final_result, main_det)

        return solution.sum if solution
      end
    else
      all_cases = dependent_vectors_coeff_possibilities(dependent_vectors, max_coeffs)
      all_cases.filter_map do |coeffs|
        dependent_component = dependent_vectors.zip(coeffs).map { |v, c| v * c }.reduce(:+)

        final_result = (0...dependent_component.size).map { |i| result[i] - dependent_component[i] }

        (0...result.size).to_a.combination(result.size - rank).detect do |dependent_coords|
          new_basis = basis.map do |vec|
            vec.to_a.each_with_index.reject { |_, i| dependent_coords.include?(i) }.map(&:first)
          end
          main_det = Matrix.rows(new_basis).det
          next if main_det.zero?

          final_result = final_result.to_a.each_with_index.reject { |_, i| dependent_coords.include?(i) }.map(&:first)

          solution = int_cramer(new_basis, final_result, main_det)

          if solution
            solutions << solution + coeffs
          end

          true
        end
      end
    end
  end

  solutions.map(&:sum).min
end

def int_cramer(matrix, result, main_det)
  matrix.each_index.map do |vector_ind|
    var_vectors = matrix.clone
    var_vectors[vector_ind] = result

    det_var = Matrix.rows(var_vectors).det

    div, mod = det_var.divmod(main_det)
    (mod.zero? && div >= 0) ? div : break
  end
end

def dependent_vectors_coeff_possibilities(dependent_vectors, max_coeffs)
  if dependent_vectors.size == 1
    return (0..max_coeffs[dependent_vectors[0]]).map { [it] }
  end

  dependent_vectors.map { max_coeffs[it] }.map { |e| (0..e).to_a }.reduce do |acc, e|
    acc.product(e).map(&:flatten)
  end
end

def max_coeffs_per_vector(buttons, result)
  dim = result.size

  buttons.each_with_object({}) do |button, acc|
    vector = Array.new(dim) { 0 }
    button.each { |ind| vector[ind] = 1 }

    acc[Vector.elements(vector)] = result.values_at(*button).min
  end
end

test = <<~TEST
  [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
  [...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
  [.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}
TEST
part2(test).then { fail "part2(test) returned #{it} instead of 33" if it != 33 }

test2 = <<~TEST
  [####.] (0,1,4) (1,2,3) (2,3,4) (1,3) (0,3) {24,12,4,30,9}
TEST
part2(test2).then { fail "part2(test2) returned #{it} instead of 35" if it != 35 }
