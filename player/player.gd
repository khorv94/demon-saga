# Character that moves and jumps.
class_name Player extends CharacterBody2D

signal on_climb()
signal off_climb()
signal attacking()

## Horizontal speed in pixels per second.
@export var speed := 250.0
@export var climb_speed := 100.0

## Vertical acceleration in pixel per second squared.
@export var gravity := 4000.0
## Vertical speed applied when jumping.
@export var jump_impulse := 1200.0

@export var glide_max_speed := 1000.0
@export var glide_acceleration := 1000.0
@export var glide_gravity := 400.0
@export var glide_jump_impulse := 800.0



@onready var fsm := $StateMachine
@onready var label := $StateLabel
@onready var climb_label := $ClimbLabel




@onready var _animated_sprite = $AnimatedSprite2D
@onready var hurtbox = $Hurtbox
@onready var hurtbox_crouch = $HurtboxCrouch

@export var can_climb = 0
@export var can_climb_string = str(can_climb)

@onready var attack = $Attack
@onready var attack_timer = $Attack/Timer
@onready var attack_startup = $Attack/Startup
@onready var attack_active = $Attack/Active
@onready var attack_recovery = $Attack/Recovery
@onready var hitbox = $Attack/Hitbox
@onready var attack_label := $AttackLabel
@onready var is_attacking = 0
@onready var can_attack = 1

@onready var health_label = $HealthLabel

# Stats
@onready var health := 100
@onready var attack_power := 110
@onready var crical_chance := .02
@onready var armor_value := 1
@onready var experience := 0
@onready var combat_type := "player"
@onready var exp_drop := 0
@onready var exp_label = $ExpLabel
@onready var dead := 0

@onready var enemy = null

@onready var _combat = get_node("/root/CombatSystem")


func _ready ():
	on_climb.connect(_on_climb)
	off_climb.connect(_off_climb)
	attacking.connect(_combat.get_combat_actors)


func _process(_delta: float) -> void:
	label.text = fsm.state.name
	health_label.text = str(health)
	can_climb_string = str(can_climb)
	climb_label.text = "Climb:" + can_climb_string
	attack_label.text = str(is_attacking) + " " + str(ceil(attack_timer.time_left))
	exp_label.text = str(experience)
	
	
		
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("primary_att") and can_attack == 1:
		_start_attack()
	
	
	


func _on_climb() -> void:
	can_climb = 1
	
func _off_climb() -> void:
	can_climb = 0
	


func _start_attack() -> void:
	is_attacking = 1
	can_attack = 0
	attack_timer.start()
	attack.monitoring = true

func _on_timer_timeout() -> void:
	is_attacking = 0
	can_attack = 1
	attack_timer.stop()
	attack.monitoring = false
	
	


func _on_attack_body_entered(body: Node2D) -> void:
	enemy = body
	attacking.emit(self, enemy)
