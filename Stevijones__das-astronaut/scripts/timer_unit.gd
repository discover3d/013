extends Node
class_name TimerUnit

signal fired(id: String)  # eigenes Signal

@onready var t: Timer = $Timer

@export var id: String = "default"        # z. B. "basic", "gold"
@export var one_shot: bool = false
@export var autostart: bool = true
@export var wait_time: float = 1.0
@export var time_range: Vector2 = Vector2(1.0, 1.0)  # min..max; min==max => fixe Zeit


func _ready():
	t.one_shot = one_shot
	t.autostart = autostart
	#t.wait_time = wait_time
	time_setter()
	t.start()

func _on_timer_timeout():
	time_setter()
	fired.emit(id)
	
func time_setter():
	t.wait_time = randf_range(time_range.x, time_range.y)
