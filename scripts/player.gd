extends CharacterBody2D

@export var gravity := 1000.0
@export var speed := 250.0
@export var acceleration := 0.3
@export var friction := 0.1
@export var jump_force := 450.0 # how strong the jump is

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	var direction = Input.get_axis("move_left", "move_right")
	var weight = friction
	if direction:
		weight = acceleration
	velocity.x = lerp(velocity.x, direction * speed, weight)
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_force
	move_and_slide()
	
