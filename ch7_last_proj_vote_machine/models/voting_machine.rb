class VotingMachine
  attr_reader :categories 

  def initialize
    @categories =  {}
  end

  def add_category(name)
    @categories[name] ||= Category.new(name)
  end

  def category?(name)
    @categories.key?(name)
  end

  def vote(category_name, votee, count = 1)
    add_category(category_name) unless category?(category_name)
    @categories[category_name].add_vote(Vote.new(votee, count))
  end

  def import_votes(filepath)
    VoteImporter.new(filepath).import.each do |row|
      vote(row[:category], row[:votee], row[:count])
    end
  end
end
