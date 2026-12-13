# Character that moves and jumps.
class_name Player extends CharacterBody2D

signal on_climb()
signal off_climb()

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


func _ready ():
	on_climb.connect(_on_climb)
	off_climb.connect(_off_climb)


func _process(_delta: float) -> void:
	label.text = fsm.state.name
	can_climb_string = str(can_climb)
	climb_label.text = "Climb:" + can_climb_string
	
	


func _on_climb() -> void:
	can_climb = 1
	
func _off_climb() -> void:
	can_climb = 0
	
