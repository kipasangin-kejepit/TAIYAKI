extends CanvasLayer

var headlines = [
	"New taiyaki stall opens!", 
	"Custard craze hits town!", 
	"Power cut at 8 tonight, mayor sorry", 
	"Residents hear flopping at night", 
	"Heat wave! Tempers rising", 
	"Festival tomorrow!", 
	"FESTIVAL DAY"
	]
var waiting = false
var rules = [
	"Just a normal day.", 
	"Custard pays double!", 
	"No lights, so we close early.", 
	"Lock your doors. More monsters tonight.", 
	"Nobody likes waiting in this heat.", 
	"The whole town is hungry", 
	"Good luck, chef!"
	]

func show_news(day):
	$Paper/Headline.text = headlines[(day - 1) % headlines.size()]
	$Paper/Rule.text = rules[(day - 1) % rules.size()]
	$Paper.position.y = 700
	show()
	get_tree().paused = true
	var up = create_tween()
	up.tween_property($Paper, "position:y", 124.0, 0.6)
	await up.finished
	waiting = true

func _process(_delta):
	if waiting and Input.is_action_just_pressed("interact"):
		waiting = false
		var down = create_tween()
		down.tween_property($Paper, "position:y", 700.0, 0.4)
		await down.finished
		hide()
		get_tree().paused = false
