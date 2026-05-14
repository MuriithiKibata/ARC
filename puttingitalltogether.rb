require_relative "autocorrect"
require_relative "levenshtein"

class AdvancedAutoCorrect
    def initialize
        @autocorrect = AutoCorrect.new(glossary = {
                                    "teh" => "the",
                                    "cll" => "call",
                                    "recieve" => "receive",
                                    "definately" => "definitely"
                         
                               })
        @levenshtein_dist = Levenshtien.new()
       raw_dictionary = [
      "We", "need", "to", "accountant", "confirm", "that", 
      "the", "check", "for", "upcoming", "conference", 
      "has", "cleared", "payment", "payments", "invoice", "vendor", "Vendors", "permit", "pamanent"
    ]
    # convert the array into and hash of arrays e.g. { 2 => [We]}
    @dictionary = raw_dictionary.group_by(&:length)
    end

    def correct(text)
        corrected_sentence = @autocorrect.stream_processor(text) do |unknown_word|
            best_match(unknown_word)
        end 
        corrected_sentence
    end

   
    def best_match(word, max_distance = 2)
      return word if word.empty?
        
       min_length = word.length - max_distance
       max_length = word.length + max_distance

       candidates = (min_length..max_length).flat_map do |num|
        @dictionary[num] || []
       end  
       #Just return the word if theres nothing within the range
       return word if candidates.empty?
       # In the case that the word actually exists in the dictionary
       return word if candidates.include?(word)

       best_match = word
       lowest_score = Float::INFINITY
       candidates.each do |candidate|
       score = @levenshtein_dist.min_distance(word, candidate)

       if score < lowest_score
        lowest_score = score
        best_match = candidate
       end
    end

    lowest_score <= max_distance ? best_match : word
end

end



autocorrect_engine = AdvancedAutoCorrect.new()

puts(autocorrect_engine.correct(
"We definately need to cll teh accointant to cofirm that the check for the ucoming conference has cleared. 
Vendrs ned pament"))