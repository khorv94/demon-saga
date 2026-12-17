class_name Enemy
extends CharacterBody2D

enum State {
	SPAWNING,
	ROAMING,
	AGGRO,
	RESET,
	DEAD,
}

const WALK_SPEED = 22.0

var _state := State.SPAWNING

@onready var platform_detector := $PlatformDetector as RayCast2D
@onready var floor_detector_left := $FloorDetectorLeft as RayCast2D
@onready var floor_detector_right := $FloorDetectorRight as RayCast2D
@onready var sprite := $Sprite2D as Sprite2D
@onready var animated_sprite = $AnimatedSprite2D
@onready var state_label = $StateLabel
@onready var spawn_timer = $SpawnTimer
@onready var target_pos := Vector2.ZERO
@onready var enemy_pos := get_global_position()
@onready var aggro_reset = $AggroReset
@export var gravity := 4000.0
var player = null


func _process(_delta: float) -> void:
	state_label.text = str(State.find_key(_state))
	get_new_animation()


func _physics_process(delta: float) -> void:
	if _state == State.SPAWNING:
		velocity.x = 0
	if _state == State.ROAMING and velocity.is_zero_approx():
		velocity.x = WALK_SPEED
	if _state == State.AGGRO:
		velocity = position.direction_to(player.position) * WALK_SPEED
		velocity.y = 0
	if _state == State.RESET:
		velocity.x = 0


	if is_on_wall():
		velocity.x = -velocity.x

	move_and_slide()






func destroy() -> void:
	_state = State.DEAD
	velocity = Vector2.ZERO


func get_new_animation() -> void:
	if _state == State.ROAMING:
		animated_sprite.play("roam")
	elif _state == State.SPAWNING:
		animated_sprite.play("spawn")
	elif _state == State.DEAD:
		animated_sprite.play("dead")
	else:
		animated_sprite.play("roam")

func _on_spawn_timer_timeout() -> void:
	_state = State.ROAMING


func _on_aggro_detector_body_entered(body: Node2D) -> void:
	_state = State.AGGRO
	player = body

	
	


func _on_aggro_detector_body_exited(body: Node2D) -> void:
	_state = State.RESET
	aggro_reset.start()
	


func _on_aggro_reset_timeout() -> void:
	_state = State.ROAMING
