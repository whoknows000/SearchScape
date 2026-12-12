extends CharacterBody2D
var SPEED = 40.0 *GameState.speed[GameState.score]
var target: Node2D = null
var random_dir := Vector2.ZERO
@onready var crawler_sprite: AnimatedSprite2D = $crawler_sprite
@onready var light: Node2D = $sprite_top/LIGHT
var show_light = true
@onready var agro: AudioStreamPlayer2D = $AGRO
@onready var searching: AudioStreamPlayer2D = $searching

func _ready() -> void:
	while GameState.ALIVE:
		random_dir = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
		await get_tree().create_timer(1).timeout
		random_dir = Vector2.ZERO
		await get_tree().create_timer(1).timeout
		searching.play()

func _physics_process(_delta: float) -> void:
	if not GameState.ALIVE:
		velocity = Vector2.ZERO
		play_anim(Vector2.ZERO)
		move_and_slide()
		return
	var dir: Vector2
	if target:
		dir = (target.global_position - global_position).normalized()
	else:
		dir = random_dir
	velocity = dir * SPEED
	play_anim(dir)
	move_and_slide()

func play_anim(dir: Vector2) -> void:
	if dir == Vector2.ZERO:
		crawler_sprite.play("idle")
		return
	crawler_sprite.rotation = dir.angle() + PI/2
	crawler_sprite.play("default")

func _on_sight_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		target = body
		agro.stream_paused =false
		searching.stream_paused = true
		agro.play()

func _on_sight_body_exited(body: Node2D) -> void:
	if body.name == "player_top_down":
		target = null
		agro.stream_paused =true
		searching.stream_paused = false
		searching.play()

func _on_death_zone_body_entered(body: Node2D) -> void:
	if body.name == "player_top_down":
		GameState.ALIVE = false
