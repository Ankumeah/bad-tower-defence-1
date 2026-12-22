extends Sprite2D

func _ready() -> void:
	get_viewport().size_changed.connect(fit_to_screen)

func fit_to_screen() -> void:
	if self.texture == null:
		return

	var screen_size := get_viewport_rect().size
	self.scale = screen_size / texture.get_size()
	self.position = Vector2.ZERO #screen_size / 2.0 # NOTE: I hate my life
