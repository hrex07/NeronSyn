extends Node
class_name BaseAbility

# This is the wrapper function that the ability_controller will call
func process_ability(_input: InputController) -> void:
	# You can add common overarching logic here (e.g., checking cooldowns, stamina, or stuns)
	var player = get_parent().base_character
	var movement_controller: MovementController = get_parent().movement_controller
	
	# Execute the specific ability logic
	run_ability(_input, player, movement_controller)

# This acts as an "abstract" or "virtual" function
func run_ability(_input: InputController, _player: BaseCharacter, _movement_controller: MovementController) -> void:
	# Forces the child script to override this method, otherwise it crashes with this message
	assert(false, "run_ability() must be implemented by the child class!")
