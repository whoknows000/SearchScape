extends Panel
@onready var background: AudioStreamPlayer = $background

func _ready() -> void:
	background.seek(GameState.song_pos_horror)
	background.play(GameState.song_pos_horror)


func _process(delta: float) -> void:
	pass

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	GameState.grand_reset()
	TransitionScene.transition()
	await TransitionScene.on_transition_finished
	get_tree().change_scene_to_file("res://scenes/main_screen.tscn")
