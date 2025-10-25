extends CharacterBody2D

# Movement speed (pixels per second)
@export var speed := 200.0

func _physics_process(_delta):
	var direction = Vector2.ZERO

	# Movement input
	if Input.is_action_pressed("move_up"):
		direction.y -= 1
	if Input.is_action_pressed("move_down"):
		direction.y += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1

	# Normalize so diagonal movement isn't faster
	if direction != Vector2.ZERO:
		direction = direction.normalized()

	# Apply movement
	velocity = direction * speed
	move_and_slide()

	# (Optional) Flip sprite or change animation direction
	if direction.x != 0:
		$AnimatedSprite2D.flip_h = direction.x < 0
