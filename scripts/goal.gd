extends Area2D

@export var spin_speed := 2.0
var awake := false

func _process(delta: float) -> void:
	if awake:
		rotation += spin_speed * delta
