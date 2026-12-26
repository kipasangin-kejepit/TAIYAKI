extends Node2D
var time_left = 300.0
var is_night = false

func _process(delta: float) -> void:
	if time_left > 0:
		time_left -= delta
		$TimeLabel.text = "%d:%02d" % [int(time_left) / 60, int(time_left) % 60]
	elif not is_night:
		is_night = true
		print("night time!")
		$Floor.color = Color.MIDNIGHT_BLUE
