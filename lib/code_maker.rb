class CodeMaker
  attr_writer :is_human

  def initialize(game_context)
    @code_size = game_context.code_size
    @is_human = false
  end

  def get_color(colors)
    if @is_human
      loop do
        puts "colores disponibles"
        p colors
        user_selection = gets.chomp
        break user_selection if colors.include? user_selection
        p "color #{user_selection} invalid"
      end
    else
      colors.sample
    end
  end

  def create_secret_code(colors)
    Array.new(@code_size) {get_color colors}
  end
end