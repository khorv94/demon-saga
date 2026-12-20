class_name CombatController
extends Node

signal combat_started

@onready var combat_log = []


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(combat_log)


# Represents a participant in the current battle. i.e Player or Enemy
func get_combat_actors(attacker, defender) -> void:
	var combat_attacker = attacker
	#combat_attacker.name = attacker.name
	combat_attacker.attack_power = attacker.attack_power
	#combat_attacker.critical_chance = attacker.critical_chance
	#add_child(combat_attacker)
	
	var combat_defender = defender
	#combat_defender.name = defender.name
	combat_defender.health = defender.health
	#add_child(combat_defender)
	
	_combat_resolver(combat_attacker, combat_defender)
	
# Works directly with `CombatActor` objects. It needs access to their stats to calculate damage, critical hits, etc.
func _combat_resolver(combat_attacker, combat_defender) -> void:
	var old_health = combat_defender.health
	var new_health = combat_defender.health - combat_attacker.attack_power 
	combat_defender.health = new_health
	combat_attacker.can_attack = 0
	combat_attacker.attack_timer.start()
	_combat_event(combat_attacker, combat_defender, old_health, new_health)
	
# The event contains snapshots of the relevant values, instead of passing actors outside combat
func _combat_event(combat_attacker, combat_defender, old_health, new_health) -> void:
	var combat_event = []
	combat_event.append(combat_attacker.name)
	combat_event.append(combat_defender.name)
	combat_event.append(old_health)
	combat_event.append(new_health)
	_combat_log(combat_event)
	

# Displays all combat events
func _combat_log(combat_event) -> void:
	combat_log.append_array(combat_event)
