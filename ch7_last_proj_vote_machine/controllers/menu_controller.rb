class MenuController
  def initialize(voting_machine)
    @voting_machine = voting_machine
    @vote_controller = VoteController.new(voting_machine)
    @leaderboard_controller = LeaderboardController.new(voting_machine)
    @category_controller = CategoryController.new(voting_machine)
    @import_controller = ImportController.new(voting_machine)
  end

  def run
    puts '** Welcome to the Employee of the Month Votathon **'
    loop do 
      print_menu
      print "choice> "
      choice = gets&.chomp
      break if choice.nil?

      case choice
      when "1" then @vote_controller.place_vote
      when "2" then @leaderboard_controller.show
      when "3" then @category_controller.add_category 
      when "4" then @import_controller.import_votes
      when "5"
        puts "Goodbye!"
        break
      else
        puts "Invalid choice."
      end
    end
  end

  private
  def print_menu
    puts "** Please enter your choice **"
    puts '1. Place a vote for a colleague'
    puts '2. See the current leaderboard'
    puts '3. Add category'
    puts '4. Import votes.'
    puts '5. Exit'
  end
end
