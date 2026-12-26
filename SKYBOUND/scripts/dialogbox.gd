extends CanvasLayer

signal finished

const seconds_per_character = 0.03

var typing := false 
var tween: Tween
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	$ColorRect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	$PanelContainer.set_anchors_preset(Control.PRESET_CENTER)
	$PanelContainer.offset_left = -325
	$PanelContainer.offset_top = -90
	$PanelContainer.offset_right = 325
	$PanelContainer.offset_bottom = 90

func start(text: String):
	var label = $PanelContainer/VBoxContainer/text
	label.text = text
	label.visible_ratio = 0.0
	$PanelContainer/VBoxContainer/hint.hide()
	get_tree().paused = true
	typing = true
	tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1.0 , text.length() * seconds_per_character)
	tween.finished.connect(_typing_done)
	
func _typing_done():
	typing = false
	$PanelContainer/VBoxContainer/hint.show()
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and not event.is_echo():
		get_viewport().set_input_as_handled()
		if typing == true:
			tween.kill()
			$PanelContainer/VBoxContainer/text.visible_ratio = 1.0
			_typing_done()
		else:
			get_tree().paused = false
			finished.emit()
			queue_free()
