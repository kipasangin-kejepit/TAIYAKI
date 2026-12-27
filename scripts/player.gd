extends CharacterBody2D
var health = 3
var holding = false
var filling = "red bean"
# Shows up in the Inspector, so you can change it without touching the code.
@export var speed := 260.0
var held_filling = ""

# Godot calls this 60 times a second.
func _physics_process(_delta: float) -> void:
	if Input.is_key_pressed(KEY_1):
		filling = "red bean"
	if Input.is_key_pressed(KEY_2):
		filling = "custard"
	if Input.is_key_pressed(KEY_3):
		filling = "chocolate"
	$"../FillingLabel".text = "Filling: " + filling
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
	if Input.is_action_just_pressed("attack"):
		for body in $AttackArea.get_overlapping_bodies():
			if body.is_in_group("enemies"):
				body.queue_free()			

func hurt() -> void:
	health -= 1
	$"../HealthLabel".text = "HP: " + str(health)
	if health <= 0:
		get_tree().reload_current_scene.call_deferred()
