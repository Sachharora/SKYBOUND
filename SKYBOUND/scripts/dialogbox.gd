extends CanvasLayer

signal finished

func start(text : String):
	$PanelContainer/VBoxContainer/text.text = text
	get_tree().paused = true
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		get_viewport().set_input_as_handled()
		get_tree().paused = false
		finished.emit()
		queue_free()
