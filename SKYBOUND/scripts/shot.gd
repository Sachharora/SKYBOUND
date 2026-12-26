extends Area2D

var speed:= 700
var direction := 1
var life= 1.2
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	$Sprite2D.flip_h = direction < 0 
func _physics_process(delta: float) -> void:
	position.x += direction *speed*delta
	life -= delta
	if life <= 0 :
		queue_free()
func _on_body_entered(Body : Node2D) -> void:
	if Body.has_method("bounce"):
		return
	if Body.has_method("take_hit"):
		Body.take_hit(1)
	queue_free()
