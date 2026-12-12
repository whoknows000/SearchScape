extends Node2D
var in_stair_range = false
@onready var player_top_down: CharacterBody2D = $player_top_down

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var spawnin_point = GameState.spawning_location[GameState.spawn_index]
	player_top_down.position = Vector2(spawnin_point[0],spawnin_point[1])



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	stairs()


func _on_stairs_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_stair_range =true



func _on_stairs_body_exited(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_stair_range = false

func stairs():
	if Input.is_action_just_pressed("INTERACT") and in_stair_range:
		GameState.spawn_index = 1
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/ground_floor.tscn")
