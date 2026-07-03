class ImportController
  def initialize(voting_machine)
    @voting_machine = voting_machine
  end

  def import_votes
    puts "Import votes from an external CSV"
    print "Enter the filepath of the CSV file? "
    filepath = gets.chomp

    unless File.exist?(filepath)
      puts "File not found: #{filepath}"
      return
    end

    @voting_machine.import_votes(filepath)
    puts "Votes imported successfully. "
  end
end
