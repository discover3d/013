extends CharacterBody2D

const SPEED = 400
@export var player = 'p1'
 
func _physics_process(delta):
	var direction
	if player == 'p1':
		direction = get_axis(KEY_W, KEY_S) 	
	elif player == 'p2':
		direction = get_axis(KEY_UP, KEY_DOWN)
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func get_axis(up, down):
	if Input.is_key_pressed(up): return -1
	elif Input.is_key_pressed(down): return 1

func _on_area_2d_body_entered(body):
	body.direction.x *= -1
	$AudioStreamPlayer2D.play()
