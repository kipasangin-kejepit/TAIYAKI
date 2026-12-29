extends Area2D
@export var filling_name = "red bean"
@export var bowl_pic: Texture2D
var player_close = false

func _ready() -> void:
	$Sprite2D.texture = bowl_pic

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_close = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_close = false
		
func _process(_delta: float) -> void:
	$Label.visible = player_close
	if player_close and Input.is_action_just_pressed("interact"):
		$"../Player".filling = filling_name
