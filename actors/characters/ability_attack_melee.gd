extends BaseAbility
class_name AbilityAttackMelee

var ability_name: String = "Melee Attack"


func run_ability(_input: InputController, _player: BaseCharacter, _movement_controller: MovementController ) -> void:
	if _input.ability_attack_melee:
		print("Executing {ability_name} Ability!".format({"ability_name": ability_name}))
