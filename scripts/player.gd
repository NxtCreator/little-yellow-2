extends CharacterBody2D

@export var gravity := 1000

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	move_and_slide()
