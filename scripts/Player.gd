extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -350.0

var walk_cooldown = 0

func _physics_process(delta: float) -> void:
	if walk_cooldown > 0:
		walk_cooldown -= delta
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if not walk_cooldown > 0:
		$AnimatedSprite2D.animation = "Idle"
	
	if Input.is_action_pressed("left"):
		velocity.x -= 3
		$AnimatedSprite2D.animation = "Walk"
		$AnimatedSprite2D.flip_h = true
		walk_cooldown = 0.1
	if Input.is_action_pressed("right"):
		velocity.x += 3
		$AnimatedSprite2D.animation = "Walk"
		$AnimatedSprite2D.flip_h = false
		walk_cooldown = 0.1
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y += JUMP_VELOCITY
		
	
	var previous_x = velocity.x
	
	move_and_slide()
	
	if is_on_wall():
		velocity.x = -previous_x/2
