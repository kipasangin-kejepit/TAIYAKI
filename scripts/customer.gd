extends Node2D

var player_near = false

func _process(_delta: float) -> void:
	if player_near and Input.is_action_just_pressed("interact"):
		if $"../Player".holding:
			$"../Player".holding = false
			$"..".add_coins(10)
			queue_free()


func _on_reach_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_near = true


func _on_reach_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_near = false
