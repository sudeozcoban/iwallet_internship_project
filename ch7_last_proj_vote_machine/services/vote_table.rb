require 'terminal-table'

class VoteTable

  def initialize(category)
    @category = category
  end

  def render 
    Terminal::Table.new(
      title: @category.name,
      headings: %w[Votee Count],
      rows: @category.leaderboard
    )
  end

  def to_s
    render.to_s
  end
end
