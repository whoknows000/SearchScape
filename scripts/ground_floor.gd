extends Node2D
var in_door_range = false
var in_STAIRS_range = false
var in_exit_range = false
var crank_box = preload("res://scenes/crank_box.tscn")

@onready var player_top_down: CharacterBody2D = $player_top_down

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var spawnin_point = GameState.spawning_location[GameState.spawn_index]
	player_top_down.position = Vector2(spawnin_point[0],spawnin_point[1])



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	basement()
	stairs()
	exiting()
	move_to()



func _on_door_to_basement_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_door_range =true


func _on_door_to_basement_body_exited(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_door_range = false
		
func basement():
	if Input.is_action_just_pressed("INTERACT") and in_door_range:
		GameState.spawn_index = 3
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/basement.tscn")


func _on_stairs_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_STAIRS_range =true



func _on_stairs_body_exited(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_STAIRS_range = false

func stairs():
	if Input.is_action_just_pressed("INTERACT") and in_STAIRS_range:
		GameState.spawn_index= 2
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/first_floor.tscn")


func _on_exit_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_exit_range =true




func _on_exit_body_exited(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_exit_range =false
		

func exiting():
	if in_exit_range and GameState.score == 11 and not GameState.crank_box_spawned and Input.is_action_just_pressed("INTERACT"):
		GameState.crank_box_spawned = true
		spawn_crank()
		pass

func spawn_crank():
	var instance = crank_box.instantiate()
	instance.position = Vector2(202,50)
	GameState.can_move = false
	add_child(instance)


func move_to():
	if GameState.exit_ready:
		get_tree().change_scene_to_file("res://scenes/almost_shootout.tscn")
