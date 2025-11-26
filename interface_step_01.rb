# 1 - welcome to the user
puts "\n"
puts "*" * 31
puts "*#{' ' * 29}*"
puts "*  Welcome to Christmas List  *"
puts "*#{' ' * 29}*"
puts "*" * 31
# > Welcome to your Christmas gift list
# 2 - need to create a loop. For a loop (while/until) 
# I need to have an initial variable to compare
# (loop do) will stop when the condition has break inside of it.
action = nil
while action != "quit"
  # 3 - create conditions to enter each action on the menu
  #  if else or case when
  # you're going to use puts and gets.chomp to talk to the user
  puts "> Which action [list|add|delete|quit]?"
  action = gets.chomp
  case action
  when "list"
    # > Which action [list|add|delete|quit]?
    # > list
    # use an index to show the list items
    puts "> TODO: list items"
  when "add"
    # > Which action [list|add|delete|quit]?
    # > add
    puts "> TODO: ask user an item and add it to gift list"
  when "delete"
    # > Which action [list|add|delete|quit]?
    # > delete
    puts "> TODO: ask user the index of item to delete and delete it"
  when "quit"
    # 6 - Needs to end the loop
    # > Which action [list|add|delete|quit]?
    # > quit
    puts "> Goodbye"
  else
    puts "Sorry wrong option, try again."
  end
end
