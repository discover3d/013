extends Node2D

@onready var range_area: CollisionShape2D = $Hitbox/CollisionShape2D

var SPEED = 300

func _physics_process(delta):
	var direction = Vector2(Input.get_axis("eva_left","eva_right"),Input.get_axis("eva_up","eva_down"))
	direction = direction.normalized()
	global_position = lerp(global_position,direction + global_position, SPEED * GameState.stats["eva_speed"] * delta)
	range_area.scale = GameState.stats["eva_range"] * Vector2.ONE
	
	
