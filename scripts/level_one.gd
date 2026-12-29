extends Node2D

@onready var black: TileMapLayer = $BlackTile
@onready var white: TileMapLayer = $WhiteTile

func _process(delta: float) -> void:
	if $Player.state == "black":
		black.show()
		white.hide()
	else:
		black.hide()
		white.show()
		
