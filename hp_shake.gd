extends Label

@onready var original_position = position
@onready var hpval = $"../HP value"


func _process(_delta: float) -> void:
	if HpHandler.hp == 1:
		add_theme_color_override("font_color", Color(1.0, 0.26, 0.201, 1.0))
		position.x = original_position.x + (randf() * 2 - 1) * 5
		position.y = original_position.y + (randf() * 2 - 1) * 5
		hpval.add_theme_color_override("font_color", Color(1.0, 0.26, 0.201, 1.0))
		hpval.position.x = hpval.original_position.x + (randf() * 2 - 1) * 5
		hpval.position.y = hpval.original_position.y + (randf() * 2 - 1) * 5
	elif HpHandler.old_hp < HpHandler.hp:
		remove_theme_color_override("font_color")
		position = original_position
		hpval.remove_theme_color_override("font_color")
		hpval.position = hpval.original_position
