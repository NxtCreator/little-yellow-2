extends StaticBody2D

class_name Tile

var world := "both"
var revealed := true

func set_active(active: bool):
	var shown = active and revealed
	visible = shown
	$CollisionShape2D.disabled = !shown

func _ready() -> void:
	if world == "a":
		$Polygon2D.color = Color("#b44b68")
	elif world == "b":
		$Polygon2D.color = Color("#8468bc")
	else:
		$Polygon2D.color = Color("#9aa3b5")
