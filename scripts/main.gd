extends Node2D

@export var reveal_range :=  60
const TILE_SIZE = 48 # Tile size
const PLAYER_SIZE = 36 # Player size

var tile = preload("res://scenes/tile.tscn")
var player_scene = preload("res://scenes/player.tscn")
var key_scene = preload("res://scenes/key.tscn")
var goal_scene = preload("res://scenes/goal.tscn")

var levels := [
	[
		"....................",
		"....................",
		"....................",
		".............G......",
		"..K..2bbbbb..##.....",
		"..#..11.............",
		"P...................",
		"#..................."
	],
	[
		"......................",
		"......................",
		"G.....................",
		"###...................",
		"....h.............K...",
		"......b...........h...",
		"........b.......a.....",
		".P........h...a.......",
		"#####.......#.........",
		"....#......b#.........",
		"....#.....b.#.........",
		"....#########.........",
	],
	[
		".....#######.....",
		"...##.......##...",
		"..#...........#..",
		".#......G......#.",
		".#.....###.....#.",
		".#..A.......B..#.",
		".#..111...222..#.",
		"..#...........#..",
		"...##...#...##...",
		"....#.......#....",
		"....#.2.2.2.#....",
		"....#..P....#....",
		".....#######.....",
	],
	[
		"#####################",
		"#.........2.........#",
		"#.........2.........#",
		"#.....B...2.........#",
		"#...#############.b.#",
		"#...#...........#...#",
		"#...#...........#..b#",
		"#...#.....G.....#...#",
		"#...1....###....#.b.#",
		"#.A.1...........#...#",
		"#################..b#",
		"#........1..........#",
		"#........1........b.#",
		"#.P......1..........#",
		"#####################",
	],
	[
		"....................",
		"....................",
		"....................",
		"..................b.",
		"....aa.bb.........b.",
		".........a.a..B...b.",
		".....##..a.abbbbb.b.",
		"...A.....a.a......b.",
		"...aa.bb.a.a..b..Bb.",
		"..b.....Aa.a..bbb.b.",
		"...aabbaaa......Y.b.",
		".a..P....a.a......b.",
		".aaa#aaaaa.abbbbb.b.",
	]
]

static var level_index := 0
var current_world := "a"
var player
var keys_left := 0
var goal

func update_world():
	for child in get_children():
		if child is Tile:
			child.set_active(child.world == "both" or child.world == current_world)
		if child is Key:
			child.set_active(child.world == "both" or child.world == current_world)
	goal.set_active(goal.world == "both" or goal.world == current_world)
	var sky = "#101c30"  if current_world == "a" else "#2b1410"
	RenderingServer.set_default_clear_color(Color(sky ))

func find_overlap(next_world, pos):
	for child in get_children():
		if child is Tile:
			if (child.world == next_world or child.world == "both") and abs(child.position.x - pos.x) < 41 \
			and abs(child.position.y - pos.y) < 41:
				return child
	return null

func reveal_nearby():
	for child in get_children():
		if child is Tile:
			if !child.revealed and (child.world == current_world or child.world == "both") and abs(child.position.x - player.position.x) < reveal_range \
			and abs(child.position.y - player.position.y) < reveal_range:
				child.revealed = true
				child.set_active(true)

func spawn_tile(world: String, pos: Vector2, is_revealed: bool):
	var new_tile = tile.instantiate()
	new_tile.world = world
	new_tile.revealed = is_revealed
	add_child(new_tile)
	new_tile.position = pos

func spawn_key(world, pos):
	var key = key_scene.instantiate()
	key.world = world
	add_child(key)
	key.position = pos
	keys_left += 1
	key.collected.connect(_on_key_collected)

func _on_key_collected():
	keys_left -= 1
	if keys_left == 0:
		goal.wake_up()

func _on_goal_reached() -> void:
	print("Level complete!")
	level_index += 1
	if level_index >= levels.size():
		level_index = 0
		get_tree().change_scene_to_file.call_deferred("res://scenes/end_screen.tscn")
	else:
		get_tree().reload_current_scene.call_deferred()

func spawn_goal(world: String, pos):
	goal = goal_scene.instantiate()
	goal.world = world
	add_child(goal)
	goal.reached.connect(_on_goal_reached)
	goal.position = pos

func _ready() -> void:
	var level = levels[level_index]
	var level_width = level[0].length()
	var level_height = level.size()
	var width = level_width * TILE_SIZE
	var height = level_height * TILE_SIZE
	var offset = (get_viewport_rect().size - Vector2(width, height)) / 2 + Vector2(TILE_SIZE, TILE_SIZE) / 2
	for y in range(level.size()):
		for x in range(level[y].length()):
			var pos = offset + Vector2(x * TILE_SIZE, y * TILE_SIZE)
			if level[y][x] == "#":
				spawn_tile("both", pos, true)
			elif level[y][x] == 'a':
				spawn_tile("a", pos, false)
			elif level[y][x] == 'b':
				spawn_tile("b", pos, false)
			elif level[y][x] == "h":
				spawn_tile("both", pos, false)
			elif level[y][x] == "1":
				spawn_tile("a", pos, true)
			elif level[y][x] == "2":
				spawn_tile("b", pos, true)
			elif level[y][x] == "K":
				spawn_key("both", pos)
			elif level[y][x] == "A":
				spawn_key("a", pos)
			elif level[y][x] == "B":
				spawn_key("b", pos)
			elif level[y][x] == "G":
				spawn_goal("both", pos)
			elif level[y][x] == "X":
				spawn_goal("a", pos)
			elif level[y][x] == "Y":
				spawn_goal("b", pos)
			elif level[y][x] == "P":
				player = player_scene.instantiate()
				player.position = pos
				player.fall_limit = offset.y + height + TILE_SIZE * 3
				add_child(player)
	update_world()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("switch_world"):
		var next_world = "b" if current_world == "a" else "a"
		var tile_hit = find_overlap(next_world, player.position)
		if tile_hit == null:
			current_world  = next_world
			update_world()
		else:
			var top = Vector2(player.position.x, tile_hit.position.y - 42)
			if find_overlap(next_world, top) == null:
				player.position = top
				player.velocity.y = 0.0
				current_world = next_world
				update_world()
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()
	reveal_nearby()
