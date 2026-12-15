extends PlayerState


func enter(previous_state_path: String, data := {}) -> void:
	player.velocity.x = 0.0
	player.velocity.y = 0.0
	player.can_attack = 0

func physics_update(_delta: float) -> void:
	var input_direction_y := Input.get_axis("move_up", "move_down")
	player.velocity.y = player.climb_speed * input_direction_y
	player.move_and_slide()

	if not player.can_climb == 1:
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("jump"):
		finished.emit(JUMPING)
		
		
func exit() -> void:
	player.can_attack = 1
