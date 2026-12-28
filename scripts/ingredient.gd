extends Area2D
@export var filling_name = "red bean"
@export var bowl_color = Color.DARK_RED

func _ready() -> void:
	$ColorRect.color = bowl_color

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.filling = filling_name
