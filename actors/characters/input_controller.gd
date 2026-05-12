extends Node
class_name InputController

"""
| Action Name               | Assigned Input     |
| :------------------------ | :----------------- |
| `move_up`                 | W (Physical)       |
| `move_down`               | S (Physical)       |
| `move_left`               | A (Physical)       |
| `move_right`              | D (Physical)       |
| `move_jump`               | Space (Physical)   |
| `move_crouch`             | Alt (Physical)     |
| `ability_attack_melee`    | Right Mouse Button |
| `ability_attack_distance` | Left Mouse Button  |
| `ability_interact`        | E (Physical)       |
| `ability_hack`            | Q (Physical)       |
"""

# Movement
var move_horizontally: float = 0.0
var move_vertically: float = 0.0
var up_pressed: bool = false
var down_pressed: bool = false
var right_pressed: bool = false
var left_pressed: bool = false
var jump_pressed: bool = false
var crouch_pressed: bool = false

# Ability
var ability_attack_melee: bool = false
var ability_attack_distance: bool = false
var ability_interact: bool = false
var ability_hack: bool = false


func update_input() -> void:
	var direction := Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		direction.x += 1.0
	if Input.is_action_pressed("move_left"):
		direction.x -= 1.0
	if Input.is_action_pressed("move_down"):
		direction.y += 1.0
	if Input.is_action_pressed("move_up"):
		direction.y -= 1.0

	if direction.length_squared() > 1.0:
		direction = direction.normalized()

	move_horizontally = direction.x
	move_vertically = direction.y
	up_pressed = Input.is_action_pressed("move_up")
	down_pressed = Input.is_action_pressed("move_down")
	left_pressed = Input.is_action_pressed("move_left")
	right_pressed = Input.is_action_pressed("move_right")
	jump_pressed = Input.is_action_just_pressed("move_jump")
	crouch_pressed = Input.is_action_pressed("move_crouch")

	ability_attack_melee = Input.is_action_just_pressed("ability_attack_melee")
	ability_attack_distance = Input.is_action_just_pressed("ability_attack_distance")
	ability_interact = Input.is_action_just_pressed("ability_interact")
	ability_hack = Input.is_action_just_pressed("ability_hack")
