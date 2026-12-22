class_name Enemy
extends CharacterBody2D

signal attacking()

@onready var _combat = get_node("/root/CombatSystem")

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
@onready var aggro_reset = $AggroReset


@onready var health := 100
@onready var attack_power := 5
@onready var crical_chance := .00
@onready var exp_drop := 20
@onready var combat_type := "enemy"
@onready var armor_value := 10
@onready var dead := 0

@onready var health_label := $HealthLabel

@onready var attack_timer := $AttackTimer
@onready var can_attack := 1

@onready var death_timer = $DeathTimer





var player = null

func _ready() -> void:
	attacking.connect(_combat.get_combat_actors)
	

func _process(_delta: float) -> void:
	state_label.text = str(State.find_key(_state))
	health_label.text = str(health)
	get_new_animation()
	if health <= 0:
		destroy()
	
	
		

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
	if _state == State.DEAD:
		velocity.x = 0
		
		


	if is_on_wall():
		velocity.x = -velocity.x

	move_and_slide()






func destroy() -> void:
	queue_free()


		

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
	aggro_reset.stop()

	
	


func _on_aggro_detector_body_exited(body: Node2D) -> void:
	_state = State.RESET
	aggro_reset.start()
	


func _on_aggro_reset_timeout() -> void:
	_state = State.ROAMING





func _on_hit_box_body_entered(body: Node2D) -> void:
	player = body
	if can_attack == 1:
		attacking.emit(self, player)

	
	


func _on_attack_timer_timeout() -> void:
	can_attack = 1


func _on_death_timer_timeout() -> void:
	queue_free()
