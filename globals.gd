extends Node

const STARTING_COINS := 1000

var map: Texture2D
var coins: int = 0
var path: Dictionary[Vector2, bool]
