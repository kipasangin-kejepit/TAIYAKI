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
var poof_scene = preload("res://scenes/poof.tscn")

func say(words, hint):
	$Box/Paper/Talk.text = words
	$Box/Paper/Talk.visible_ratio = 0.0
	$Box/Paper/Hint.text = ""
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

func walk_in():
	if visible:
		return
	$Look.position.y = 150
	show()
	var walk = create_tween()
	walk.tween_property($Look, "position:y", 0.0, 1.5)
	await walk.finished

func angry():
	await walk_in()
	await say("...You burned a lot of us.", "E: continue")
	await wait_for_e()
	$Box.hide()
	
func reveal():
	await walk_in()
	await say("So I'll show you.", "E: continue")
	await wait_for_e()
	$Box.hide()
	await get_tree().create_timer(1.0).timeout
	add_child(poof_scene.instantiate())
	$Look.hide()
	$Reveal.show()
	$"../Player/Shock".show()
	await get_tree().create_timer(1.5).timeout
	$"../Player/Shock".hide()
	for line in ["We were your first batch.", "You threw us away.", "Can we sit down now?"]:
		await say(line, "E; continue")
		await wait_for_e()
	$Box.hide()
	
func goodbye():
	await say("Thanks for not throwing us away this time.", "E: continue")
	await wait_for_e()
	$Box.hide()
	add_child(poof_scene.instantiate())
	$Reveal.z_index = 1
	var x = -100
	for fish in $Reveal.get_children():
		fish.position = Vector2(x, -80)
		fish.rotation = 0
		x += 100
	await get_tree().create_timer(2.0).timeout
	await say("You are unsure what to do with them, so you left them out there.", "E: continue")
	await wait_for_e()
	$Box.hide()
