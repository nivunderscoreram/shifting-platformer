extends CharacterBody2D

signal hit
signal death

@export_enum("black", "white") var state: String
@export var speed = 300.0
@export var jump_velocity = 0.0
@export var hp = 3

@onready var black: CollisionPolygon2D = $Black
@onready var white: CollisionShape2D = $White


var speed_dict = {"black": 300.0, "white": 200.0}
var jump_dict = {"black": -200.0, "white": -250.0}
var respawn_position: Vector2
var death_count = 0

func _ready() -> void:
	respawn_position = global_position

func switch() -> void:
		if state == "black":
			speed = speed_dict["black"]
			jump_velocity = jump_dict["black"]
			black.set_deferred("disabled", false)
			white.set_deferred("disabled", true)
		else:
			speed = speed_dict["white"]
			jump_velocity = jump_dict["white"]
			black.set_deferred("disabled", true)
			white.set_deferred("disabled", false)

		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()

	if Input.is_action_just_pressed("shift"):
		if state == "black":
			state = "white"
		else:
			state = "black"
	
	switch()
		
func damage():
	hit.emit()
	hp -= 1
	if hp <= 0:
		die()

func die():
	death.emit()
	death_count += 1
	global_position = respawn_position
