extends AnimatedSprite2D
@export_file("*.tscn")var next_level:String
var used = false 

func _ready() -> void:
	$Area2D.body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if used== true or not body.has_method("bounce"):
		return
	used = true
	Global.current_level = Global.current_level +1
	Global.levelstartscore = Global.score
	get_tree().change_scene_to_file.call_deferred(next_level)
