# Character that moves and jumps.
class_name Player extends CharacterBody2D

## Horizontal speed in pixels per second.
@export var speed := 250.0
## Vertical acceleration in pixel per second squared.
@export var gravity := 4000.0
## Vertical speed applied when jumping.
@export var jump_impulse := 1200.0

@export var glide_max_speed := 1000.0
@export var glide_acceleration := 1000.0
@export var glide_gravity := 400.0
@export var glide_jump_impulse := 800.0


@onready var fsm := $StateMachine
@onready var label := $Label




@onready var _animated_sprite = $AnimatedSprite2D
@onready var hurtbox = $Hurtbox
@onready var hurtbox_crouch = $HurtboxCrouch






func _process(_delta: float) -> void:
	label.text = fsm.state.name

	
	
