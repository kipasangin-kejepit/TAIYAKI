extends CharacterBody2D
var health = 10
var holding = false
var filling = "red bean"
@export var speed := 260.0
var held_filling = ""
var knock = Vector2.ZERO
var safe_time = 0.0
var facing = Vector2.DOWN

func _physics_process(delta: float) -> void:
	$"../FillingLabel".text = "Filling: " + filling
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed + knock
	move_and_slide()
	knock = knock.move_toward(Vector2.ZERO, 2000 * delta)
	safe_time -= delta
	if safe_time > 0 and int(safe_time * 10) % 2 == 0:
		$Chef.self_modulate.a = 0.2
	else:
		$Chef.self_modulate.a = 1.0
	if direction != Vector2.ZERO:
		facing = direction
	if Input.is_action_just_pressed("attack") and not $Swing.visible:
		swing()
		for body in $AttackArea.get_overlapping_bodies():
			if body.is_in_group("enemies"):
				body.take_hit(global_position)
	if direction.x != 0:
		$Chef.play("side")
		$Chef.flip_h = direction.x < 0
	elif direction.y < 0:
		$Chef.play("back")
	elif direction.y > 0:
		$Chef.play("front")

func swing():
	var aim = facing.angle() + PI / 4
	$Swing.rotation = aim - 1.2
	$Swing.show()
	var slash = create_tween()
	slash.tween_property($Swing, "rotation", aim + 1.2, 0.15)
	await slash.finished
	$Swing.hide()

func hurt(from) -> void:
	if safe_time > 0:
		return
	safe_time = 2
	knock = from.direction_to(global_position) * 600
	$Chef.modulate = Color(1, 0.3, 0.3)
	create_tween().tween_property($Chef, "modulate", Color.WHITE, 0.5)
	health -= 1
	$"../HealthLabel".text = "HP: " + str(health)
	if health <= 0:
		get_tree().reload_current_scene.call_deferred()
