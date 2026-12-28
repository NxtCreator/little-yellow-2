extends CharacterBody2D

@export var gravity := 1000
@export var speed := 250

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed
	move_and_slide()
	
