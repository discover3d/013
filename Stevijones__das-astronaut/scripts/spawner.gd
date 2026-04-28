extends Node2D

@onready var path: PathFollow2D = $Path2D/PathFollow2D
@onready var path2d: Path2D     = $Path2D
@export var timer_unit_scene: PackedScene = preload("res://scenes/timer_unit.tscn")

# Steine in aktuellem Level
@export var level_1: Array[PackedScene] = [
	preload("res://scenes/base_rock.tscn"),
	preload("res://scenes/gold_rock.tscn"),
	preload("res://scenes/gay_rock.tscn"),
]

@export var level_2: Array[PackedScene] = [
	preload("res://scenes/gold_rock.tscn"),
]

var levels := {
	"level_1": level_1,
	"level_2": level_2,
}

var level : String = "level_1"

var scene_by_id := {}
var spawning = false

@export var spawn_range: int = 500

# intern gemerkte Daten je Szene
var _segments = {}         # PackedScene -> Array[Vector2] (linkes & rechtes Segment)
var _timers   := {}         # PackedScene -> TimerUnit

func _ready() -> void:
	# Pfad horizontal anhand level weite 
	var c := path2d.curve
	c.set_point_position(0, Vector2(-spawn_range + get_viewport_rect().size.x / 2, 50))
	c.set_point_position(1, Vector2( spawn_range + get_viewport_rect().size.x / 2, 50))

	# Für jede Stein-Szene: Offsets + Spawn-Intervalle auslesen, TimerUnit bauen
	for scene in levels[level]:
		var proto := scene.instantiate() as Node2D

		# Offsets (links) aus dem Stein lesen – rechts wird gespiegelt
		var from = proto.spawn_offset_from
		var to   = proto.spawn_offset_to

		_segments[scene] = [Vector2(from, to), Vector2(1.0 - to, 1.0 - from)]
		

		# Spawn-Intervall aus dem Stein lesen
		var time_range = proto.spawn_range

		proto.queue_free()

		# TimerUnit pro Szene
		var tu := timer_unit_scene.instantiate()
		tu.id = scene.resource_path
		tu.one_shot = false
		tu.autostart = true
		tu.time_range = time_range
		add_child(tu)
		scene_by_id[tu.id] = scene
		_timers[scene] = tu

		# OnSpawn-Signal: spawne genau diese Szene
		tu.fired.connect(_on_spawn_signal)

func spawn_scene(scene: PackedScene) -> void:
	# Fortschritt am Pfad wählen: zufällig links ODER rechts aus den Segmenten der Szene
	var segs: Array = _segments[scene]
	var seg: Vector2 = segs[randi() % segs.size()]
	path.progress_ratio = randf_range(seg.x, seg.y)

	var inst := scene.instantiate() as Node2D
	add_child(inst)
	inst.global_position = path.global_position

func _on_spawn_signal(id: String) -> void:
	if spawning:
		var scene: PackedScene = scene_by_id.get(id, null)
		if scene == null:
			push_warning("Unbekannte Timer-ID: %s" % id)
			return
		spawn_scene(scene)  # <- deine bestehende Funktion, die eine PackedScene erwartet

func start_spawning():
	spawning = true
	
func stop_spawning():
	spawning = false
