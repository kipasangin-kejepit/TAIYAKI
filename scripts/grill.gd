extends StaticBody2D
var player_close = false
var cooking = false
var cook_time = 0.0
var burnt_count = 0
var fish_filling = ""
var raw_pic = preload("res://art/taiyaki_raw.png")
var cooked_pic = preload("res://art/taiyaki_cooked.png")
var burnt_pic = preload("res://art/taiyaki_burnt.png")
var filling_pics = {
	"red bean": preload("res://art/filling_redbean.png"), 
	"custard": preload("res://art/filling_custard.png"), 
	"chocolate": preload("res://art/filling_chocolate.png"),
}
var closeup_open = false

func _ready() -> void:
	print("hello grill")

func _process(delta: float) -> void:
	if player_close and Input.is_action_just_pressed("interact"):	
		if cooking:
			if cook_time >= 10:
				print("burnt..")
				burnt_count += 1
			elif cook_time >= 3:
				print("perfect!")
				$"../Player".holding = true
				$"../Player".held_filling = fish_filling
			else:
				print("raw..")
			cooking = false
		else:
			print("cooking!")
			cooking = true
			cook_time = 0.0
			$Body.texture = raw_pic
			fish_filling = $"../Player".filling
			$Body/Filling.texture = filling_pics[fish_filling]
	if cooking:
		cook_time += delta
		if cook_time > 3:
			$Body.texture = cooked_pic
		if cook_time > 10:
			$Body.texture = burnt_pic
	$Body.visible = cooking
	if player_close and Input.is_action_just_pressed("closeup"):
		closeup_open = not closeup_open
	if not player_close: closeup_open = false
	$CloseUp.visible = closeup_open
	$CloseUp/BigBody.visible = cooking
	$CloseUp/BigBody.texture = $Body.texture
	$CloseUp/BigBody/BigFilling.texture = $Body/Filling.texture

func _on_reach_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("player is here")
		player_close = true


func _on_reach_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		print("goodbye")
		player_close = false
