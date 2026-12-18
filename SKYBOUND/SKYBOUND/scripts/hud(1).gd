extends CanvasLayer

func _process(_delta: float) -> void:
	$ScoreLabel.text = ":%d" % Global.score
