extends CharacterBody2D
@onready var sprite_top: AnimatedSprite2D = $sprite_top
const WALK_SPEED = 70
const SPRINT_SPEED = 140
var current_speed =0.0
var sprint_current = 100.0
@onready var light: Node2D = $sprite_top/LIGHT
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _physics_process(delta: float) -> void:
	if  not GameState.ALIVE:
		animation_player.play("death_screen")
		await animation_player.animation_finished
		if not is_inside_tree():
			return
		GameState.reset()
		get_tree().change_scene_to_file("res://scenes/basement.tscn")
		GameState.ALIVE = true
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var sprintable = Input.is_action_pressed("SPRINT") and direction != Vector2.ZERO
	var sprinting = sprintable and sprint_current > 0.0
	if sprinting:
		sprint_current = move_toward(sprint_current, 0.0, 80.0* delta)
	else:
		sprint_current = move_toward(sprint_current, 100.0 , 20.0* delta)
	if sprinting:
		current_speed = SPRINT_SPEED
	else:
		current_speed = WALK_SPEED
	velocity = direction * current_speed
	if GameState.can_move == true:
		play_anim(direction, sprinting)
	if GameState.can_move == false:
		velocity = Vector2.ZERO
	if GameState.can_move and direction != Vector2.ZERO:
		if sprinting:
			audio_stream_player_2d.pitch_scale = 2
		else:
			audio_stream_player_2d.pitch_scale = 1
		if not audio_stream_player_2d.playing:
			audio_stream_player_2d.play()
	elif audio_stream_player_2d.playing:
		audio_stream_player_2d.stop()

	GameState.stamina = sprint_current
	lighting()
	move_and_slide()

func play_anim(dir: Vector2, sprinting: bool) -> void:
	if dir == Vector2.ZERO:
		sprite_top.speed_scale = 1.0
		sprite_top.play("idle")
		return
	sprite_top.rotation = dir.angle() + PI / 2.0
	if sprinting:
		sprite_top.speed_scale = 2.0
	else:
		sprite_top.speed_scale = 1.0
	sprite_top.play("run")
func lighting():
	if GameState.show_light == false:
		light.visible = false
	else:
		light.visible = true
		
		
