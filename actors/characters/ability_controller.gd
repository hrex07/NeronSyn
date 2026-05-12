extends Node
class_name AbilityController

@onready var base_character: CharacterBody2D = $".."
@onready var movement_controller: MovementController = $"../movement_controller"


func update_ability(_input: InputController) -> void:
	for ability in get_children():
		if ability is BaseAbility:
			ability.process_ability(_input)
