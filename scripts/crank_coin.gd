extends Area2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var crank_sprite: Sprite2D = $CRANK_SPRITE
var picked_up = false

func _ready() -> void:
	have_i_become_invisible()



func _process(delta: float) -> void:
	pass


func _on_body_entered(body):
	if body.name == "player_top_down" and picked_up == false:
		var crank_name = self.name.split("_")
		var cranker_number = int(crank_name[2])
		if GameState.solid_metal_gears[cranker_number]:
			picked_up = true
			GameState.solid_metal_gears[cranker_number] = false
			GameState.score += 1
			crank_sprite.visible = false
			#audio_stream_player_2d.play()
			await get_tree().create_timer(0.5).timeout
			#queue_free()

func have_i_become_invisible():
	var cranker_name = self.name.split("_")
	var cranker_number = int(cranker_name[2])
	var vis = GameState.solid_metal_gears[cranker_number]
	if not vis:
		self.visible = false
