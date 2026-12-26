extends StaticBody2D
var player_close = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("hello grill")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_close and Input.is_action_just_pressed("interact"):	
		print("cooking!")

func _on_reach_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("player is here")
		player_close = true


func _on_reach_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		print("goodbye")
		player_close = false
