extends Control
@onready var target_count: Label = $target_count
@onready var hearts_left: Label = $hearts_left
var times_spawning = 40
@onready var death_animation_player: AnimationPlayer = $death_animation_player
@onready var lost_reason: Label = $lost_reason
var respawn_state = false
@onready var label: Label = $Label

var my_target = preload("res://scenes/aim_test/shoot_target.tscn")
var rng = RandomNumberGenerator.new()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible = false
	rng.seed = hash(GameState.player_name)+ GameState.attempt_no
	for i in times_spawning:
		var x_cord = rng. randi_range(100,1100)
		var y_cord = rng. randi_range(100,600)
		spawn_target(Vector2(x_cord,y_cord))
		await get_tree().create_timer(1).timeout
		if (i-5) > GameState.shot_targets:
			lost_reason.text += "\n more clickey clickey"
			__respawn()
	GameState.attempt_no+=1
	GameState.reset()
	label.visible = true
	await get_tree().create_timer(1).timeout
	TransitionScene.transition()
	await TransitionScene.on_transition_finished
	get_tree().change_scene_to_file("res://scenes/the_bar.tscn")


	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		GameState.reset()
		TransitionScene.transition()
		await TransitionScene.on_transition_finished
		get_tree().change_scene_to_file("res://scenes/the_bar.tscn")
	target_count.text = str(GameState.shot_targets)
	if respawn_state == true:
		GameState.misfires_left = 3
		GameState.shot_targets =0
		GameState.attempt_no+=1
		get_tree().change_scene_to_file("res://scenes/aim_test/aim_test.tscn")
		respawn_state = false




func spawn_target(pos):
	var instance = my_target.instantiate()
	instance.position = pos
	add_child(instance)


func _on_massive_button_pressed() :
	if GameState.misfires_left == 3:
		hearts_left.text = "2"
		GameState.misfires_left -= 1
	elif GameState.misfires_left == 2:
		hearts_left.text = "1"
		GameState.misfires_left -= 1
	elif GameState.misfires_left == 1:
		GameState.misfires_left -= 1
		hearts_left.text = "0"
		lost_reason.text += "(my cat has better aim)"
		_respawn()
		
func _respawn():
	death_animation_player.play("misfired")
	await death_animation_player.animation_finished
	respawn_state = true
	
func __respawn():
	death_animation_player.play("misfired")
	await death_animation_player.animation_finished
	respawn_state = true
