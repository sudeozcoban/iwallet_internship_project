require 'minitest/autorun'
require_relative '../models/vote'
require_relative '../models/category'
require_relative '../models/voting_macgine'
require_relative '../services/vote_importer'

class VoteImporterTest < Minitest::Test
  FIXTURE = File.join(__dir__, 'fixtures', 'votes.csv')

  def setup 
    @machine = VotingMachine.new
    @machine.import_votes(FIXTURE)
  end

  def test_imported_category_exists
    assert @machine.category?('VoteCategoryA'),
    'Expected VoteCategoryA to exist after import'
    assert @machine.category?('VoteCategoryB'),
    'Expected VoteCategoryB to exist after import'
  end

  def test_missing_category_does_not_exist
    refute @machine.category?('VoteCategoryZ')
  end

  def test_counts_are_aggregated
    tally = @machine_categories['VoteCategoryA'].tally
    assert_equal 23, tally['Chris Jones']
    assert_equal 29,tally ['Susie Bennet']
  end
end
