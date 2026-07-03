# OPTION 3

class CategoryController
  def initialize(voting_machine)
    @voting_machine = voting_machine
  end

  def add_category
    print  "Enter the category name: "
    name = gets.chomp
    if name.empty?
      puts "Category name cannot be empty."
      return
    end
    @voting_machine.add_category(name)
    puts "Category #{name} added."
  end
end

