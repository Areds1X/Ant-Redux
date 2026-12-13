extends Sprite2D

@onready var player = get_node("../Player")
var velocity = Vector2.ZERO
var slide_time = 5.0

func _on_tutorial_end() -> void:
	velocity = Vector2.LEFT
	await get_tree().create_timer(slide_time).timeout
	queue_free()

func _process(delta: float) -> void:
	position += velocity * delta * 1529 / slide_time
	if player.position.x < position.x + 808.8:
		player.position += velocity * delta * 1529 / slide_time
