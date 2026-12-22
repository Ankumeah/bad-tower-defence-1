class_name Projectile
extends Area2D

@export var speed: float = 500.0
@export var max_distance: float = 260.0

var direction: Vector2 = Vector2.RIGHT
var distance_traveled: float = 0.0

func launch(p_direction: Vector2) -> void:
	direction = p_direction.normalized()
	rotation = direction.angle()

func _physics_process(delta: float) -> void:
	var step: Vector2 = direction * speed * delta
	position += step
	distance_traveled += step.length()
	if distance_traveled >= max_distance:
		queue_free()
