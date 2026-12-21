extends Node2D

@onready var spawn_timer = $SpawnTimer
@onready var spawn_location = self.position
@onready var world = get_parent()

@export var enemy_scene: PackedScene = preload("res://enemies/enemy.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _spawn_enemies() -> void:
	var enemy_instance: Enemy = enemy_scene.instantiate()
	enemy_instance.global_position = spawn_location
	world.add_child(enemy_instance)


func _on_spawn_timer_timeout() -> void:
	_spawn_enemies()
	spawn_timer.start()
	
