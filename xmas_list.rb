# place all my logic inside methods
# that can be use in the interface
require "open-uri"
require "nokogiri"


def print_list(list)
   list.each_with_index do |item, index|
      status = item[:status] ? "[X]" : "[ ]" 
      puts "#{index + 1} - #{status} #{item[:name].capitalize}"
    end
end

def find_ideas(product)
   # use that product to get the right url to read
    # do the parsing
   url = "https://letsy.lewagon.com/products?search=#{product}"
  # read that url and the content
  html_file = URI.parse(url).read
  # create a nokogiri docment that has the html class for me to use
  html_doc = Nokogiri::HTML.parse(html_file)
  # define where to store the search results
  search_results = []
  html_doc.search(".title").each do |element|
    # puts "this is the complete html element #{element}"
    
    puts "this is the text of that element #{element.text.strip}"
    title = element.text.strip
    # add to format that I can use in my xmas (hash)
    search_results << {name: title, status: false}
  end
  search_results
end


# OPTIONAL STEP
# 
def load_csv(file)
  loaded_info = []
  CSV.foreach(file, col_sep: ',', quote_char: '"', headers: :first_row) do |row|
  # TODO: build new gift from information stored in each row
  # to change a string to boolean
  # compare it to something I can receive true or false
  # "false" == "true" -> false
  # "true" == "true" -> true
  loaded_info << {name: row['name'], status: row['status'] == "true"}
  end
  loaded_info
  # puts "this is my loaded list #{loaded_info}"
end

def save_csv(file, gift_list)
  CSV.open(file, 'wb', col_sep: ',', force_quotes: true, quote_char: '"') do |csv|
    # We had headers to the CSV
    # csv meas to be each line of the file
    csv << ['name', 'status']
    gift_list.each do |gift|
      #TODO: store each gift
      csv << [gift[:name], gift[:status]]
    end
  end
end