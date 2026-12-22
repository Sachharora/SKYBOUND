extends Area2D

var collected := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if collected == true or not body.has_method("bounce"):
		return
	collected = true
	Global.score += 1
	$AnimatedSprite2D.hide()
	$AudioStreamPlayer.play()
	await $AudioStreamPlayer.finished
	queue_free()
