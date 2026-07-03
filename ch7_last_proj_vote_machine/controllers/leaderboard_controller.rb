class LeaderboardController
  def initialize(voting_machine)
    @voting_machine = voting_machine
  end

  def show
    if @voting_machine.categories.empty?
      puts "No votes yet."
      return
    end

    @voting_machine.categories.each_value do |category|
      puts VoteTable.new(category).render
      puts
    end
  end
end
