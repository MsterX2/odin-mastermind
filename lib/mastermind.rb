require_relative "game_context"
require_relative "code_maker"
require_relative "code_breaker"
require_relative "hint_calculator"
require "colorize"

class Mastermind
  include HintCalculator

  def initialize(game_context = GameContext.new,
                 code_maker = CodeMaker.new(game_context),
                 code_breaker = CodeBreaker.new(game_context))
    @trys = game_context.trys
    @code_maker = code_maker
    @colors = game_context.colors
    @code_breaker = code_breaker
  end

  def play
    code_maker_human?
    secret_code = pick_secret_code
    code_breaker_human?
    guesses = guess_secret_code(secret_code)
    puts choose_winner(guesses)
  end

  def code_maker_human?
    puts "code maker are you human?"
    is_human = gets.to_s.chomp.downcase
    @code_maker.is_human = is_human == "yes" ? true : false
  end

  def code_breaker_human?
    puts "code breaker are you human?"
    is_human = gets.to_s.chomp.downcase
    @code_breaker.is_human = is_human == "yes" ? true : false
  end

  def pick_secret_code
     @code_maker.create_secret_code(@colors)
  end

  def guess_secret_code(secret_code)
    feedback = nil
    @trys.times do
      puts "---------------------------------------------------------------------------------"
      solution = @code_breaker.get_player_guess(@colors, feedback)
      feedback = check_guess(solution, secret_code)
      return true if feedback[0] == secret_code.size
      print "Pistas: "
      print "🔴 " * feedback[0]
      print "⚪ " * feedback[1]
      puts ""
    end
    false
  end

 

  def choose_winner(guesses)
    return "code breaker wins" if guesses 
    return "code maker wins"
  end
end