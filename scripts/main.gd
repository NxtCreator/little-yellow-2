extends Node2D

const TILE_SIZE = 48
var tile = preload("res://scenes/tile.tscn")
var level := [
	"........",
	"........",
	"###..###",
]

func _ready() -> void:
	for y in range(level.size()):
		for x in range(level[y].length()):
			if level[y][x] == "#":
				var new_tile = tile.instantiate()
				add_child(new_tile)
				new_tile.position = Vector2(x * TILE_SIZE, y * TILE_SIZE)
				
