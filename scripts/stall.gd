extends Node2D
var day_length = 25.0
var time_left = day_length
var is_night = false
var enemy_scene = preload("res://scenes/enemy.tscn")
var day = 1
var coins = 0
var customer_scene = preload("res://scenes/customer.tscn")
var customer_timer = 2.0
var coins_today = 0
var burnt_total = 0
var angry_count = 0

func _ready() -> void:
	$News.show_news(day)
	
func _process(delta: float) -> void:
	if OS.is_debug_build() and not is_night:
		if Input.is_key_pressed(KEY_7):
			day = 7
			burnt_total = 0
			time_left = 0
		if Input.is_key_pressed(KEY_8):
			day = 7
			burnt_total = 10
			time_left = 0
	if time_left > 0:
		time_left -= delta
		$TimeLabel.text = "%d:%02d" % [int(time_left) / 60, int(time_left) % 60]
		customer_timer -= delta
		if customer_timer <= 0:
			customer_timer = 8.0
			if day >= 6:
				customer_timer = 5.0
			var customer = customer_scene.instantiate()
			customer.position = Vector2(randf_range(260,890), 590)
			add_child(customer)
	elif not is_night:
		is_night = true
		get_tree().call_group("customers", "queue_free")
		get_tree().call_group("money", "queue_free")
		print("night time!")
		get_tree().paused = true
		burnt_total += $Grill.burnt_count
		if day < 7:
			await $CoatMan.visit(day)
		elif burnt_total <= 5:
			await $CoatMan.reveal()
			await ending()
			return
		else:
			await $CoatMan.angry()
		var dark = $Oyasumi.create_tween()
		dark.tween_property($Floor, "modulate", Color(0.45, 0.45, 0.8), 2.0)
		await dark.finished
		get_tree().paused = false
		var extra = 0
		if day == 4:
			extra = 2
		for i in $Grill.burnt_count + angry_count + day + extra:
			var enemy = enemy_scene.instantiate()
			enemy.position = Vector2(randf_range(200, 950), randf_range(240,440))
			add_child(enemy)
	elif get_tree().get_nodes_in_group("enemies").is_empty():
		get_tree().paused = true
		if day == 7:
			await $CoatMan.reveal()
			await ending()
			return
		day += 1
		$Oyasumi/ColorRect/DayText.text = "DAY " + str(day)
		$Oyasumi/ColorRect/DayText.hide()
		$Oyasumi/ColorRect/CoinText.text = "+" + str(coins_today) + " coins"
		$Oyasumi/ColorRect/CoinText.hide()
		coins_today = 0
		$Oyasumi/ColorRect.modulate.a = 0.0
		$Oyasumi.show()
		var fade = $Oyasumi.create_tween()
		fade.tween_interval(0.6)
		fade.tween_property($Oyasumi/ColorRect, "modulate:a", 1.0, 1.5).set_trans(Tween.TRANS_SINE)
		await fade.finished
		is_night = false
		$Floor.modulate = Color.WHITE
		$DayLabel.text = "Day: " + str(day)
		time_left = day_length
		if day == 3:
			time_left = day_length * 0.6
		$Grill.burnt_count = 0
		angry_count = 0
		$Player.health = 3
		$HealthLabel.text = "HP: 3"
		await get_tree().create_timer(0.5).timeout
		$Oyasumi/ColorRect/DayText.show()
		$Oyasumi/DaySfx.play()
		await get_tree().create_timer(0.8).timeout
		$Oyasumi/ColorRect/CoinText.show()
		$Oyasumi/CoinSfx.play()
		await get_tree().create_timer(1.5).timeout
		$Oyasumi/ColorRect/DayText.show()
		$Oyasumi/ColorRect/CoinText.hide()
		await get_tree().create_timer(0.3).timeout
		var light = $Oyasumi.create_tween()
		light.tween_property($Oyasumi/ColorRect, "modulate:a", 0.0, 1.5).set_trans(Tween.TRANS_SINE)
		await light.finished
		$Oyasumi.hide()
		$News.show_news(day)
		
func add_coins(amount: int) -> void:
	coins += amount
	coins_today += amount
	$CoinLabel.text = "Coins: " + str(coins)
	
func ending():
	await $CoatMan.goodbye()
	$Oyasumi/ColorRect/DayText.text = "THE END"
	$Oyasumi/ColorRect/CoinText.text = "You earned " + str(coins) + " coins"
	$Oyasumi/ColorRect/DayText.hide()
	$Oyasumi/ColorRect/CoinText.hide()
	$Oyasumi/ColorRect.modulate.a = 0.0
	$Oyasumi.show()
	var fade = $Oyasumi.create_tween()
	fade.tween_property($Oyasumi/ColorRect, "modulate:a", 1.0, 2.0)
	await fade.finished
	await $Festival.play(coins)
	$Festival.hide()
	$CoatMan.hide()
	$Floor.modulate = Color.WHITE
	$Shelf.show()
	$Oyasumi/ColorRect/DayText.text = "DAY 8"
	$Oyasumi/ColorRect/DayText.show()
	$Oyasumi/DaySfx.play()
	await get_tree().create_timer(2.0).timeout
	$Oyasumi/ColorRect/DayText.hide()
	var morning = $Oyasumi.create_tween()
	morning.tween_property($Oyasumi/ColorRect, "modulate:a", 0.0, 2.0)
	morning.tween_interval(3.0)
	morning.tween_property($Shelf/Fish2, "rotation", 0.3, 0.1)
	morning.tween_property($Shelf/Fish2, "rotation", 0.0, 0.1)
	morning.tween_interval(1.5)
	morning.tween_property($Oyasumi/ColorRect, "modulate:a", 1.0, 1.5)
	await morning.finished
	$Oyasumi/ColorRect/DayText.text = "THE END"
	$Oyasumi/ColorRect/DayText.show()
	await get_tree().create_timer(3.0).timeout
	get_tree().paused = false
	get_tree().reload_current_scene()
	
