# res://upgrades/UpgradeData.gd
class_name UpgradeData
extends Resource

@export var id: StringName           # "ship_speed", "eva_range", ...
@export var label: String            # "Ship Speed"
@export var description: String = ""
@export var currency_key: StringName = &"basic" # zahlt mit welchen Steinen?
@export var base_cost: float = 10.0
@export var cost_ratio: float = 1.15            # r: Kostenwachstum
@export var add_per_level: float = 0.2          # was bringt 1 Level?
