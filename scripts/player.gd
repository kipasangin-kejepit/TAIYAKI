extends CharacterBody2D
var health = 3
var holding = false
var filling = "red bean"
@export var speed := 260.0
var held_filling = ""


func _physics_process(_delta: float) -> void:
	$"../FillingLabel".text = "Filling: " + filling
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
	if Input.is_action_just_pressed("attack"):
		for body in $AttackArea.get_overlapping_bodies():
			if body.is_in_group("enemies"):
				body.queue_free()			
	if direction.x != 0:
		$Chef.play("side")
		$Chef.flip_h = direction.x < 0
	elif direction.y < 0:
		$Chef.play("back")
	elif direction.y > 0:
		$Chef.play("front")

func hurt() -> void:
	health -= 1
	$"../HealthLabel".text = "HP: " + str(health)
	if health <= 0:
		get_tree().reload_current_scene.call_deferred()
