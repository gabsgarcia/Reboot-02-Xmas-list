# > Welcome to your Christmas gift list
# > Which action [list|add|delete|quit]?
# > list
# 2 - showing the list use index + 1
# > 1 - sockets
# > 2 - ruby book
# > 3 - macbook pro
# > Which action [list|add|delete|quit]?
# > add
# 3 - ask the user what's the name of the item
# > What gift would you like to add?
# > lewagon socks
# 3.1 - add it to my list I created before
# 3.2 - print the name of the item interpolated in a string
# > "lewagon socks" was added to your Christmas gift list
# > Which action [list|add|delete|quit]?
# 4 - ask the user for an index and delete it from my list
# 4.1 Show who was deleted from my list
# > Which item would you like to delete (give the number)?
# > 1
# > "sockets" was deleted from your Christmas gift list
# > Which action [list|add|delete|quit]?
# > quit
# > Goodbye
puts "\n"
puts "*" * 31
puts "*#{' ' * 29}*"
puts "*  Welcome to Christmas List  *"
puts "*#{' ' * 29}*"
puts "*" * 31
# 1 - define a varible and class to my list
xmas_list = ["sockets", "ruby book", "macbook pro"]
action = nil
while action != "quit"
 
  puts "> Which action [list|add|delete|quit]?"
  # use downcase to be sure the string I'm saving is the correct one
  action = gets.chomp.downcase
  case action
  when "list"
    puts "\n"
    # puts "> TODO: list items"
    # 2 - showing the list use index + 1
    # > 1 - sockets
    # > 2 - ruby book
    # > 3 - macbook pro
    # interpolate over the list (each do/ each_with_index)
    xmas_list.each_with_index do |item, index|
      # interpolete my elements inside the || in a string
      puts "#{index + 1} - #{item.capitalize}"
    end
    puts "\n"
  when "add"
    puts "\n"
    # puts "> TODO: ask user an item and add it to gift list"
    # 3 - ask the user what's the name of the item
    puts "> What gift would you like to add?"
    gift = gets.chomp.downcase
    # > lewagon socks
    # 3.1 - add it to my list I created before
    xmas_list << gift 
    puts "\n"
    # 3.2 - print the name of the item interpolated in a string
    puts" > #{gift.capitalize} was added to your Christmas gift list"
    puts "\n"
  when "delete"
    puts "\n"
    # puts "> TODO: ask user the index of item to delete and delete it"
    # 4 - ask the user for an index and delete it from my list
    # 4.1 Show who was deleted from my list
    puts "> Which item would you like to delete (give the number)?"
    # > 1
    index = gets.chomp.to_i - 1
    gift = xmas_list[index] # xmas[2] -> xmas_list[ruby book]
    # > "sockets" was deleted from your Christmas gift list
    # create conditions to check if the user index is really on my list
    if gift
      puts "The #{gift} was deleted from your list"
    else
      puts "Sorry can't find it in your list"
    end
    puts "\n"
    # delete the actual choice
    xmas_list.delete_at(index)
  when "quit"
    puts "\n"
    puts "> Goodbye"
    puts "\n"
  else
    puts "\n"
    puts "Sorry wrong option, try again."
    puts "\n"
  end
end
