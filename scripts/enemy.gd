extends CharacterBody2D

var speed = 80
var knock = Vector2.ZERO
var dead = false

func _physics_process(_delta: float) -> void:
	if dead:
		velocity = knock
		move_and_slide()
		return
	var direction = global_position.direction_to($"../Player".global_position)
	velocity = direction * speed
	move_and_slide()
	$AnimatedSprite2D.flip_h = velocity.x < 0
	if $HitArea.overlaps_body($"../Player"):
		$"../Player".hurt(global_position)

func die(from):
	if dead:
		return
	dead = true
	knock = from.direction_to(global_position) * 500
	$AnimatedSprite2D.modulate = Color(5, 5, 5)
	var fade = create_tween()
	fade.tween_property(self, "modulate:a", 0.0, 0.25)
	await fade.finished
	queue_free()
	
func _on_hit_area_body_entered(body: Node2D) -> void:
	pass
		
