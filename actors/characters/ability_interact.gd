extends BaseAbility
class_name AbilityInteract

var ability_name: String = "Interact"


func run_ability(_input: InputController, _player: BaseCharacter, _movement_controller: MovementController) -> void:
	if _input.ability_interact:
		print("Executing {ability_name} Ability!".format({"ability_name": ability_name}))
