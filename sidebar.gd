class_name Sidebar
extends CanvasLayer

const TAC_SHOOTER_SCENE: PackedScene = preload("res://towers/tac_shooter.tscn")

@onready var _coins_label: Label = $Panel/Margin/VBox/CoinsLabel
@onready var _tower_button: Button = $Panel/Margin/VBox/TacShooterButton

signal tower_selected(scene: PackedScene)

func _ready() -> void:
	_update_coins_label()

func _process(_delta: float) -> void:
	_update_coins_label()

func _update_coins_label() -> void:
	var text := "Coins: %d" % Globals.coins
	if _coins_label.text != text:
		_coins_label.text = text

func _on_tower_button_toggled(pressed: bool) -> void:
	tower_selected.emit(TAC_SHOOTER_SCENE if pressed else null)

func deselect() -> void:
	if _tower_button.button_pressed:
		_tower_button.button_pressed = false
