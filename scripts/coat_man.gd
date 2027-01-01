extends Node2D

var lines = [
	"Got any burnt ones? ...I'll take those.",
	"Any burnt ones today?",
	"Don't put them in the bin. It's dark in there.",
	"I have a big family.",
	"You're getting better, i see..",
	"See you at the festival.",
	"...",
]

func visit(day):
	$Look.position.y = 150
	show()
	var walk = create_tween()
	walk.tween_property($Look, "position:y", 0.0, 1.5)
	await walk.finished
	
	$Box/Paper/Talk.text = lines[day - 1]
	$Box/Paper/Talk.visible_ratio = 0.0
	$Box.show()
	var typing = create_tween()
	typing.tween_property($Box/Paper/Talk, "visible_ratio", 1.0, 1.5)
	await typing.finished
	
	while not Input.is_action_just_pressed("interact"):
		await get_tree().process_frame
	$Box.hide()
	
	var leave = create_tween()
	leave.tween_property($Look, "position:y", 150.0, 1.5)
	await leave.finished
	hide()
