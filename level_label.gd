extends Label

func _ready() -> void:
	visible = false


func _on_start_game() -> void:
	text = "Level " + str(HpHandler.current_level)
	visible = true
	await get_tree().create_timer(2.6).timeout
	visible = false
