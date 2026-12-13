extends Area2D

var velocity = Vector2.RIGHT
var explosion_scene = preload("res://explosion.tscn")

func _physics_process(delta):
	position += velocity * delta * 1750


func _when_exits_screen() -> void:
	queue_free()


func _on_body_entered(body: Node) -> void:
	var pos = position
	body.queue_free()
	HpHandler.octopuses_alive -= 1
	var explosion = explosion_scene.instantiate()
	explosion.position = pos
	get_tree().root.get_child(0).add_child(explosion)
	queue_free()
