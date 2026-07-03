require 'csv'

#CSV header must be like: category,votee,count 

class VoteImporter
  def initialize(filepath)
    @filepath = filepath
  end

  def import
    rows = []
    CSV.foreach(@filepath, headers: true) do |row|
      rows << {
        category: row['category'],
        votee: row ['votee'],
        count: row['count'].to_i
      }
    end
    rows
  end
end
