extends Node2D

func _enter_tree() -> void:
	Globals.map = preload("res://maps/bad_medows/bad_medows.png")
	Globals.path = {
		Vector2(0, 385): false,
		Vector2(1000, 385): false,
		Vector2(1000, 95): false,
		Vector2(625, 95): false,
		Vector2(625, 1000): true,
		Vector2(150, 1000): true,
		Vector2(150, 600): true,
		Vector2(1300, 600): false,
		Vector2(1300, 100): true,
		Vector2(1700, 100): true,
		Vector2(1700, 750): true,
		Vector2(1000, 750): false,
		Vector2(1000, 1050): false
	}
