extends Area2D

class_name Key

var world := "both"

func set_active(active: bool):
	modulate.a = 1.0 if active else 0.25

func _ready() -> void:
	set_active(true)
