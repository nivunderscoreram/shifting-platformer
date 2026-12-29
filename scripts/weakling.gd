extends CharacterBody2D

signal killed

@onready var left: RayCast2D = $LeftWallDetection
@onready var right: RayCast2D = $RightWallDetection

@export var speed = 200.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if left.is_colliding():
		velocity.x = 1
	elif right.is_colliding():
		velocity.x = -1
	
	move_and_slide()
		


func _on_stepping_zone_body_entered(body: Node2D) -> void:
	killed.emit()
	queue_free()
