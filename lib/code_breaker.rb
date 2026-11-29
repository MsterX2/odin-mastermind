class CodeBreaker
  attr_writer :is_human

  def initialize(game_context)
    @code_size = game_context.code_size
    @is_human = true
  end

  def get_color(colors)
    if @is_human
      loop do
        user_selection = gets.chomp
        break user_selection if colors.include? user_selection
        p "color #{user_selection} invalid"
      end
    else
      
    end
  end

  def get_player_guess(colors)
    puts "colores disponibles"
    p colors
    Array.new(@code_size) {get_color(colors)}
  end
end