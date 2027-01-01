extends Node2D
var day_length = 25.0
var time_left = day_length
var is_night = false
var enemy_scene = preload("res://scenes/enemy.tscn")
var day = 1
var coins = 0
var customer_scene = preload("res://scenes/customer.tscn")
var customer_timer = 2.0

func _ready() -> void:
	$News.show_news(day)
	
func _process(delta: float) -> void:
	if time_left > 0:
		time_left -= delta
		$TimeLabel.text = "%d:%02d" % [int(time_left) / 60, int(time_left) % 60]
		customer_timer -= delta
		if customer_timer <= 0:
			customer_timer = 8.0
			var customer = customer_scene.instantiate()
			customer.position = Vector2(randf_range(260,890), 590)
			add_child(customer)
	elif not is_night:
		is_night = true
		get_tree().call_group("customers", "queue_free")
		print("night time!")
		$Floor.modulate = Color(0.45, 0.45, 0.8)
		$Oyasumi.offset.y = -648
		$Oyasumi.visible = true
		get_tree().paused = true
		var drop = $Oyasumi.create_tween()
		drop.tween_property($Oyasumi, "offset:y", 0.0, 0.8).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
		await get_tree().create_timer(4.0).timeout
		var lift = $Oyasumi.create_tween()
		lift.tween_property($Oyasumi, "offset:y", -648, 0.3)
		await lift.finished
		get_tree().paused = false
		$Oyasumi.visible = false
		for i in $Grill.burnt_count + day:
			var enemy = enemy_scene.instantiate()
			enemy.position = Vector2(randf_range(200, 950), randf_range(240,440))
			add_child(enemy)
	elif get_tree().get_nodes_in_group("enemies").is_empty():
		day += 1
		is_night = false
		$Floor.modulate = Color.WHITE
		$DayLabel.text = "Day: " + str(day)
		time_left = day_length
		$Grill.burnt_count = 0
		time_left = day_length
		$Grill.burnt_count = 0
		$News.show_news(day)
		
func add_coins(amount: int) -> void:
	coins += amount
	$CoinLabel.text = "Coins: " + str(coins)
