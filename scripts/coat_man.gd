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

func say(words, hint):
	$Box/Paper/Talk.text = words
	$Box/Paper/Talk.visible_ratio = 0.0
	$Box.show()
	var typing = create_tween()
	typing.tween_property($Box/Paper/Talk, "visible_ratio", 1.0, 1.5)
	await typing.finished
	$Box/Paper/Hint.text = hint

func wait_for_e():
	while not Input.is_action_just_pressed("interact"):
		await get_tree().process_frame

func visit(day):
	$Look.position.y = 150
	show()
	var walk = create_tween()
	walk.tween_property($Look, "position:y", 0.0, 1.5)
	await walk.finished
	
	await say(lines[(day - 1) % lines.size()], "E: continue")
	await wait_for_e()
	
	var grill = $"../Grill"
	if grill.burnt_count > 0:
		await say("You burned " + str(grill.burnt_count) + " today. Can i have them?", "E: give    Q: keep")
		var gave = false
		while true:
			await get_tree().process_frame
			if Input.is_action_just_pressed("interact"):
				gave = true
				break
			if Input.is_key_pressed(KEY_Q):
				break
		if gave:
			grill.burnt_count = 0
			await say("...Thank you.", "E: continue")
		else:
			await say("...I see.", "E: continue")
	else:
		await say ("None today? ...Good.", "E: continue")
	await wait_for_e()
	$Box.hide()
	
	var leave = create_tween()
	leave.tween_property($Look, "position:y", 150.0, 1.5)
	await leave.finished
	hide()
