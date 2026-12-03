module Enumerable
  # Your code goes here
end

# You will first have to define my_each
# on the Array class. Methods defined in
# your enumerable module will have access
# to this method
class Array
  def my_each
    unless block_given?
      return to_enum(:my_each) 
    end 

    counter = 0 
    while counter < self.count()
     yield self[counter]  
      counter += 1
    end
    self
  end

end
