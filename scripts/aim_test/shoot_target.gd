extends Button
@onready var bubble_sprite: AnimatedSprite2D = $bubble_sprite


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	bubble_sprite.play("pops")
	print("clicked")
	GameState.shot_targets += 1
	await bubble_sprite.animation_finished
	self.visible = false


func _on_visibility_target_timeout():
	if self.visible == true:
		self.visible = false
