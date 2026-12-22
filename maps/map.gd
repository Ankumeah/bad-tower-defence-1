extends Node2D

const spawn_interval: float = 1.5 # TODO: Change based on round
const starting_lives: int = 20

var spawn_timer: float = 0.0
var path_local: Array[Vector2] = []
var lives: int = 0
var balloons: Array[Area2D] = []
var placement_scene: PackedScene = null

@onready var sprite: Sprite2D = $Sprite2D
@onready var sidebar: Sidebar = $Sidebar

func _ready() -> void:
	Globals.coins = Globals.STARTING_COINS
	lives = starting_lives

	sprite.texture = Globals.map
	sprite.fit_to_screen()

	var camera: Camera2D = $Camera2D
	camera.position = get_viewport_rect().size / 2.0

	path_local = []
	for point in Globals.path.keys():
		path_local.append(point)

	spawn_timer = spawn_interval
	sidebar.tower_selected.connect(_on_tower_selected)

func _unhandled_input(event: InputEvent) -> void:
	if placement_scene == null:
		return
	if event is InputEventMouseButton \
	and event.pressed \
	and event.button_index == MOUSE_BUTTON_LEFT:
		var world_pos: Vector2 = get_canvas_transform().affine_inverse() * event.position
		_try_place_tower(sprite.to_local(world_pos))

func _on_tower_selected(scene: PackedScene) -> void:
	placement_scene = scene

func _try_place_tower(local_pos: Vector2) -> void:
	if placement_scene == null:
		return
	var node: Node = placement_scene.instantiate()
	if not node is Tower:
		node.queue_free()
		return
	var tower: Tower = node
	if Globals.coins < tower.cost:
		tower.free()
		return
	Globals.coins -= tower.cost
	tower.position = local_pos
	sprite.add_child(tower)
	if Globals.coins < tower.cost:
		placement_scene = null
		sidebar.deselect()

func _process(delta: float) -> void:
	spawn_timer -= delta
	if spawn_timer <= 0.0:
		if path_local.size() >= 2:
			spawn_balloon()
		spawn_timer = spawn_interval

	for i in range(balloons.size() - 1, -1, -1):
		var b: Area2D = balloons[i]
		if is_instance_valid(b):
			balloons.remove_at(i)

func spawn_balloon() -> void:
	var baller := preload("res://red_ballon.tscn").instantiate()
	$Sprite2D.add_child(baller)
	baller.set_path(path_local)
	baller.reached_end.connect(_on_balloon_reached_end)
	baller.popped.connect(_on_balloon_popped)
	balloons.append(baller)

func _on_balloon_popped() -> void:
	Globals.coins += 1

func _on_balloon_reached_end() -> void:
	lives -= 1
	print("LIVESSSSSS: ", lives)
	if lives <= 0:
		print("ur getting cancled")
		# TODO: Stop the game
