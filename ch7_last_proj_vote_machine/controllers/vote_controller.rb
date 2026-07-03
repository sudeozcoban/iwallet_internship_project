# OPERATES OPTION 1

class VoteController
  def initialize(voting_machine)
    @voting_machine = voting_machine
  end

  def place_vote
    if @voting_machine.categories.empty?
      puts 'no categories yet. Add one first with optian 3.'
      return
    end

    puts "Categories:"
    @voting_machine.categories.keys.each_with_index do |name, i|
      puts " #{i + 1}. #{name}"
    end
    print "Which Category? "
    index = gets.chomp.to_i - 1
    category_name = @voting_machine.categories.keys[index]

    unless category_name
      puts "Invalid category."
      return
    end

    print "Wgo are you voting for? "
    votee = gets.chomp
    @voting_machine.vote(category_name, votee, 1)
    puts "Vote recorded for #{votee} in #{category_name}."
  end
end
