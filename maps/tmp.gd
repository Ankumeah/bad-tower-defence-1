extends Sprite2D

# This is shit

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton \
	and event.pressed \
	and event.button_index == MOUSE_BUTTON_LEFT:
		var local_pos := to_local(event.position)
		var pixel_pos := local_pos + texture.get_size() / 2.0

		if Rect2(Vector2.ZERO, texture.get_size()).has_point(pixel_pos):
			print("Image pixel: ", Vector2i(pixel_pos))
