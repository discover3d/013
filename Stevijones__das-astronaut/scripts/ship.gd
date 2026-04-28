extends Node2D

@onready var sprite: Sprite2D = $Body
@onready var anchor: Marker2D = $Anchor
@onready var hitbox: Area2D = $Hitbox
@export var cheese: int = 5

var eva_mode: bool = false  # false = groß (kein EVA), true = klein (EVA an)

signal eva_mode_changed(is_small: bool)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("eva_start"):
		eva_mode = not eva_mode               # 1) zuerst toggeln
		scale_ship()                          # 2) dann skalieren (liest neuen Wert)
		eva_mode_changed.emit(eva_mode)       # 3) dann Signal mit NEUEM Zustand

func scale_ship() -> void:
	scale = Vector2(0.5, 0.5) if eva_mode else Vector2.ONE
