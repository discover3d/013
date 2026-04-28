extends Node2D


@onready var ship: Node2D = $Ship
@onready var anchor: Marker2D = $Ship/Anchor
@onready var spawner: Node2D = $Spawner
@onready var oxygen_timer: Timer = $OxygenTimer

var hud_scene: PackedScene = preload("res://scenes/hud.tscn")

var eva: Node2D = null
var ship_inside: CanvasLayer = null
var hud: CanvasLayer = null

func _ready() -> void:
	ship.global_position = get_viewport_rect().size / 2
	ship.eva_mode_changed.connect(_on_ship_eva_mode_changed)
	
	
	#ändern zu einem allgemeinen fall. nicht nur abhängig von änderung
	var ship_inside_scene = preload("res://scenes/inside_ship.tscn")
	ship_inside = ship_inside_scene.instantiate()
	add_child(ship_inside)

func _on_ship_eva_mode_changed(is_small: bool) -> void:
	if is_small: # EVA spawnen/anzeigen, Spawner starten …
		if eva == null:
			if ship_inside != null:
				ship_inside.queue_free()
			var eva_scene = preload("res://scenes/eva.tscn")
			set_timer()
			oxygen_timer.start()
			hud = hud_scene.instantiate()
			eva = eva_scene.instantiate()
			add_child(hud)
			add_child(eva)
			hud.attach_timer(oxygen_timer)
			eva.global_position = anchor.global_position
			
			spawner.start_spawning()
	else: # EVA despawnen/verstecken, Spawner stoppen …
		var ship_inside_scene = preload("res://scenes/inside_ship.tscn")
		ship_inside = ship_inside_scene.instantiate()
		add_child(ship_inside)
		oxygen_timer.stop()
		set_timer()

		if eva:
			eva.queue_free()
			hud.queue_free()
			spawner.stop_spawning()


func _on_oxygen_timer_timeout():
	#get_tree().quit()
	pass # wenn der abläuft verliert man
	
func set_timer():
	oxygen_timer.wait_time = GameState.stats["oxygen"]
