extends Label

func _ready():
	get_tree().paused = true

func _process(delta):
	text = str(ceil($Timer.time_left))

func _on_timer_timeout():
	get_tree().paused = false
	set_visible(false)

