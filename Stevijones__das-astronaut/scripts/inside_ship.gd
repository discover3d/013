extends CanvasLayer

@onready var button_3 : Button = $VBoxContainer/Button3
@onready var box: VBoxContainer = $VBoxContainer

@onready var upgrades: Array = [
	preload("res://scenes/Upgrades/ship_speed.tres"),
]

func _ready():
	#button_3.text = "EVA Speed costs: " + str(GameState.get_upgrade_cost("eva_speed"))
	GameState.upgraded.connect(_on_game_state_upgraded)
	for child in box.get_children():
		pass
	

func _on_game_state_upgraded(_upgrade: String, _level: int):
	button_3.text = "EVA Speed costs: " + str(GameState.upgrade_costs["eva_speed"]["cost"])
	print("Github Test")

#Upgrade Menü aufrufen
func _on_upgrade_button_pressed():
	GameState.upgrade("ship_speed", "basic", 0.2)


func _on_button_2_pressed():
	GameState.upgrade("eva_range", "basic", 3.0)


func _on_button_3_pressed():
	GameState.upgrade("eva_speed", "basic", 0.2)
	print(GameState.upgrade_costs["eva_speed"]["level"])


func _on_button_4_pressed():
	GameState.upgrade("oxygen", "basic", 2)
