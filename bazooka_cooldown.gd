extends Label

var value: float = -1.0
var t

func _process(delta: float) -> void:
	value -= delta
	t = str(snapped(value, 0.01))
	if t.length() == 3:
		t = t + "0"
	text = t
	visible = (value > 0.01)


func _on_cooldown() -> void:
	value = 0.5
