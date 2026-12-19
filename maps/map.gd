extends Node2D

const spawn_interval: float = 1.5 # TODO: Change based on round
const starting_lives: int = 20

var spawn_timer: float = 0.0
var path_local: Array[Vector2] = []
var lives: int = 0
var balloons: Array[Area2D] = []

func _ready() -> void:
	Globals.coins = Globals.STARTING_COINS
	lives = starting_lives

	var sprite: Sprite2D = $Sprite2D
	sprite.texture = Globals.map
	sprite.fit_to_screen()
	
	var camera: Camera2D = $Camera2D
	camera.position = get_viewport_rect().size / 2.0

	var texture_size: Vector2 = sprite.texture.get_size()

	path_local = []
	for point in Globals.path.keys():
		path_local.append(point)

	spawn_timer = spawn_interval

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
	balloons.append(baller)
	
func _on_balloon_reached_end() -> void:
	lives -= 1
	print("LIVESSSSSS: ", lives)
	if lives <= 0:
		print("ur getting cancled")
		# TODO: Stop the game
