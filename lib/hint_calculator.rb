module HintCalculator
  def check_guess(solution, secret_code)
    colors_count = secret_code.reduce(Hash.new(0)) do |color_list, color|
      color_list[color] += 1
      color_list
    end

    black_hints, white_hints = solution.zip(secret_code).reduce([0, Hash.new(0)]) do |hints, (player_guess, solution_color)|
      if player_guess == solution_color
        hints[0] +=1
        colors_count[player_guess] -= 1
        colors_count.delete(player_guess) if colors_count[player_guess] == 0
      else
        hints[1][player_guess] += 1
      end
      hints
    end

    white_hints = white_hints.reduce(0) do |hints, (color, counter)|
      if colors_count.key?(color)
        hints += [counter, colors_count[color]].min
      end

      hints
    end

    [black_hints, white_hints]
  end
end