extends Area2D
@export var filling_name = "red bean"
@export var bowl_pic: Texture2D

func _ready() -> void:
	$Sprite2D.texture = bowl_pic

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.filling = filling_name
