extends CharacterBody2D
const SPEED = 80
@onready var sprite: AnimatedSprite2D = $sprite
var last_direction :Vector2 = Vector2.RIGHT

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if GameState.can_move == false :
		last_idle()
		return
	process_movement()
	move_and_slide()

	
func process_movement():
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		last_direction = direction
	else: 
		velocity = Vector2.ZERO
	process_animation(direction)


func process_animation(direction):
	if velocity != Vector2.ZERO:
		play_animation(direction)
	else:
		last_idle()


func play_animation(dir : Vector2):
	if dir.y == -1 :
		sprite.flip_h = dir.x <0
		sprite.play("move_up")
	elif dir.x != 0 or dir.y !=0 :
		sprite.flip_h = dir.x <0
		sprite.play("MOVE")
		
func last_idle():
		if last_direction == Vector2.UP:
			sprite.play("UP_IDLE")
		elif last_direction == Vector2.RIGHT or last_direction == Vector2.DOWN:
			sprite.play("idle")
		elif last_direction == Vector2.LEFT:
				sprite.flip_h = true
				sprite.play("idle")
