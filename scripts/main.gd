extends Node2D

const TILE_SIZE = 48
var tile = preload("res://scenes/tile.tscn")
var level := [
	"........",
	"........",
	"###..###",
]
var level_width = level[0].length()
var level_height = level.size()
var width = level_width * TILE_SIZE
var height = level_height * TILE_SIZE

func _ready() -> void:
	var offset = (get_viewport_rect().size - Vector2(width, height)) / 2 + Vector2(TILE_SIZE, TILE_SIZE) / 2
	for y in range(level.size()):
		for x in range(level[y].length()):
			if level[y][x] == "#":
				var new_tile = tile.instantiate()
				add_child(new_tile)
				new_tile.position = offset + Vector2(x * TILE_SIZE, y * TILE_SIZE)
