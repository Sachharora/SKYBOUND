extends Area2D

@export var speed := 700.0
var direction := 1
var time_till_gone := 1.2

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	$Sprite2D.flip_h = direction < 0

func _physics_process(delta: float) -> void:
	position.x += direction * speed * delta
	time_till_gone -= delta
	if time_till_gone <= 0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("bounce"):
		return
	if body.has_method("take_hit"):
		body.take_hit(1)
	queue_free()
