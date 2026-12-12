extends Node2D
@export var interactable_area: Array[Area2D] = []
var Dialogue_button = preload("res://scenes/dialogue_me.tscn")
@onready var lanterns: Node2D = $LANTERNS
var in_door_range = false
var in_chest_range = false
@onready var player_top_down: CharacterBody2D = $player_top_down

func _ready() -> void:
	var spawnin_point = GameState.spawning_location[GameState.spawn_index]
	player_top_down.position = Vector2(spawnin_point[0],spawnin_point[1])

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("INTERACT"):
		var active_area := detect_detect()
		if active_area != null:
			extinguish_light()
			var interacting_with = active_area.name.split("_")
			GameState.dialogue_required = interacting_with[0]
			spawn_dialogue()
			GameState.can_move = false
	ground_floor()
	chest()

func detect_detect() -> Area2D:
	for i in interactable_area:
		if i != null and i.in_range:
			return i
	return null

func spawn_dialogue():
	var instance = Dialogue_button.instantiate()
	instance.position = Vector2(30, 115)
	add_child(instance)

func extinguish_light():
		lanterns.visible = false
		GameState.show_light = true
		


func _on_door_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_door_range =true


func _on_door_body_exited(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_door_range = false

func ground_floor():
	if Input.is_action_just_pressed("INTERACT") and in_door_range:
		GameState.spawn_index = 0
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/ground_floor.tscn")


func _on_chest_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_chest_range =true



func _on_chest_body_exited(body: Node2D) -> void:
	if body.name == "player_top_down":
		in_chest_range = false

func chest():
	if Input.is_action_just_pressed("INTERACT") and in_chest_range:
		get_tree().change_scene_to_file("res://scenes/chest_lock.tscn")
