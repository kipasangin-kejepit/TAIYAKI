extends Node2D

var amount = 10

func _process(_delta: float) -> void:
	var chef = $"../Player"
	if global_position.distance_to(chef.global_position) < 110:
		$"..".add_coins(10)
		queue_free()
