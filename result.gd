extends Label

@export_enum("Level", "Total HP lost") var type: int


func _process(_delta: float) -> void:
	if type == 0:
		text = str(HpHandler.current_level)
	elif type == 1:
		text = str(HpHandler.total_hp_lost + 1)
