extends Line2D

@export var length = 20.0
@export var floppy = 8.0
@export var speed = 5.0
var time = 0.0

func _process(delta: float) -> void:
	time += delta
	clear_points()
	for i in 9:
		var t = i / 8.0
		var sway = sin(time * speed - t * 2.5) * floppy * t
		add_point(Vector2(sway, t * length))
	$Hand.position = points[8]
