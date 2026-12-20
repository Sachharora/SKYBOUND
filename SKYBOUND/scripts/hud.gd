extends CanvasLayer

func _ready() -> void:
	$LevelLable.text = "LEVEL %d" %Global.current_level
	await get_tree().create_timer(1.0).timeout
	$LevelLable.hide()
	
func _process(_delta: float) -> void:
	$ScoreLabel.text = ":%d" % Global.score
	
