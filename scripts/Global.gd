extends Node

signal stone_collected

var score: int= 0
var levelstartscore = 0
var current_level = 1
const click_sound = preload("res://assets/sounds/tap.wav")
func new_game() ->void :
	score = 0 
	current_level = 1
	levelstartscore = 0
	intro_showed_for = 0
func click_button_tap_sound( ) -> void:
	var sound_player = AudioStreamPlayer.new()
	sound_player.stream = click_sound
	sound_player.process_mode = Node.PROCESS_MODE_ALWAYS	
	add_child(sound_player)
	sound_player.play()
	sound_player.finished.connect(sound_player.queue_free)
var intro_showed_for= 0

var stone_colours = [
	Color(0.6, 0.2,0.9), #power stone
	Color(0.2,0.5,1.0), #space stone
	Color(0.9,0.15,0.15), #reality
	Color(1.0,0.9,0.2), #mind
	Color(1.0,0.55,0.1),#soul
	Color(0.2,0.85,0.3)# time stone
	]
var level_start_lines = [
	"Your journey begins here. Deep within the very first land lies the first stone I need you to acquire. Retrieve it and I shall reward you.",
	"The next stone lies in the coldest of your world, the journey might be more difficult, but do not dare to dissapoint me or THE INEVITABLE HAPPENS",
	"The third stone lies in the confinement of a very dangerous being, don't let your guard down",
	"The mind stone currently lies in the body of a piece of machinery who doesn't understand mercy. Retrieve it.",
	"You have come too far to fail now. The soul stone lies on the corrupted planet of Vormir, A soul for a soul.",
	"This is the final task. Bring me the time stone and our work shall finally be completed."]
var level_end_lines = [
	"Excellent, the Power Stone is finally mine. You have proven yourself. Five remain.",
	"Two stones. The universe is starting to reveal its secrets, continue.",
	"Three stones lie within my reach, keep retrieving them and I shall reward you for your efforts.",
	"Four stones. No turning back now.",
	"Five stones. One final mission remains.",
	"At last. All six stones obey to me. The universe awaits."]
const DIALOGUE = preload("res://scenes/dialogbox.tscn")
func display_dialogu(text: String) -> void:
	var box = DIALOGUE.instantiate()
	get_tree().current_scene.add_child.call_deferred(box)
	await box.ready
	box.start(text)
	await box.finished
