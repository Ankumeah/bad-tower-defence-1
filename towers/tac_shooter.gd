class_name TacShooter
extends Tower

const COST: int = 650
const NAIL_SCENE: PackedScene = preload("res://projectiles/nail.tscn")

@export var fire_interval: float = 1.0
@export var nails_per_shot: int = 8
@export var nail_range: float = 260.0
@export var nail_speed: float = 520.0

var _cooldown: float = 0.0

func _init() -> void:
	cost = COST
	tower_name = "Tac Shooter"

func _process(delta: float) -> void:
	_cooldown -= delta
	if _cooldown > 0.0:
		return
	_cooldown = fire_interval
	_fire_nails()

func _fire_nails() -> void:
	var world := get_parent()
	if world == null:
		return

	for i in range(nails_per_shot):
		var nail := NAIL_SCENE.instantiate() as Nail
		if nail == null:
			continue
		nail.speed = nail_speed
		nail.max_distance = nail_range
		nail.position = position
		world.add_child(nail)
		var angle: float = TAU * float(i) / float(nails_per_shot)
		nail.launch(Vector2.RIGHT.rotated(angle))
