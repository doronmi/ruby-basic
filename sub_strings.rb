# Implement a method #substrings that takes a word as the first argument
#  and then an array of valid substrings (your dictionary) as the second argument. 
#  It should return a hash listing each substring (case insensitive) that was found 
#  in the original string and how many times it was found.
#

def substrings (phrase,dictionary)
  res=Hash.new
  max_splits=phrase.length+1

  dictionary.each do |dic_word|
    splitted_phrase=phrase.downcase.split(dic_word,max_splits)
    if splitted_phrase.length>1
      res[dic_word] = splitted_phrase.length-1
    end
  end
  
  res
end


# p "this is a phrase that has 3 tees".split("this",30)
# p "this is a phrase that has 3 tees".split("is",30)
# p "this is a phrase that has 3 tees".split("tees",30)
# p "this is a phrase that has 3 tees".split("t",30)
# p "this is a phrase that has 3 tees".split("e",30)
# p "this is a phrase that has 3 tees".split("s",30)

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

puts substrings("below", dictionary)
# { "below" => 1, "low" => 1 }

puts substrings("Howdy partner, sit down! How's it going?", dictionary)
# { "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1, "it" => 2, "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 }

#Add line to commit