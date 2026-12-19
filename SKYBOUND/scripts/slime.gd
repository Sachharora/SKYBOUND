extends CharacterBody2D

@export var speed := 60.0
var direction_facing := -1
var dead := false

func _ready() -> void:
	$hitbox.body_entered.connect(_on_hit_area_body_entered)
	$AnimatedSprite2D.play("default")

func _physics_process(delta: float) -> void:
	if dead:
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = direction_facing * speed
	move_and_slide()
	if is_on_wall() or (is_on_floor() and not $RayCast2D.is_colliding()):
		turn()

func turn() -> void:
	direction_facing *= -1
	$AnimatedSprite2D.flip_h = direction_facing > 0
	$RayCast2D.position.x = absf($RayCast2D.position.x) * direction_facing
	$RayCast2D.force_raycast_update()

func _on_hit_area_body_entered(body: Node2D) -> void:
	if dead or not body.has_method("bounce"):
		return
	print("vy: ", body.velocity.y, "  player y: ", body.global_position.y, "  slime y: ", global_position.y)
	#attack = stomping(landing on top)... if the player will touch anything else it will hurt and kill the player
	if body.velocity.y > 0 and body.global_position.y < global_position.y - 40:
		stomped(body)
	else:
		body.die()

func stomped(player: Node2D) -> void:
	dead = true
	player.bounce(450)
	$CollisionShape2D.set_deferred("disabled", true)
	$hitbox/CollisionShape2D.set_deferred("disabled", true)
	$AudioStreamPlayer.play()
	var stomp_tween := create_tween()
	stomp_tween.tween_property($AnimatedSprite2D, "scale", Vector2(2.5, 0.2), 0.15)
	await stomp_tween.finished
	$AnimatedSprite2D.hide()
	await $AudioStreamPlayer.finished
	queue_free()
