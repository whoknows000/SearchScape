extends Node2D
@onready var crank_handle: Sprite2D = $crank_box_sprite/crank_handle
var cranked_number = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotating_handle(delta)  
	move_to()


func rotating_handle(delta):
	if Input.is_action_just_pressed("rotate"):
		crank_handle.rotation += 2* PI/11
		cranked_number +=1

func move_to():
	if cranked_number == 11:
		GameState.exit_ready = true
