extends Node
class_name AnimationController

const WALK_DOWNWARD := "walk_downward"
const WALK_UPWARD := "walk_upward"
const WALK_LEFTWARD := "walk_leftward"
const WALK_RIGHTWARD := "walk_rightward"

@onready var animated_sprite: AnimatedSprite2D = $"../AnimatedSprite2D"
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"


func _ready() -> void:
	if animation_player != null:
		animation_player.active = false
	if animated_sprite != null:
		animated_sprite.stop()


func update_animation(movement: MovementController, _ability: AbilityController) -> void:
	if animated_sprite == null or animated_sprite.sprite_frames == null:
		return

	var horizontal := movement.locked_direction_horizontally
	var vertical := movement.locked_direction_vertically
	var moving := horizontal != 0.0 or vertical != 0.0
	var animation_name := _resolve_animation_name(horizontal, vertical, moving)

	if animation_name.is_empty():
		animated_sprite.stop()
		return

	if not animated_sprite.sprite_frames.has_animation(animation_name):
		return

	if animated_sprite.animation != animation_name:
		animated_sprite.play(animation_name)
	elif not animated_sprite.is_playing():
		animated_sprite.play(animation_name)


func _resolve_animation_name(horizontal: float, vertical: float, moving: bool) -> String:
	if not moving:
		return ""

	if absf(horizontal) >= absf(vertical):
		if horizontal < 0.0:
			return WALK_RIGHTWARD
		if horizontal > 0.0:
			return WALK_LEFTWARD
	elif vertical < 0.0:
		return WALK_UPWARD
	elif vertical > 0.0:
		return WALK_DOWNWARD

	return ""
