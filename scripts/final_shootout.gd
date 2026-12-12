extends Node2D
@onready var custom_crosshair: Sprite2D = $CanvasLayer/CUSTOM_CROSSHAIR
@onready var overlay: Sprite2D = $OVERLAY
var aim_whom = false
@onready var label: Label = $Label
@onready var gunshot: AudioStreamPlayer = $gunshot
@onready var background: AudioStreamPlayer = $background

func _ready() -> void:
	background.seek(GameState.song_pos_horror)
	background.play(GameState.song_pos_horror)


func _process(delta: float) -> void:
	translate_mouse()
	label_text()


func translate_mouse():
	var diff = custom_crosshair.position - Vector2(530, 160)
	overlay.position += diff * 0.01
	overlay.position.x = clamp(overlay.position.x, 480.0, 730.0)
	overlay.position.y = clamp(overlay.position.y, 270.0, 370.0)


func _on_whom_shoot_pressed() -> void:
	gunshot.play()
	GameState.song_pos_horror = background.get_playback_position()
	TransitionScene.transition()
	await TransitionScene.on_transition_finished
	get_tree().change_scene_to_file("res://scenes/bad_ending.tscn")


func _on_whom_spare_pressed() -> void:
	gunshot.play()
	GameState.song_pos_horror = background.get_playback_position()
	TransitionScene.transition()
	await TransitionScene.on_transition_finished
	get_tree().change_scene_to_file("res://scenes/good_ending.tscn")


func label_text():
	if custom_crosshair.position.x > 440 and custom_crosshair.position.x < 620 and custom_crosshair.position.y > 20 and custom_crosshair.position.y <270:
		label.text = "Shoot"
	else:
		label.text = "Spare"
