require_relative "hint_calculator"

class CodeBreaker
  include HintCalculator

  attr_writer :is_human

  def initialize(game_context)
    @code_size = game_context.code_size
    @is_human = true
    @candidate_codes = false
  end

  def get_color(colors, feedback)
    loop do
      user_selection = gets.chomp
      break user_selection if colors.include? user_selection
      p "color #{user_selection} invalid"
    end
  end

  def get_player_guess(colors, feedback)
    unless @is_human
      @candidate_codes ||= colors.repeated_permutation(@code_size).to_a
      if feedback
        @candidate_codes.filter! do |element|
          simulated_feedback = check_guess(element, @last_try)
          simulated_feedback == feedback
        end
      end
      @last_try = @candidate_codes.sample
      return @last_try
    end
    puts "colores disponibles"
    p colors
    @last_try = Array.new(@code_size) {get_color(colors, feedback)}
  end
end