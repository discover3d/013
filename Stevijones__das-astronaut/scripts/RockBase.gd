extends Node2D
class_name RockBase

@onready var hitbox: Area2D      = $Hitbox
@onready var timer: Timer        = $Timer
@onready var bar: ProgressBar    = $ProgressBar

# --- Tuning/Defaults, von Kindklassen/Inherited Scenes überschreibbar ---
@export var mining_time: float = 1.0
@export var speed_x_range := Vector2(-80.0, 80.0)
@export var speed_y_range := Vector2(100.0, 200.0)
@export var scale_range   := Vector2(0.5, 1.0)
@export var bar_offset_screen := Vector2(0, -100)
@export var spawn_offset_from : float = 0.0 # in Prozent 1 -> 100%
@export var spawn_offset_to : float = 0.5
@export var spawn_range := Vector2(1.0, 1.3)

# Belohnung (einfachster Fall)
@export var reward_amount: int = 2
@export var reward_type: String = "basic"

var vx := 0.0
var vy := 0.0

func _ready() -> void:
	# Bewegung/Randomisierung
	vx = randf_range(speed_x_range.x, speed_x_range.y)
	vy = randf_range(speed_y_range.x, speed_y_range.y)

	timer.wait_time = mining_time

	var s := randf_range(scale_range.x, scale_range.y)
	scale = Vector2.ONE * s

	rotation = randf_range(0.0, TAU) 

	# ProgressBar: horizontal halten + zentrieren
	bar.max_value = mining_time
	bar.rotation = -rotation
	bar.position = bar_offset_screen.rotated(-rotation)
	bar.global_position.x -= bar.size.x * 0.5

	# (Falls Signale nicht im Editor verbunden sind)
	if not hitbox.area_entered.is_connected(_on_hitbox_area_entered):
		hitbox.area_entered.connect(_on_hitbox_area_entered)
	if not hitbox.area_exited.is_connected(_on_hitbox_area_exited):
		hitbox.area_exited.connect(_on_hitbox_area_exited)
	if not timer.timeout.is_connected(_on_timer_timeout):
		timer.timeout.connect(_on_timer_timeout)

func _process(delta: float) -> void:
	var spd = GameState.stats["ship_speed"]
	global_position.x += vx * delta * spd
	global_position.y += vy * delta * spd
	bar.value = timer.time_left

	if global_position.y > get_viewport_rect().size.y + 150.0:
		queue_free()

# --- Basisaktionen, können in Kindklassen überschrieben werden ---
func _on_hitbox_area_entered(_area: Area2D) -> void:
	if not timer.paused:
		timer.start()
	else:
		timer.paused = false

func _on_hitbox_area_exited(_area: Area2D) -> void:
	timer.paused = true

func _on_timer_timeout() -> void:
	queue_free()
	_give_reward()

func _give_reward() -> void:
	# Standardverhalten – Kindklassen können das überschreiben
	GameState.add_stones(reward_amount, reward_type)
