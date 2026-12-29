extends CharacterBody2D
const stone = preload("res://scenes/stone.tscn")

enum state {walk, telegraph,charge , stunned}

var current_state:= state.walk
var health = 0
var state_timer = 0.0
var direction:= -1
var startx= 0.0
var dead = false
var player : Node2D
@export var max_health = 6
@export var walk_speed = 70
@export var chargespeed = 520
@export var boss_color = Color(1,0.65,0.65)#modulte the boss
@export var arena_half_width = 450
func _ready() -> void:
	health = max_health
	startx = global_position.x
	$AnimatedSprite2D.modulate = boss_color
	$health.max_value = max_health
	$health.value = health
	_set_state(state.walk)#will add this function later
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity = velocity + (get_gravity()*delta)
	if dead:
		velocity.x = 0.0 if _at_edge() else direction * walk_speed#will add this functin later
		move_and_slide()
		return
	state_timer -= delta
	match state:
		state.walk:
			_faceplayer()#will add this later too
			velocity.x = 0.0 if _at_edge( ) else direction * walk_speed
			if state_timer <=0:
				_set_state(state.telegraph,0.7)
		state.telegraph:
			velocity.x = 0
			if state_timer<= 0:
				_set_state(state.charge, 0.9)
		state.charge:
			velocity.x = direction*chargespeed #will add a rage function later
