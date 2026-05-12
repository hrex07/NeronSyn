extends Node
class_name MovementController

@export var speed: float = 64.0
@export var use_gravity: bool = false

var locked_direction_horizontally: float = 0.0
var locked_direction_vertically: float = 0.0


func apply_movement(input: InputController, _delta: float) -> void:
	var player := get_parent() as CharacterBody2D
	if player == null:
		return

	var input_dir := Vector2(input.move_horizontally, input.move_vertically)
	locked_direction_horizontally = input_dir.x
	locked_direction_vertically = input_dir.y
	player.velocity = input_dir * speed
	player.move_and_slide()
