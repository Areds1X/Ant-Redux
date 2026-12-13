extends Label

@onready var original_position = position


func _process(_delta: float) -> void:
	text = str(HpHandler.hp) + "/5"
