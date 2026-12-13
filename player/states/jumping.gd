extends PlayerState


func enter(previous_state_path: String, data := {}) -> void:
	if previous_state_path == GLIDING:
		player.velocity.y = -player.glide_jump_impulse
	else:
		player.velocity.y = -player.jump_impulse


func physics_update(delta: float) -> void:
	player.hurtbox.disabled = false
	player.hurtbox_crouch.disabled = true
	player._animated_sprite.play("stand")
	var input_direction_x := Input.get_axis("move_left", "move_right")
	player.velocity.x = player.speed * input_direction_x

	player.velocity.y += player.gravity * delta
	player.move_and_slide()

	if Input.is_action_just_pressed("glide"):
		finished.emit(GLIDING)
	elif Input.is_action_just_pressed("move_up") and player.can_climb == 1:
		finished.emit(CLIMBING)
	elif player.velocity.y >= 0:
		finished.emit(FALLING)
