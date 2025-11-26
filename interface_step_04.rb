# call my new file 
require_relative "xmas_list"
# What are you looking for?
# > Jeans
# Here are results for "Jeans":
# 1 - Levis Blue Jeans
# 2 - Vintage Jeans
# 3 - Cargo Jeans Pants
# 4 - White Jeans
# etc.
# Pick one to add to your list (give the number)
# > 2
# "Vintage Jeans" added to your wishlist

puts "\n"
puts "*" * 31
puts "*#{' ' * 29}*"
puts "*  Welcome to Christmas List  *"
puts "*#{' ' * 29}*"
puts "*" * 31

xmas_list = [
  {name: "sockets", status: false}, 
  {name: "ruby book", status: true}, 
  {name: "mackbook pro", status: false}
]
action = nil
while action != "quit"
  # add the idea action
  puts "> Which action [list|add|mark|idea|delete|quit]?"
  action = gets.chomp.downcase
  case action
  when "list"

    puts "\n"
    # remove the logic and place it in the other file
    # create a method 
    # call this method here to print what the user wants
    print_list(xmas_list)
   
    puts "\n"
  when "add"
    puts "\n"
    puts "> What gift would you like to add?"
    gift = gets.chomp.downcase
    xmas_list << gift 
    puts "\n"
    puts" > #{gift.capitalize} was added to your Christmas gift list"
    puts "\n"
    print_list(xmas_list)
  when "mark"
    print_list(xmas_list)
    puts "> Which item have you bought (give the index)?"
    index = gets.chomp.to_i - 1
    gift = xmas_list[index]
    gift[:status] = !gift[:status]
    puts "\n"
    if gift[:status] == true
      puts "#{xmas_list[index][:name]} was marked as bought"
    else 
      puts "#{xmas_list[index][:name]} was unmarked"
    end
    print_list(xmas_list)
  when "idea"
    # ask my user the product they want options for
    puts "\n"
    puts "What are you looking for?"
    user_answer = gets.chomp
    # use that product to get the right url to read
    letsy_ideas = find_ideas(user_answer)
    # call the method to print the list from the scrapping
    puts "\n"
    print_list(letsy_ideas)
    puts "\n"
    puts "Pick one to add to your list (give the number)"
    puts "\n"
    choice = gets.chomp.to_i - 1
    # use the existing list 
    xmas_list << letsy_ideas[choice]
    # print the updated list
    puts "\n"
    print_list(xmas_list)
    puts "\n"
  when "delete"
    print_list(xmas_list)
    puts "\n"
    puts "> Which item would you like to delete (give the number)?"
    index = gets.chomp.to_i - 1
    #  {:name=>"sockets", :status=>false}
    gift = xmas_list[index][:name] 
    
    if gift
      puts "The #{gift} was deleted from your list"
    else
      puts "Sorry can't find it in your list"
    end
    puts "\n"
    xmas_list.delete_at(index)
    print_list(xmas_list)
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
