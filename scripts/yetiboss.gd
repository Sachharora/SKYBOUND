extends CharacterBody2D

const stone = preload("res://scenes/stone.tscn")
enum state{walk, telegraph,charge , stunned}

var current_state = state.walk
var health = 0
var state_timer= 0.0
var direction = -1
var startx = 0.0
var dead= false
var player = Node2D

@export var max_health = 10
@export var walk_speed = 65
@export var chargespeed = 400
@export var boss_color = Color(0.7,0.85,1.0)
@export var arena_half_width = 450

func _ready() -> void:
	health = max_health
	startx= global_position.x
	$animation.modulate = boss_color
	$health.max_value = max_health
	$health.value = health
	_set_state(state.walk,2.5)
func _set_state(new_state: state, time : float) -> void:
	current_state = new_state
	state_timer = time
	match current_state:
		state.walk:
			$animation.play("walk")
		state.telegraph:
			_face_player()
			$animation.play("roar")
		state.charge:
			$animation.play("attack")
		state.stunned:
			$animation.play("stunned")
func take_hit(amount:int) -> void:
	if dead == true:
		return
	if current_state == state.stunned:
		amount * 2
	health-= amount
	$health.value = health
	if health <= 0:
		die()
		return
	var flash := create_tween()
	flash.tween_property($animation,"modulate",Color.WHITE,0.06)
	flash.tween_property($animation,"modulate",boss_color,0.06)
func die() -> void:
	dead = true
	
	$health.hide()
	
	$hitbox/CollisionShape2D.set_deferred("disbaled",true)
	
	$animation.stop()
	$animation.modulate = boss_color
	
	var stone_dropped = stone.instantiate()
	stone_dropped.position = global_position +Vector2(0,-80)
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() *delta
		
	if dead == true:
		velocity.x =0
		move_and_slide()
		return
	state_timer -= delta
	
	match current_state:
		state.walk:
			_face_player()
			velocity.x = 0 if at_edge() else direction *walk_speed
		state.telegraph:
			velocity.x = 0
			if state_timer <= 0 :
				_set_state(state.charge,0.9)
		state.charge:
			velocity.x = direction * chargespeed * rage()
			if state_timer <= 0 or is_on_wall() or at_edge():
				_set_state(state.stunned, 1.5)
		state.stunned:
			velocity.x = 0 
			if state_timer<= 0:
				_set_state(state.walk , 2.5/ rage())
	move_and_slide()
	
	for body in $hitbox.get_overlapping_bodies():
		if body.has_method("bounce"):
			body.die()
			return
func rage() -> float:
	return 1.0 + 0.4 *(1.0 - float(health)/max_health)
func at_edge() -> bool:
	var off: float = global_position.x - startx
	return (absf(off)>=arena_half_width and signf(off)== float (direction))
func _get_player( ):
	if not is_instance_valid(player):
		player == get_tree().current_scene.get_node_or_null("player") as Node2D
	return player
func _face_player() -> void:
	var p = _get_player()
	if p:
		var player_x = p.get_global_transform().origin.x
		var boss_x = get_global_transform().origin.x
		direction = 1 if player_x > boss_x else -1
		
	$animation.flip_h = direction <0 
