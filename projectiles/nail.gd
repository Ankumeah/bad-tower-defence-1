class_name Nail
extends Projectile

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	queue_redraw()

func _draw() -> void:
	draw_line(Vector2(-10.0, 0.0), Vector2(10.0, 0.0), Color(0.25, 0.25, 0.3), 4.0)
	draw_circle(Vector2(10.0, 0.0), 3.0, Color(0.75, 0.77, 0.8))

func _on_area_entered(area: Area2D) -> void:
	if area.has_method("pop"):
		area.pop()
		queue_free()
