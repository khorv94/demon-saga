class_name CombatController
extends Node



@onready var combat_log = []
@onready var dmg = null
@onready var exp_drop = null
@onready var player_exp = null
@onready var kill_confirmed = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


# Represents a participant in the current battle. i.e Player or Enemy
func get_combat_actors(source, target) -> void:
	var combat_source = source
	var combat_target = target

	
	
	

	_combat_resolver(combat_source, combat_target)
	
# Works directly with `CombatActor` objects. It needs access to their stats to calculate damage, critical hits, etc.
func _combat_resolver(combat_source, combat_target) -> void:
	
	var exp_drop = combat_target.exp_drop
	
	
	_calculate_damage(combat_source, combat_target)
	
	_deal_damage(combat_target, dmg)
	
	if combat_target.dead and combat_target.combat_type == "enemy":
		_reward_exp(combat_source, exp_drop)
	elif combat_target.dead:
		_die(combat_target)
	
	_combat_event(combat_source, combat_target, dmg, combat_target.health, kill_confirmed, exp_drop )
	
	
func _calculate_damage(combat_source, combat_target):
	dmg = combat_source.attack_power - combat_target.armor_value
	return dmg
	
func _deal_damage(combat_target, dmg):
	var new_health = combat_target.health - dmg
	combat_target.health = new_health
	if combat_target.health <= 0:
		combat_target.dead = 1
		kill_confirmed = 1
		return combat_target.dead
	else:
		kill_confirmed = 0
		return combat_target.health
		
	
func _reward_exp(combat_source, exp_drop):
	var exp_amt = exp_drop
	var old_exp = combat_source.experience
	combat_source.experience = old_exp + exp_amt
	return combat_source.experience
	

	
	
func _die(combat_target):
	return 
	
	
	
# The event contains snapshots of the relevant values, instead of passing actors outside combat
func _combat_event(combat_source, combat_target, dmg, health, kill_confirmed, exp_drop ):
	var combat_event = []
	combat_event.append("Source: " + combat_source.name)
	combat_event.append("Target: " +  combat_target.name)
	combat_event.append("Damage: " +  str(dmg))
	combat_event.append("HP Remaining: " +  str(health))
	combat_event.append("Kill Confirmed: " +  str(kill_confirmed))
	combat_event.append("Exp Rewarded: " +  str(exp_drop))
	
	_combat_log(combat_event)
	

# Displays all combat events
func _combat_log(combat_event) -> void:
	combat_log.append_array(combat_event)
	print(combat_log)
