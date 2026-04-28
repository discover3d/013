extends Node

signal stones_changed(new_value: int, delta: int)
signal upgraded(upgrade: String, level: int)

var ship_speed: float = 1.0
var eva_range: float = 1.0

var stones := {
	"basic": 0,
	"gold": 0,
	# ...
}

var upgrade_costs := {
	"eva_range": {
		"level": 1,
		"base_cost": 3,
		"mult": 1.15,
		"cost": 3
	},
	"eva_speed": {
		"level": 1,
		"base_cost": 6,
		"mult": 1.3,
		"cost": 6
	},
	"ship_speed": {
		"level": 1,
		"base_cost": 5,
		"mult": 1.15,
		"cost": 5
	},
	"oxygen": {
		"level": 1,
		"base_cost": 10,
		"mult": 1.15,
		"cost": 10
	},
}

var stats := {
	"eva_range": 1.0,
	"eva_speed": 1.0,
	"ship_speed": 1.0,
	"oxygen": 30.0, # in seconds
	# ...
}

var unlocks := {
	"speed_boost": false
	# ...
}

func get_upgrade_cost(upgrade_name: String) -> int:
	var cost = upgrade_costs[upgrade_name]["cost"]
	return cost

func upgrade_cost(upgrade_name: String) -> void:
	var costs = upgrade_costs[upgrade_name]
	costs["cost"] = int(costs["base_cost"] * costs["mult"] ** costs["level"])

func reset_run():
	for stone in len(stones):
		stones[stone] = 0
		stones_changed.emit(stones[stone], 0)
	
func add_stones(n: int, stone_type: String):
	stones[stone_type] += n
	stones_changed.emit(stones[stone_type], n)

func upgrade(stat: String, stone_type: String, add: float) -> bool:
	var cost = upgrade_costs[stat]["cost"]
	if stones[stone_type] < cost or !stats.has(stat):
		print("error")
		return false
	stats[stat] += add
	upgrade_costs[stat]["level"] += 1
	upgrade_cost(stat)
	upgraded.emit(stat, upgrade_costs[stat]["level"])
	add_stones(-cost, stone_type)
	print("done")
	return true
	
func unlock_upgrade(unlock: String, stone_type: String, cost: int) -> bool:
	if unlocks[unlock] == true or !unlocks.has(unlock):
		print("error")
		return false
	unlocks[unlock] = true
	add_stones(-cost, stone_type)
	return true
