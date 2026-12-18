extends CharacterBody2D

# Health/Lifes
var Lifes = 5
var dead = false
const GAME_OVER = preload("res://scenes/GAME_OVER.tscn")
# Movement
@export var SPEED := 300.0
@export_range(0, 1) var acceleration := 0.1
@export_range(0, 1) var deceleration := 0.1

# Jumping
@export var JUMP_VELOCITY := -600.0
@export_range(0, 1) var deaceleration_at_jump_release := 0.5

# Dash
@export_group("Dash")
@export var dash_speed := 1000.0
@export var dash_max_distance := 300.0
@export var dash_curve: Curve
@export var dash_cooldown := 1.0
@export var allow_air_dash := true
var is_dashing := false
var dash_start_position := 0.0
var dash_direction := 0
var dash_timer := 0.0
var dash_elapsed := 0.0
var air_dash_used := false

func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")

	# Dash bookkeeping
	if is_on_floor():
		air_dash_used = false
	
	if dash_timer > 0:
		dash_timer -= delta

	_dash_input(direction)

	if is_dashing:
		_dash(delta)
	else:
		_apply_gravity(delta)
		_handle_jump()
		_handle_horizontal_movement(direction)

	# Death mechanism
	if global_position.x > 9900:
		die()
	if global_position.x < -275:
		die()
	if global_position.y > 1500:
		die()
		
	move_and_slide()
	
func die() -> void:
	if dead:
		return
	dead = true
	Global.score = 0

	get_tree().current_scene.add_child.call_deferred(GAME_OVER.instantiate())


# Dash 

func _dash_input(direction: float) -> void:
	
	if not Input.is_action_just_pressed("dash"):
		return
	
	if is_dashing or dash_timer > 0:
		return
	
	if not is_on_floor():
		if not allow_air_dash or air_dash_used:
			return
		air_dash_used = true

	is_dashing = true
	$DashSound.play()
	dash_start_position = position.x
	dash_elapsed = 0.0
	dash_timer = dash_cooldown
	# Dash the way you're facing
	
	if direction != 0:
		dash_direction = sign(direction)
	else:
		dash_direction = -1 if $luffy.flip_h else 1
	$luffy.flip_h = dash_direction < 0


func _dash(delta: float) -> void:
	dash_elapsed += delta
	var current_distance: float = abs(position.x - dash_start_position)

	if current_distance >= dash_max_distance or is_on_wall() or dash_elapsed > 0.6:
		is_dashing = false
		velocity.x = dash_direction * SPEED   # don't keep sliding at dash speed
		return

	var curve_factor := 1.0
	if dash_curve:
		curve_factor = dash_curve.sample(current_distance / dash_max_distance)
	velocity.x = dash_direction * dash_speed * curve_factor
	velocity.y = 0   # no gravity while dashing


# Normal movement 

func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta


func _handle_jump() -> void:
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y *= deaceleration_at_jump_release


func _handle_horizontal_movement(direction: float) -> void:
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, SPEED * acceleration)
		$luffy.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * deceleration)


func bounce(strength: float) -> void:
	velocity.y = -strength
