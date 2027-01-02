extends CanvasLayer

var firework_scene = preload("res://scenes/firework.tscn")

func play(coins):
	$World/CoinText.text = "You earned " + str(coins) + " coins"
	show()
	var open = create_tween()
	open.tween_property($Black, "modulate:a", 0.0, 2.0)
	open.tween_interval(2.0)
	open.tween_property($World, "position:y", 648.0, 5.0).set_trans(Tween.TRANS_SINE)
	await open.finished
	for i in 10:
		var boom = firework_scene.instantiate()
		boom.position = Vector2(randf_range(150, 1000), randf_range(80,350))
		boom.color = Color.from_hsv(randf(), 0.6, 1.0)
		add_child(boom)
		if i == 3:
			$World/TheEnd.show()
			$World/CoinText.show()
		await get_tree().create_timer(0.6).timeout
	await get_tree().create_timer(3.0).timeout
	var close = create_tween()
	close.tween_property($Black, "modulate:a", 0.0, 2.0)
	await close.finished
