require './model'
require './controller'
require './service'

voting_machine = VotingMachine.new
MenuController.new(voting_machine).run