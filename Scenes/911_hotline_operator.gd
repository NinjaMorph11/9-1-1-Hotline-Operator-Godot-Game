extends Control

@onready var rich_text_label: RichTextLabel = $VBoxContainer/RichTextLabel
@onready var timer: Timer = $Timer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var label: Label = $VBoxContainer/Label
@onready var button: Button = $VBoxContainer/Button

var dialogue : Array[Dictionary] = [
	{"character": "Operator", "text": "Hello, this is 9-1-1, how may I assist you?"},
	{"character": "Elena", "text": "(Heavy, ragged breathing) I.. I.. I need help please... (sobs)"},
	{"character": "Operator", "text": "Deep breaths miss, tell me are you okay? Are you injured?"},
	{"character": "Elena", "text": "(Hitching sob) I’m hurt... my chest feels like it’s gonna collapse."},
	{"character": "Operator", "text": "I’m sending help your way now. Sit down and breathe, dear. Did someone attack you?"},
	{"character": "Elena", "text": "(Intense sobbing) No... it’s not that..."},
	{"character": "Operator", "text": "Listen here, okay? Take a deep breath, everything is going to be okay. You hear me?"},
	{"character": "Elena", "text": "I... I... I lost him..."},
	{"character": "Operator", "text": "What do you see? Listen, the world hasn’t stopped. I need you to sit on the side and breathe with me."},
	{"character": "Elena", "text": "Okay... okay... (sits down)"},
	{"character": "Operator", "text": "Listen here, take a deep breath and let me count, okay? 1... 2... 3... and let go."},
	{"character": "Elena", "text": "(Exhales) ..."},
	{"character": "Operator", "text": "Again, take a deep breath. 1... 2... 3... and let go."},
	{"character": "Elena", "text": "(Exhales) ..."},
	{"character": "Operator", "text": "Okay... is everything okay now? Can I have your name?"},
	{"character": "Elena", "text": "It’s Elena."},
	{"character": "Operator", "text": "Okay Elena, everything is going to be okay. Mind sharing with me what is on your mind?"},
	{"character": "Elena", "text": "I lost someone. He used to take care of me... he loved me... I made a mistake, and... (cries)"},
	{"character": "Operator", "text": "I’m still here Elena, I’m still here to listen."},
	{"character": "Elena", "text": "I ruined everything... 😭"},
	{"character": "Operator", "text": "I understand, Elena. We do things we regret. There’s no grief if there’s no love. Give yourself the care your mind needs."},
]

func _ready():
	show_text()
	
var current_index: int = 0

func show_text():
	var current_item = dialogue[current_index]["text"]
	rich_text_label.text = current_item
	rich_text_label.visible_ratio = 0.0
	var tween = create_tween()
	var text_appearing_duration = 2.5
	tween.tween_property(rich_text_label,"visible_ratio",1.0, text_appearing_duration)
	
	#Audio part
	var max_sound_offset = audio_stream_player.stream.get_length() - text_appearing_duration
	var sound_start = randf() * max_sound_offset
	audio_stream_player.play(sound_start)
	tween.finished.connect(audio_stream_player.stop)

	
func next_text():
	current_index += 1 
	
	# 1. Check if we have gone PAST the last line of dialogue
	if current_index >= dialogue.size():
		get_tree().quit()
		return # Stop execution so we don't call show_text()
	
	# 2. Check if we are currently ON the very last line
	# (dialogue.size() - 1 is the index of the final line)
	if current_index == dialogue.size() - 1:
		button.text = "End Conversation"
	
	# 3. Show the next line as usual
	show_text()

func _on_button_pressed() -> void:
	next_text()
