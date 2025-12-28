extends CharacterBody2D

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var speed = 100 # bunny speed
var chase = false 
var dying = false # assume bunny is dead to start with
var bunnyhealth = 100 # set bunny health


@onready var animation = $AnimatedSprite2D
@onready var player = get_node_or_null("../Player/Player")

func _physics_process(delta):
	
	if dying: # is bunny dying?
		move_and_slide()
		return
		
	# check gravity/floor
	if not is_on_floor():
		velocity.y += gravity * delta
		 
		
	#var player = $"../Player/Player"
	var direction = player.position - self.position
	
	if chase == true:
		# 1. Normalize the direction to get a constant unit vector (left or right)
		# 2. Use = instead of += to prevent infinite acceleration
		var direction_normalized = direction.normalized()
		velocity.x = direction_normalized.x * speed
		animation.play("walk") 
	else:
		velocity.x = 0
		animation.play("idle")
	if direction.x < 0:
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false	
	 	
	
	move_and_slide()
	
func _on_detector_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		chase = true
		print_rich("[color=red]ENTERTED CHASE ZONE[ >>>>>>>>>>>>>>>>>>>>>>>>[/color]")


func _on_detector_body_exited(body: Node2D) -> void:
	chase = false
	print("LEFT CHASE AREA")


func _on_damage_detector_body_entered(body: Node2D) -> void:
	
	if body.name == "Player":
		if dying:
			return
		print("Bunny HIT")
		dying = true	
		animation.play("death")
		# await get_tree().create_timer(0.5).timeout  # wait 1 dec
		await animation.animation_finished # wait until animation finishes
		$"../Player/Player".health += 10  # give life for every bunny destroyed
		bunnyhealth -= 100
		take_damage()

		
func take_damage():
	queue_free()
	print_rich("[color=pink]BUNNY has been destroyed 💥 ")
	pass
