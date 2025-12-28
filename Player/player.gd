extends CharacterBody2D

# TOFIX: JUMP animation not working/working too fast ✔
#		 DO NOT TOUCH basic movement logic )))
const SPEED = 500.0
const JUMP_VELOCITY = -550.0

var health = 10
var eggs = 0
var eggs_to_collect = 9 

@onready var anim = $AnimatedSprite2D
	
		
func _physics_process(delta: float) -> void:
 
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		anim.play("Jump")
		
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept"):  #or is_on_floor(): #<- this makes player bounce )))
		velocity.y = JUMP_VELOCITY
		anim.play("Jump")
		health -= 5
		#print("Jumping...")
	
	#elif is_on_floor():	
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		$AnimatedSprite2D.flip_h = true #original sprite is manually rotated, this just confirms it
		velocity.x = direction * SPEED
		anim.play("Run")
		#print("Running...")
		
	elif is_on_floor():
		velocity.x = move_toward(velocity.x, 0, SPEED)
		anim.play("Idle")
		#print("Standing/Idle...")

	if direction == -1:
		$AnimatedSprite2D.flip_h = false	# flip sprite horizontally

	move_and_slide()


func _on_timer_timeout() -> void:
	pass # Replace with function body.
	
 
