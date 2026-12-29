extends StaticBody2D

class_name Tile

var world := "both"

func set_active(active: bool):
	visible = active
	$CollisionShape2D.disabled = !active

func _ready() -> void:
	if world == "a":
		$Polygon2D.color = Color("#b44b68")
	elif world == "b":
		$Polygon2D.color = Color("#8468bc")
