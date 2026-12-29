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
	_set_state(state.walk, 2.5)#will add this function later
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity = velocity + (get_gravity()*delta)
	if dead:
		velocity.x = 0.0 if _at_edge() else direction * walk_speed#will add this functin later
		move_and_slide()
		return
	state_timer -= delta
	match current_state:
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
			velocity.x = direction*chargespeed *rage()#will add a rage function later
			if state_timer<=0 or is_on_wall() or _at_edge():
				_set_state (state.stunned,1.3 )
		state.stunned:
			velocity.x = 0
			if state_timer<= 0:
				_set_state(state.walk, 2.5/rage())
	move_and_slide()
	for body in $hitbox.get_overlapping_bodies():
		if body.has_method("bounce"):
			body.die()
			return
func rage() -> float:
	return 1.0 + 0.4 * (1.0- float(health)/max_health)
	
func _at_edge() -> bool:
	var off :float = global_position.x - startx
	return absf(off) >= arena_half_width and signf(off) == float(direction)
	

func _get_player() -> Node2D:
	if player == null:
		player = get_tree().current_scene.get_node_or_null("player")
	return player
func _faceplayer() -> void:
	var p:= _get_player()
	if p:
		direction = 1 if p.global_position.x > global_position.x else - 1
	$AnimatedSprite2D.flip_h = direction <0
func _set_state (new_state:state , time: float) -> void:
	current_state = new_state
	state_timer= time
	match current_state:
		state.walk:
			$AnimatedSprite2D.play("run")
		state.telegraph:
			_faceplayer()
			$AnimatedSprite2D.play("idle")
			var t := create_tween()
			t.tween_property($AnimatedSprite2D, "modulate",Color(1,0.2,0.2),0.15)
			t.tween_property($AnimatedSprite2D,"modulate", boss_color, 0.15)
			t.set_loops(2)
		state.charge:
			$AnimatedSprite2D.play("barrelroll")
		state.stunned:
			$AnimatedSprite2D.play("idle")
func take_hit(amount:int) -> void:
	if dead:
		return
	if current_state== state.stunned:
		amount*=2
	health -= amount
	$health.value = health
	if health <= 0 :
		_die()
		return
	var flash:= create_tween()
	flash.tween_property($AnimatedSprite2D, "modulate", Color.WHITE,0.06)
	flash.tween_property($AnimatedSprite2D, "modulate", boss_color,0.06)
func _die() -> void:
	dead = true
	$health.hide()
	$hitbox/CollisionShape2D.set_deferred("disabled", true)
	$AnimatedSprite2D.modulate= boss_color
	$AnimatedSprite2D.play("death")
	var dropped_stone = stone.instantiate()
	dropped_stone.position= global_position +Vector2 (0, -80)
	get_tree().current_scene.add_child.call_deferred(dropped_stone)
	await get_tree().create_timer(1.5).timeout
	queue_free()
