extends Label

signal spawn_octopus(spawn_ratio)
signal tutorial_end()
signal start_game()

func _ready() -> void:
	get_node("../Player").bazooka_visible.emit(false)
	get_node("../HUD").position.y += 125
	text = "Hello\nwelcome to my game"
	await next()
	HpHandler.in_level = true
	$Arrow.visible = true
	text = "You are the ant right here\nYou can move with WASD"
	await next()
	$Arrow.visible = false
	get_node("../Player").bazooka_visible.emit(true)
	text = "Here is your bazooka\nPoint with the mouse and\nshoot with left click"
	await next()
	spawn_octopus.emit(0.27, 0)
	while (HpHandler.octopuses_alive > 0):
		text = "Try shooting this enemy"
		await next()
	text = "Hooray\nlooks like you've got the basics"
	await next()
	HpHandler.hp = 5
	tutorial_end.emit()
	text = "Good luck playing my game =)"
	$"'Next' button".visible = false
	await get_tree().create_timer(5.5).timeout
	get_node("../HUD").position.y -= 125
	get_node("../Player").position = Vector2(720, 540)
	visible = false
	HpHandler.in_level = false
	start_game.emit()


func next() -> void:
	$"'Next' button".visible = false
	await get_tree().create_timer(1.5).timeout
	$"'Next' button".visible = true
	await $"'Next' button".pressed
