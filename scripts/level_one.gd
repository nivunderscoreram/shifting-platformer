extends Node2D

@onready var black: TileMapLayer = $BlackTile
@onready var white: TileMapLayer = $WhiteTile
@onready var deaths: Label = %DeathCounter
@onready var speed: Label = %SpeedCounter
@onready var checkpoint: Label = %CheckpointText


func _process(delta: float) -> void:
	if $Player.state == "black":
		black.show()
		white.hide()
	else:
		black.hide()
		white.show()
	
	if Input.is_action_just_pressed("dismiss_dialogue"):
		checkpoint.text = "lmao"

		
	deaths.text = "Deaths: " + str($Player.death_count)
	speed.text = "Speed Modifier: " + str($Player.death_count * 0.05)
		


func _on_checkpoint_pos_saved() -> void:
		checkpoint.text = "Seeing the way you've climbed, you're filled with DETERMINATION."
		
