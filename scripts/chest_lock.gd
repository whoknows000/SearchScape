extends Node2D
var slot_1 = 0
var slot_2 = 0
var slot_3 = 0
var slot_4 = 0
var all_pngs = ["res://art/CHEST_SPRITES/BELL.png","res://art/CHEST_SPRITES/CROWN.png","res://art/CHEST_SPRITES/PAINTING.png","res://art/CHEST_SPRITES/Plant_slot.png","res://art/CHEST_SPRITES/SKULL.png"]



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = load(all_pngs[0])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		GameState.spawn_index = 2
		get_tree().change_scene_to_file("res://scenes/basement.tscn")
	$Sprite2D.texture = load(all_pngs[slot_1])
	$Sprite2D2.texture = load(all_pngs[slot_2])
	$Sprite2D3.texture = load(all_pngs[slot_3])
	$Sprite2D4.texture = load(all_pngs[slot_4])


func _on_red_button_pressed() -> void:
	if slot_1 == 2 and slot_2 == 4 and slot_3 == 1 and slot_4 == 3 and not GameState.chest_unlocked:
		GameState.chest_unlocked = true
		GameState.score += 1


func _on_go_up_1_pressed() -> void:
	if slot_1 !=4:
		slot_1 += 1


func _on_go_up_2_pressed() -> void:
	if slot_2 !=4:
		slot_2 += 1


func _on_go_up_3_pressed() -> void:
	if slot_3 !=4:
		slot_3 += 1


func _on_go_up_4_pressed() -> void:
	if slot_4 !=4:
		slot_4 += 1


func _on_go_down_1_pressed() -> void:
	if slot_1 !=0:
		slot_1 -= 1


func _on_go_down_2_pressed() -> void:
	if slot_2 !=0:
		slot_2 -= 1


func _on_go_down_3_pressed() -> void:
	if slot_3 !=0:
		slot_3 -= 1

func _on_go_down_4_pressed() -> void:
	if slot_4 !=0:
		slot_4 -= 1
