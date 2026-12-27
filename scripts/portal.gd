extends AnimatedSprite2D
@export_file("*.tscn")var next_level:String
var used = false 
@export var needs_stone = true
var locked:= false

func _ready() -> void:
	$Area2D.body_entered.connect(_on_body_entered)
	if needs_stone:
		locked = true
		modulate.a = 0.35
		Global.stone_collected.connect(_unlock)
func _unlock() -> void:
	locked = false
	modulate.a= 1.0
func _on_body_entered(body: Node2D) -> void:
	if used== true or locked== true or not body.has_method("bounce"):
		return
	used = true
	var music = get_tree().current_scene.get_node_or_null("AudioStreamPlayer")
	if music:
		music.stop()
	if Global.current_level <= Global.level_end_lines.size():
		await Global.display_dialogu(Global.level_end_lines[Global.current_level-1])
	Global.current_level = Global.current_level +1
	Global.levelstartscore = Global.score
	get_tree().change_scene_to_file.call_deferred(next_level)
