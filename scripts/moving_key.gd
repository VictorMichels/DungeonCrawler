extends CharacterBody2D
@onready var animated_sprite_2d = $AnimatedSprite2D

const SPEED = 120.0
const JUMP_VELOCITY = -400.0

func _physics_process(delta):
	calculate_velocity()
	move_and_slide()

func calculate_velocity():
	var distance_to_target=20
	var target_position =  Vector2(GameManager.player_x,GameManager.player_y) - Vector2(0, -9)
	var key_multiplicator = 1
	
	if (position.distance_to(target_position)> distance_to_target * key_multiplicator):
		var direction = (target_position-position).normalized()
		velocity = direction*SPEED
		#velocity.y *=3
	elif (position.y-target_position.y<-2 or position.y - target_position.y >2):
		velocity.x=0
	else:
		velocity= Vector2.ZERO
	
