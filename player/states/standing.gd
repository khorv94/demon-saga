extends PlayerState



func enter(previous_state_path: String, data := {}) -> void:
	player.velocity.x = 0.0



func physics_update(_delta: float) -> void:
	player.hurtbox.disabled = false
	player.hurtbox_crouch.disabled = true
	player._animated_sprite.play("stand")
	player.velocity.y += player.gravity * _delta
	player.move_and_slide()

	if not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("jump"):
		finished.emit(JUMPING)
	elif Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		finished.emit(RUNNING)
	elif Input.is_action_pressed("crouch"):
		finished.emit(CROUCHING)
