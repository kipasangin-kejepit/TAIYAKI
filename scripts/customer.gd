extends Node2D
var player_near = false
var patience = 20.0
var fillings = ["red bean", "custard", "chocolate"]
var want = ""
var ordered = false
@export var looks: Array[Texture2D]
@export var bowl_pics: Array[Texture2D]

func _ready() -> void:
	want = fillings.pick_random()
	$Bubble/Bowl.texture = bowl_pics[fillings.find(want)]
	$Look.texture = looks.pick_random()
	var spot = $Look.position
	$Look.position.y += 150
	var top = $Bubble.position
	$Bubble.position.y += 12
	$Bubble.modulate.a = 0.0
	var walk = create_tween()
	walk.tween_property($Look, "position", spot, 0.8)
	walk.tween_property($Bubble, "modulate:a", 1.0, 0.3)
	walk.parallel().tween_property($Bubble, "position", top, 0.3)
	var hop = create_tween().set_loops(4)
	hop.tween_property($Look, "offset:y", -3.0, 0.1)
	hop.tween_property($Look, "offset:y", 0.0, 0.1)
	if $"..".day == 5:
		patience = 12.0
	
func _process(delta: float) -> void:
	patience -= delta
	if patience < 5:
		$Look.modulate = Color(1, 0.5, 0.5)
	if patience <= 0:
		$"../Grill".burnt_count += 1
		queue_free()
	if player_near and Input.is_action_just_pressed("interact"):
		if not ordered:
			ordered = true
			$Bubble/Mark.hide()
			$Bubble/Bowl.show()
		elif $"../Player".holding and $"../Player".held_filling == want:
			$"../Player".holding = false
			if $"..".day == 2 and want == "custard":
				$"..".add_coins(20)
			else:
				$"..".add_coins(10)
			queue_free()

func _on_reach_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_near = true


func _on_reach_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_near = false
