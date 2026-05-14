class Levenshtien 
    
    def min_distance(word1, word2)
       matrix = []

       for i in 0..word1.length
        matrix[i] = [i]
       end

       for j in 0..word2.length
        matrix[0][j] = j
       end
      

       # Populate matrix

       for i in 1..word1.length
        for j in 1..word2.length
            if word1[i - 1] == word2[j - 1]
                matrix[i][j] = [matrix[i - 1][j - 1], matrix[i - 1][j], matrix[i][j - 1]].min
            else
                matrix[i][j] = 1 + [matrix[i - 1][j - 1], matrix[i - 1][j], matrix[i][j - 1]].min
            end

        end
       end
       return matrix[word1.length][word2.length]
end
end

lev = Levenshtien.new()

# puts lev.min_distance("cars", "sow")
