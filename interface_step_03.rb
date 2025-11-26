# > Welcome to your Christmas gift list
# > Which action [list|add|delete|mark|quit]?
# > list
# > 1 - [ ] sockets
# > 2 - [X] ruby book
# > 3 - [ ] macbook pro
# > Which action [list|add|delete|mark|quit]?
# > mark
# > Which item have you bought (give the index)?
# > 3
# > Which action [list|add|delete|mark|quit]?
# > list
# > 1 - [ ] sockets
# > 2 - [X] ruby book
# > 3 - [X] macbook pro
# How do you modify your gift_list to store the status of each item?
# How does it affect your code?



puts "\n"
puts "*" * 31
puts "*#{' ' * 29}*"
puts "*  Welcome to Christmas List  *"
puts "*#{' ' * 29}*"
puts "*" * 31

# change the class of my list to an array of hashes
# xmas_list = ["sockets", "ruby book", "macbook pro"]
xmas_list = [
  {name: "sockets", status: false}, # status: [ ]
  {name: "ruby book", status: true}, # status: [X]
  {name: "mackbook pro", status: false}
]
action = nil
while action != "quit"
  # add the mark action
  puts "> Which action [list|add|mark|delete|quit]?"
  action = gets.chomp.downcase
  case action
  when "list"
    # how do I print my list needs to change
    # > 1 - [ ] sockets
    # > 2 - [X] ruby book
    puts "\n"
    xmas_list.each_with_index do |item, index|
      #  item -> {name: "ruby book", status: true}
      #  if item[:status] = false  [ ]
      #  if item[:status] = true [X]
      #  if item[:status] is ? true : (or) false
      status = item[:status] ? "[X]" : "[ ]" 
      puts "#{index + 1} - #{status} #{item[:name].capitalize}"
    end
    puts "\n"
  when "add"
    puts "\n"
    puts "> What gift would you like to add?"
    gift = gets.chomp.downcase
    xmas_list << gift 
    puts "\n"
    puts" > #{gift.capitalize} was added to your Christmas gift list"
    puts "\n"
  when "mark"
    # ask the user the number they want
    puts "> Which item have you bought (give the index)?"
    index = gets.chomp.to_i - 1
    # get the user answer and mark that item
    # go to the list get the gift in the index position and change the status to true
    # xmas_list[index][:status] = "true"
    # puts "#{xmas_list[index][:name]} was marked"
    # second option is to create conditions to mark or unmark
    gift = xmas_list[index]
    # if I have true I change it to false
    # if I have false I change it to true
    gift[:status] = !gift[:status]
    puts "\n"
    if gift[:status] == true
      puts "#{xmas_list[index][:name]} was marked as bought"
    else 
      puts "#{xmas_list[index][:name]} was unmarked"
    end
  when "delete"
    puts "\n"
    puts "> Which item would you like to delete (give the number)?"
    index = gets.chomp.to_i - 1
    gift = xmas_list[index] 
    
    if gift
      puts "The #{gift} was deleted from your list"
    else
      puts "Sorry can't find it in your list"
    end
    puts "\n"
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
