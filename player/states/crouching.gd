extends PlayerState


## Called by the state machine when receiving unhandled input events.
func handle_input(_event: InputEvent) -> void:
	pass


## Called by the state machine on the engine's main loop tick.
func update(_delta: float) -> void:
	pass


## Called by the state machine on the engine's physics update tick.
func physics_update(_delta: float) -> void:
	player.hurtbox.disabled = true
	player.hurtbox_crouch.disabled = false
	player._animated_sprite.play("crouch")
	player.move_and_slide()
	
	if Input.is_action_just_pressed("jump"):
		finished.emit(JUMPING)
	elif Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
		finished.emit(RUNNING)
	elif Input.is_action_pressed("crouch"):
		finished.emit(CROUCHING)
	else:
		finished.emit(STANDING)


## Called by the state machine upon changing the active state. The `data` parameter
## is a dictionary with arbitrary data the state can use to initialize itself.
func enter(previous_state_path: String, data := {}) -> void:
	player.velocity.x = 0.0
	
	
	


## Called by the state machine before changing the active state. Use this function
## to clean up the state.
func exit() -> void:
	pass
