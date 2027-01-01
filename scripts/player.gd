extends CharacterBody2D

class_name Player

@export var gravity := 1000.0
@export var speed := 250.0
@export var acceleration := 0.3
@export var friction := 0.1
@export var jump_force := 450.0 # how strong the jump is
@export var max_jumps := 1
var jumps_left := 0
var spawn_point: Vector2
var fall_limit := 0.0

var litte_yellow_left = preload("res://assets/little_yellow_left_36x36.png")
var little_yellow_right = preload("res://assets/little_yellow_right_36x36.png")

func _ready() -> void:
	spawn_point = position

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	var direction = Input.get_axis("move_left", "move_right")
	if direction > 0:
		$Sprite2D.texture = little_yellow_right
	elif direction < 0:
		$Sprite2D.texture = litte_yellow_left

	var weight = friction
	if direction:
		weight = acceleration
	velocity.x = lerp(velocity.x, direction * speed, weight)
	if is_on_floor():
		jumps_left = max_jumps
	if Input.is_action_just_pressed("jump") and jumps_left:
		velocity.y = -jump_force
		jumps_left -= 1
	if position.y > fall_limit:
		position = spawn_point
	move_and_slide()
