module Enumerable

  def my_each_with_index
    if !block_given? 
      return to_enum(:my_each_with_index)
    end

    counter = 0
    my_each do |element|
      yield element, counter
      counter += 1
    end 
    self
  end

  def my_select
    if !block_given? 
      return to_enum(:my_select)
    end 

      my_array = []
      my_each do |n|
      answer = yield n

        if answer == true 
        my_array << n
        end
      end 
      my_array
  end


  def my_all?
    if !block_given? 
      return to_enum(:my_all?)
    end 

    my_each do |element|
      answer = yield element
      if answer == false
        return false 
      end
    end
    true
  end

  def my_any? 
    if !block_given? 
      return to_enum(:my_any?)
    end 

    my_each do |element|
      answer = yield element
      if answer == true
        return true 
      end
    end
    false
  end

  def my_none? 
    if !block_given? 
      return to_enum(:my_none?)
    end 

   my_each do |element|
      answer = yield element
      if answer == true
        return false
      end
    end
    true
  end

  def my_count
    if !block_given? 
      return self.count()
    end

    counter = 0 

    my_each do |element|
      answer = yield element 
      if answer == true 
        counter += 1
      end
    end
    counter
  end


  def my_map
    if !block_given?
      return to_enum(:my_map)
    end

    my_array = []
      my_each do |element|
      answer = yield element 
      my_array << answer
      end
    my_array
  end



  def my_inject(initial)
     if !block_given? 
      return to_enum(:my_inject)
    end

    sum = initial
    my_each do |element|
      answer = yield sum, element
      sum = answer
    end
    sum
  end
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
 
