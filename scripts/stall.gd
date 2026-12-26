extends Node2D
var time_left = 25.0
var is_night = false
var enemy_scene = preload("res://scenes/enemy.tscn")

func _process(delta: float) -> void:
	if time_left > 0:
		time_left -= delta
		$TimeLabel.text = "%d:%02d" % [int(time_left) / 60, int(time_left) % 60]
	elif not is_night:
		is_night = true
		print("night time!")
		$Floor.color = Color.MIDNIGHT_BLUE
		for i in $Grill.burnt_count:
			var enemy = enemy_scene.instantiate()
			enemy.position = Vector2(60, randf_range(60, 580))
			add_child(enemy)
