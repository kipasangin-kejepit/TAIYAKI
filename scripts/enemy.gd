extends CharacterBody2D

var speed = 80

func _physics_process(_delta: float) -> void:
	var direction = global_position.direction_to($"../Player".global_position)
	velocity = direction * speed
	move_and_slide()
	
