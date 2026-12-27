extends Control
func _ready() -> void:
	$VBoxContainer/Button.grab_focus()
func _on_play_pressed() -> void:
	Global.click_button_tap_sound()
	Global.new_game()
	get_tree().change_scene_to_file("res://scenes/level 1.tscn")
