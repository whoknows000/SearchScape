extends Panel
@onready var background: AudioStreamPlayer = $background


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	background.seek(GameState.song_pos_horror)
	background.play(GameState.song_pos_horror)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	GameState.grand_reset()
	TransitionScene.transition()
	await TransitionScene.on_transition_finished
	get_tree().change_scene_to_file("res://scenes/main_screen.tscn")
