extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var animation: AnimatedSprite2D = $TextureRect

	
func _physics_process(delta: float) -> void:
	
	if (velocity.x > 1 or velocity.x < -1) :
		animation.animation = "Run"
	else :
		animation.animation = "Idle"
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		animation.animation = "Jump"

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 30)

	move_and_slide()
	
	if (velocity.x < 0) :
		animation.flip_h = true
	elif (velocity.x > 0) :
		animation.flip_h = false
		
