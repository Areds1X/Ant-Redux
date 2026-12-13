extends Label

func _process(_delta: float) -> void:
	text = str(HpHandler.octopuses_alive)
