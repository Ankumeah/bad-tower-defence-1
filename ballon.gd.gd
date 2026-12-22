extends Area2D

@export var speed: float = 140.0

var path: Array[Vector2] = []
var segment_index: int = 0
var t: float = 0.0
var active: bool = true

signal reached_end()
signal popped()

func pop() -> void:
	if not active:
		return
	active = false
	popped.emit()
	queue_free()

func set_path(p_path: Array[Vector2]) -> void:
	path = p_path
	if path.size() > 0:
		position = path[0]

func _process(delta: float) -> void:
	if not active or path.size() < 2:
		return

	var p1: Vector2 = path[segment_index]
	var p2: Vector2 = path[segment_index + 1]
	var segment_length: float = p1.distance_to(p2)

	if segment_length <= 0.0:
		segment_index += 1
		if segment_index >= path.size() - 1:
			_finish()
		return

	t += (speed * delta) / segment_length

	if t >= 1.0:
		position = p2
		segment_index += 1
		if segment_index >= path.size() - 1:
			_finish()
			return
		t = 0.0
	else:
		position = p1.lerp(p2, t)

func _finish() -> void:
	active = false
	reached_end.emit()
	queue_free()
