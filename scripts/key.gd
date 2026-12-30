extends Area2D

class_name Key

var world := "both"
var is_active := true

func set_active(active: bool):
	modulate.a = 1.0 if active else 0.25
	is_active = active

func _ready() -> void:
	set_active(true)


func _on_body_entered(body: Node2D) -> void:
	if body is Player and is_active:
		print("got key")
