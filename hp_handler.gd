extends Node

signal last_octopus_died
var hp = 5
var old_hp = 5
var total_hp_lost = 0
var octopuses_alive = 0
var in_level = false
var current_level = 1

func _process(_delta: float) -> void:
	if octopuses_alive <= 0:
		octopuses_alive = 0
		last_octopus_died.emit()
	if old_hp > hp:
		total_hp_lost += old_hp - hp
	old_hp = hp
