
extends CharacterBody2D

signal died

const SPEED = 250.0
const GRAVITY = 1500.0
const FLAP_STRENGTH = -500.0

var started = false
var alive = true

func _physics_process(delta: float) -> void:
	if not alive:
		return

	if not started:
		if Input.is_action_just_pressed("jump"):
			started = true
			velocity.y = FLAP_STRENGTH
		else:
			return

	# Apply gravity
	velocity.y += GRAVITY * delta

	# Flap when Space is pressed
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH

	# Move Santa forward
	velocity.x = SPEED

	move_and_slide()

	# Tilt Santa depending on movement
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)

	# Check for collisions
	if get_slide_collision_count() > 0:
		die()

func die() -> void:
	alive = false
	died.emit()
