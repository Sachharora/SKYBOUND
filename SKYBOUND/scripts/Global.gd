extends Node
var score: int=0
var levelstartscore=0
var current_level = 1
const click_sound = preload("res://assets/sounds/tap.wav")
func new_game() ->void:
	score = 0 
	current_level = 1
	levelstartscore = 0
func click_button_tap_sound() -> void:
	var sound_player = AudioStreamPlayer.new()
	sound_player.stream = click_sound
	sound_player.process_mode = Node.PROCESS_MODE_ALWAYS	
	add_child(sound_player)
	sound_player.play()
	sound_player.finished.connect(sound_player.queue_free)
