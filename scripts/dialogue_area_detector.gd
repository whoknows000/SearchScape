extends Area2D

var in_range := false

func _on_body_entered(body: Node2D) -> void:
	if body.name ==  "player" or body.name == "player_top_down":
		in_range = true
	

func _on_body_exited(body: Node2D) -> void:
	if body.name ==  "player" or body.name == "player_top_down":
		in_range = false
