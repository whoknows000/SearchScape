extends Control
@onready var panels_node: Control = $panels_node
@onready var name_deciding_label: Label = $panels_node/NAME_panel/name_deciding_label
@onready var button: AudioStreamPlayer = $button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("ui_cancel"):
		panels_node.position = Vector2(0,0)


func _on_play_button_pressed():
	if GameState.name_decided == false:
		button.play()
		panels_node.position = Vector2(0, 720)
	elif GameState.name_decided == true:
		button.play()
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/the_bar.tscn")




func _on_help_buttton_pressed():
	button.play()
	panels_node.position = Vector2(1280,0)



func _on_credit_und_setting_button_pressed():
	button.play()
	panels_node.position = Vector2(0,-720)

	


func _on_line_edit_text_submitted(new_text: String):
	if GameState.name_decided == false:
		GameState.player_name = new_text
		GameState.name_decided = true
		name_deciding_label.text = "Your name is " + new_text
	elif GameState.name_decided == true:
		name_deciding_label.text = "Nah, you said you were " + GameState.player_name
		


func _on_music_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("MUSIC"),linear_to_db(value))


func _on_sfx_slider_value_changed(value: float) -> void:
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"),linear_to_db(value))
