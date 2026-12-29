extends Node2D

const TILE_SIZE = 48 # Tile size
const PLAYER_SIZE = 36 # Player size

var tile = preload("res://scenes/tile.tscn")
var player_scene = preload("res://scenes/player.tscn")

var level := [
	"........",
	"..aa.bb.",
	".P......",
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
				new_tile.world = "both"
				add_child(new_tile)
				new_tile.position = offset + Vector2(x * TILE_SIZE, y * TILE_SIZE)
			elif level[y][x] == 'a':
				var new_tile = tile.instantiate()
				new_tile.world = "a"
				add_child(new_tile)
				new_tile.position = offset + Vector2(x * TILE_SIZE, y * TILE_SIZE)
			elif level[y][x] == 'b':
				var new_tile = tile.instantiate()
				new_tile.world = "b"
				add_child(new_tile)
				new_tile.position = offset + Vector2(x * TILE_SIZE, y * TILE_SIZE)
			elif level[y][x] == "P":
				var player = player_scene.instantiate()
				player.position = offset + Vector2(x * TILE_SIZE, y * TILE_SIZE)
				player.fall_limit = offset.y + height + TILE_SIZE * 3
				add_child(player)
