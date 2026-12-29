extends StaticBody2D

var world := "both"

func _ready() -> void:
	if world == "a":
		$Polygon2D.color = Color("#b44b68")
	elif world == "b":
		$Polygon2D.color = Color("#8468bc")
