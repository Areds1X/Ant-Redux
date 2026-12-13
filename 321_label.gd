extends Label

var wait_time = 0.4

func _ready() -> void:
	visible = false


func _on_start_game() -> void:
	await get_tree().create_timer(1.0).timeout
	text = "3"
	visible = true
	await get_tree().create_timer(wait_time).timeout
	text = "2"
	await get_tree().create_timer(wait_time).timeout
	text = "1"
	await get_tree().create_timer(wait_time).timeout
	HpHandler.in_level = true
	text = "GO!"
	await get_tree().create_timer(wait_time).timeout
	visible = false
