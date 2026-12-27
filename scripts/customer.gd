extends Node2D
var player_near = false
var patience = 20.0
var fillings = ["red bean", "custard", "chocolate"]
var want = ""

func _ready() -> void:
	want = fillings.pick_random()
	$WantLabel.text = want
	
func _process(delta: float) -> void:
	patience -= delta
	if patience < 5:
		$ColorRect.color = Color.RED
	if patience <= 0:
		$"../Grill".burnt_count += 1
		queue_free()
	if player_near and Input.is_action_just_pressed("Interact"):
		if $"../Player".holding:
			$"../Player".holding = false
			$"..".add_coins(10)
			queue_free()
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
