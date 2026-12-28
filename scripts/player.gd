extends CharacterBody2D

@export var gravity := 1000.0
@export var speed := 250.0
@export var acceleration := 0.3
@export var friction := 0.1

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	var direction = Input.get_axis("move_left", "move_right")
	var weight = friction
	if direction:
		weight = acceleration
	velocity.x = lerp(velocity.x, direction * speed, weight)
	move_and_slide()
	
