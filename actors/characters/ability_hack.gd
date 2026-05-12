extends BaseAbility
class_name AbilityHack

var ability_name: String = "Hack"


func run_ability(_input: InputController, _player: BaseCharacter, _movement_controller: MovementController) -> void:
	if _input.ability_hack:
		print("Executing {ability_name} Ability!".format({"ability_name": ability_name}))
