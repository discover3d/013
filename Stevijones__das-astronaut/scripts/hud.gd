extends CanvasLayer

@onready var stones_label: Label = $VBoxContainer/StonesLabel
@onready var oxygen_bar: ProgressBar = $VBoxContainer/ProgressBar
@onready var oxygen_time: Label = $VBoxContainer/ProgressBar/Label

var timer: Timer

func _ready():
	stones_label.text = "Steine %d" %GameState.stones["basic"]
	GameState.stones_changed.connect(_on_stones_changed)
	oxygen_time.text = str(GameState.stats["oxygen"])
	oxygen_bar.max_value = GameState.stats["oxygen"]
	
func _process(_delta):
	set_bar()
	
	
func _on_stones_changed(new_value:int, _delta:int):
	stones_label.text = "Steine: %d" % new_value
	
	
func attach_timer(t: Timer):
	timer = t
	set_bar()
	
func set_bar():
	if is_instance_valid(timer):
		oxygen_bar.max_value = timer.wait_time
		oxygen_bar.value = timer.time_left
	
