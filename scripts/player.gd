extends CharacterBody2D

signal hit
signal death

@export_enum("black", "white") var state: String
@export var speed = 200.0
@export var jump_velocity = -200.0
@export var hp = 3

@onready var black: CollisionShape2D = $Black
@onready var white: CollisionShape2D = $White


var speed_dict = {"black": 200.0, "white": 175.0}
var jump_dict = {"black": -225.0, "white": -250.0}
var respawn_position: Vector2
var death_count = 0

func _ready() -> void:
	respawn_position = global_position

func switch() -> void:
		if state == "black":
			speed = speed_dict["black"]
			jump_velocity = jump_dict["black"]
			set_collision_mask_value(1, true)
			set_collision_mask_value(2, false)
			black.set_deferred("disabled", false)
			white.set_deferred("disabled", true)
		else:
			speed = speed_dict["white"]
			jump_velocity = jump_dict["white"]
			set_collision_mask_value(1, false)
			set_collision_mask_value(2, true)
			black.set_deferred("disabled", true)
			white.set_deferred("disabled", false)

		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	speed *= (1+ (death_count * 0.05))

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
			
	if state == "black":
		if velocity.x == 0 and velocity.y == 0:
			$AnimatedSprite2D.play("blackidle")
		elif not is_on_floor():
			$AnimatedSprite2D.play("blackjump")
		else:
			$AnimatedSprite2D.play("blackmove")

	else:
		if velocity.x == 0 and velocity.y == 0:
			$AnimatedSprite2D.play("whiteidle")
		elif not is_on_floor():
			$AnimatedSprite2D.play("whitejump")
		else:
			$AnimatedSprite2D.play("whitemove")

	
	
	switch()
		
func damage():
	hit.emit()
	hp -= 1
	if hp <= 0:
		die()

func die():
	death.emit()
	death_count += 1
	await get_tree().create_timer(0.5)
	global_position = respawn_position
