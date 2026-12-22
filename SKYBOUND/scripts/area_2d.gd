extends Area2D

@export var BOUNCE =    -1200

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float)    -> void:
	pass
func _ready() -> void:
	pass 
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body:Node2D):
	if body is CharacterBody2D:
		body.velocity.y = BOUNCE
		$AudioStreamPlayer.play()
