extends Area2D

@export var spin_speed := 2.0
var awake := false
signal reached

func _process(delta: float) -> void:
	if awake:
		rotation += spin_speed * delta

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is Player and awake:
		reached.emit()
