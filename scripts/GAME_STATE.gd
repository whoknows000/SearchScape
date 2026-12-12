extends Node
var player_name : = 'DEFAULT'
var name_decided: = false
var shot_targets = 0
var attempt_no = 0
var misfires_left = 3
var can_move = true
var BOARD_text = ["This looks like Morse code"]
var DOOR_text = ["I don't have anywhere else to go"]
var BARKEEP_text = ["What can i get for you?","I'll have the strongest whiskey \n you can serve","You got the money for that", "If i had the money for it \n i wouldn't be here IM RUINED","no money no drink","The bank tells me i owe em \n a MILLION dollars those rascals","Yeah I'm not giving you anything \n drunkard"]
var WHOM_text = ["I can give you what you want","Oh yeah, you can find me \n ONE MILLION DOLLARS","Yes but only if \n you complete my challenge","hmmm imma humour you \n whats the challenge?","Complete the arcade game and \n i'll give you a whiskey too","Deal"]
var SIGNBOARD_text = ["Welcome to my mansion","The rule is simple \n ESCAPE","Throughout this mansion \n there are cranks","collect all 11 of them","and you may have \n a chance of survival","I have left for you the first crank \n and a headlight for you to see","REMEMBER \n you are not alone in this mansion"]
var talked_with_whom =false
var SKULL_text = ["A SKULL!!! who had such a MASSIVE head?"]
var BLOODSIGN_text = ["blood shows the way"]
var POT_text =["How is it growing without sunlight?"]
var GHOST_text = ["WHOA, who left them here?"]
var BONES_text = ["So many bones here."]
var dialogue_required =""
var ALIVE = true
var show_light = false
var score = 0
var stamina = 0.0
var spawning_location = [[100,120],[650,290],[300,130],[110,45],[160,130]]
var spawn_index = 4
var chest_unlocked = false
var solid_metal_gears = [true,true,true,true,true,true,true,true,true,true]
var speed =[0.9,1,1.1,1.2,1.3,1.4,1.5,1.6,1.7,1.8,1.9,2]
var crank_box_spawned = false
var exit_ready = false
var song_pos_horror = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func reset():
	solid_metal_gears = [true,true,true,true,true,true,true,true,true,true]
	chest_unlocked = false
	score = 0
	attempt_no += 0
	spawn_index = 4
	crank_box_spawned = false
	can_move = true
	exit_ready = false
	shot_targets = 0
	misfires_left = 3

func grand_reset():
	player_name  = 'DEFAULT'
	name_decided = false
	shot_targets = 0
	misfires_left = 3
	can_move = true
	talked_with_whom =false
	dialogue_required =""
	ALIVE = true
	show_light = false
	score = 0
	stamina = 0.0
	spawn_index = 4
	chest_unlocked = false
	solid_metal_gears = [true,true,true,true,true,true,true,true,true,true]
	crank_box_spawned = false
	exit_ready = false
	song_pos_horror = 0
