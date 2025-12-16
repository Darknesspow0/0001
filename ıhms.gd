extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -280.0
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var  hp = 100

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if direction ==0:
		anim.play("idle")
	elif direction ==-1:
		anim.play("run")
		anim.flip_h=true
	else:
		anim.play("run")
		anim.flip_h=false
	if hp<=0:
		#velocity=Vector2.ZERO
		anim.play("die")
	
	if Input.is_action_just_pressed("test2"):
		hp =+ -25
		print(hp)
	move_and_slide()
	if Input.is_action_pressed("test"):
		position.x =113
		position.y=88
