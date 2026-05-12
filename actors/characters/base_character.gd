extends CharacterBody2D
class_name BaseCharacter

@onready var input: InputController = $input_controller
@onready var movement: MovementController = $movement_controller
@onready var ability: AbilityController = $ability_controller
@onready var animation: AnimationController = $animation_controller

func _physics_process(delta: float) -> void:
	# 1. Read Input
	input.update_input()
	
	# 2. Movement integrates velocity and physics
	movement.apply_movement(input, delta)
	
	# 3. Abilities define which ability to triggers depending on the movement and input
	ability.update_ability(input)
	
	# 4. Animation reacts to the final movement and ability state
	animation.update_animation(movement, ability)
