extends CanvasLayer

func _ready() -> void:
	# stop the level music currently going on
	var music = get_tree().current_scene.get_node_or_null("AudioStreamPlayer")
	if music:
		music.stop()
	$AudioStreamPlayer.play()
	get_tree().paused = true
	$VBoxContainer/Button.pressed.connect(_on_play_again_pressed)

func _on_play_again_pressed() -> void:
	Global.click_button_tap_sound()
	get_tree().paused = false
	get_tree().reload_current_scene() 
