extends CharacterBody2D

var speed = 80

func _physics_process(_delta: float) -> void:
	var direction = global_position.direction_to($"../Player".global_position)
	velocity = direction * speed
	move_and_slide()
	$AnimatedSprite2D.flip_h = velocity.x < 0

func _on_hit_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.hurt()
		
