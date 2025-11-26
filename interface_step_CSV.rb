require "csv"
require_relative "xmas_list"

puts "\n"
puts "*" * 31
puts "*#{' ' * 29}*"
puts "*  Welcome to Christmas List  *"
puts "*#{' ' * 29}*"
puts "*" * 31

# xmas_list = [
#   {name: "sockets", status: false}, 
#   {name: "ruby book", status: true}, 
#   {name: "mackbook pro", status: false}
# ]
#  give the file path
filepath = File.join(__dir__,"gifts.csv")
#  save it in a variable
xmas_list = load_csv(filepath)
puts "xmas_list: #{xmas_list}"
action = nil
while action != "quit"
  # add the idea action
  puts "> Which action [list|add|mark|idea|delete|quit]?"
  action = gets.chomp.downcase
  case action
  when "list"

    puts "\n"
    print_list(xmas_list)
   
    puts "\n"
  when "add"
    puts "\n"
    puts "> What gift would you like to add?"
    gift = gets.chomp.downcase
    xmas_list << {name: gift, status: false} 
    puts "\n"
    puts" > #{gift.capitalize} was added to your Christmas gift list"
    puts "\n"
    print_list(xmas_list)
    save_csv(filepath,xmas_list)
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
    save_csv(filepath,xmas_list)
  when "idea"
    
    puts "\n"
    puts "What are you looking for?"
    user_answer = gets.chomp
    
    letsy_ideas = find_ideas(user_answer)
   
    puts "\n"
    print_list(letsy_ideas)
    puts "\n"
    puts "Pick one to add to your list (give the number)"
    puts "\n"
    choice = gets.chomp.to_i - 1
    
    xmas_list << letsy_ideas[choice]
    
    puts "\n"
    print_list(xmas_list)
    puts "\n"
    save_csv(filepath,xmas_list)
  when "delete"
    print_list(xmas_list)
    puts "\n"
    puts "> Which item would you like to delete (give the number)?"
    index = gets.chomp.to_i - 1
    
    gift = xmas_list[index][:name] 
    
    if gift
      puts "The #{gift} was deleted from your list"
    else
      puts "Sorry can't find it in your list"
    end
    puts "\n"
    xmas_list.delete_at(index)
    print_list(xmas_list)
    save_csv(filepath,xmas_list)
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
