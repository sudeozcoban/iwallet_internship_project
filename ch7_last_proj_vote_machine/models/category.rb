class Category
  attr_reader :name, :tally

  def initialize(name)
    @name = name 
    @tally = Hash.new(0) 
  end

  def add_vote(vote)
    @tally[vote.votee] += vote.count
  end

  def leaderboard
    @tally.sort_by {|_votee, count| -count}
  end
end
