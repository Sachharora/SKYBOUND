extends CanvasLayer

signal finished

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	$ColorRect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	$PanelContainer.set_anchors_preset(Control.PRESET_CENTER)
	$PanelContainer.offset_left = -325
	$PanelContainer.offset_top = -90
	$PanelContainer.offset_right = 325
	$PanelContainer.offset_bottom = 90

func start(text: String):
	$PanelContainer/VBoxContainer/text.text = text
	get_tree().paused = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and not event.is_echo():
		get_viewport().set_input_as_handled()
		get_tree().paused = false
		finished.emit()
		queue_free()
