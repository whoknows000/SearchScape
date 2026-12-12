extends Node2D
@onready var label: Label = $Button/Label
var index = 0
@onready var button: Button = $Button
@onready var sprite_2d: Sprite2D = $Button/Sprite2D
var dialogue = ["Welcome back \n I was  starting to think you were... \n LOST","Why? \n Kept you waiting huh?","Well i'm glad you had fun \n but lets turn this up a crank.. \n I am offering you a chance at revenge","(+1 gun)"]
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button.visible = false
	await get_tree().create_timer(3).timeout
	button.visible = true
	label.text = dialogue[index]



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	if index == 3:
		GameState.song_pos_horror = audio_stream_player.get_playback_position()
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/final_shootout.tscn")
	else:
		index += 1
		label.text = dialogue[index]
	
