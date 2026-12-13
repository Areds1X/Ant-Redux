extends AnimatedSprite2D

func _ready() -> void:
	AudioManager.play("res://sounds/missilehit.mp3")
	play()

func _on_animation_finished() -> void:
	queue_free()
