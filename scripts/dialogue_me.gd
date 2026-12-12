extends Button
@onready var dialogue_text: Label = $Dialogue_text
var textileser = GameState.dialogue_required +"_text"
var textile =GameState.get(textileser)
var index_no = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialogue_text.text = textile[index_no]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	are_we_ready()

func _on_pressed() -> void:
	index_no +=1
	if (index_no) == len(textile):
		GameState.can_move = true
		self.visible = false
	else:
		dialogue_text.text = textile[index_no]
	
func are_we_ready():
	if textileser == "WHOM_text":
		GameState.talked_with_whom = true
