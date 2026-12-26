extends CanvasLayer

func _ready() -> void:
	$LevelLable.hide()

	for i in Global.current_level - 1:
		if i < Global.stone_colours.size():
			var r = ColorRect.new()
			r.custom_minimum_size = Vector2(24, 24)
			r.color = Global.stone_colours[i]
			$stones.add_child(r)
	
	if Global.current_level <= Global.level_start_lines.size() and Global.intro_showed_for != Global.current_level:
		Global.intro_showed_for = Global.current_level
		await Global.display_dialogu(Global.level_start_lines[Global.current_level - 1])
	var music = get_tree().current_scene.get_node_or_null("AudioStreamPlayer")
	if music:
		music.play()
	$LevelLable.text = "LEVEL %d" % Global.current_level
	$LevelLable.show()

	await get_tree().create_timer(1.0).timeout
	$LevelLable.hide()


func _process(_delta: float) -> void:
	$ScoreLabel.text = ":%d" % Global.score
