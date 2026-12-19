extends Area2D

const BOUNCE_VELOCITY =    -1200

func _ready() -> void:
	pass # Replace with function body
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body:Node2D):
	if body is CharacterBody2D:
		body.velocity.y = BOUNCE_VELOCITY
		$AudioStreamPlayer.play()

# called every frame, delta is  th2e time passed since the previous frame
func _process(delta: float)    -> void:
	pass
