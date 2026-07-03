class Vote
  attr_reader :votee, :count

  def initialize(votee, count = 1)
    @votee = votee
    @count = count
  end
end
