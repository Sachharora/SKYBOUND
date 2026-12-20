extends Control
func _on_play_pressed() -> void:
	Global.new_game()
	get_tree().change_scene_to_file("res://scenes/level 1.tscn")
