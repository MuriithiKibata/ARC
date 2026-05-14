class AutoCorrect
  def initialize(glossary)
    @glossary = glossary
    @buffer = ""
  end

  def stream_processor(input, &fallback)
    output = ""

    input.each_char do |char|

        if char.match(/[a-zA-Z]/)
      
            @buffer << char
        else
            output << evaluate(&fallback) + char
        end
    end
        output << evaluate(&fallback) unless @buffer.empty?
        output
  end

  def evaluate(&fallback)
    replacement = ""

    if @glossary[@buffer]
        replacement = @glossary[@buffer]
    elsif block_given?
      replacement = fallback.call(@buffer)
    else
        replacement = @buffer
    end
    @buffer = ""
    replacement
  end

end

glossary = {
  "teh" => "the",
  "cll" => "call",
  "recieve" => "receive",
  "definately" => "definitely",
  "prze" => "prize"
}

# 2. Instantiate the engine
engine = AutoCorrect.new(glossary)

# print engine.stream_processor("teh quick brown fox to recieve the prze")