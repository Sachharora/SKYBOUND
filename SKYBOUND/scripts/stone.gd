extends Area2D

var color = Color.WHITE
var collected = false

func _ready() -> void:
	var i = clampi(Global.current_level-1, 0 , Global.stone_colours.size())
	color = Global.stone_colours[i]
	body_entered.connect(_on_body_entered)
	queue_redraw()
	var tween : = create_tween().set_loops()
	tween.tween_property(self,"position.y",position.y - 10,0.6).set_trans(Tween.TRANS_SINE)
	tween.tween_property(self,"position.y",position.y + 10,0.6).set_trans(Tween.TRANS_SINE)
func _draw() -> void:
	draw_circle(Vector2.ZERO,24, Color(color, 0.25))
	var pts:= PackedVector2Array([Vector2(0 , -18), Vector2(13,0), Vector2(0, 18), Vector2(0, -13)])
	draw_colored_polygon(pts,color)
	draw_polyline(PackedVector2Array([pts[0],pts[1],pts[2],pts[3],pts[0]]),Color.WHITE,2.0)
	
func _on_body_entered(Body : Node2D) -> void:
	if collected or not Body.has_method("bounce"):
		return
	collected = true
	Global.stone_collected.emit()
	hide()
	$AudioStreamPlayer.play()
	await $AudioStreamPlayer.finished
	queue_free()
