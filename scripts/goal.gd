extends Area2D

@export var spin_speed := 2.0
var awake := false
var world := "both"
var is_active := true
signal reached

func _process(delta: float) -> void:
	if awake:
		rotation += spin_speed * delta

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	update_look()

func update_look():
	if awake and is_active:
		modulate.a = 1.0
	else:
		modulate.a = 0.3
	for body in get_overlapping_bodies():
		_on_body_entered(body)

func wake_up():
	awake = true
	update_look()

func _on_body_entered(body: Node2D) -> void:
	if body is Player and awake and is_active:
		reached.emit()


func set_active(active: bool):
	is_active = active
	update_look()
