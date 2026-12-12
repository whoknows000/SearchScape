extends Node2D
var arcade_range = false
@export var interactable_area: Array[Area2D] = []
var Dialogue_button = preload("res://scenes/dialogue_me.tscn")


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/main_screen.tscn")
	elif Input.is_action_just_pressed("INTERACT") and arcade_range and GameState.talked_with_whom:
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/basement.tscn")
	elif Input.is_action_just_pressed("INTERACT") and arcade_range and not GameState.talked_with_whom:
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/aim_test/aim_test.tscn")
	elif Input.is_action_just_pressed("INTERACT"):
		var detectors_detected := detect_detect()
		if detectors_detected != null:
			var interacting_with = detectors_detected.name.split("_")
			GameState.dialogue_required = interacting_with[0]
			spawn_dialogue()
			GameState.can_move = false

func detect_detect() -> Area2D:
	for i in interactable_area:
		if i != null and i.in_range:
			return i
	return null

func spawn_dialogue():
	var instance = Dialogue_button.instantiate()
	instance.position = Vector2(30, 115)
	add_child(instance)


func _on_arcade_machine_body_entered(body: Node2D) -> void:
	if body.name== "player":
		arcade_range = true


func _on_arcade_machine_body_exited(body: Node2D) -> void:
	if body.name== "player":
		arcade_range = false
