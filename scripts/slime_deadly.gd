extends CharacterBody2D


const SPEED = 60
var direction = 1
@onready var ray_cast_2dl = $RayCast2DL
@onready var ray_cast_2dr = $RayCast2DR
@onready var animated_sprite_2d = $AnimatedSprite2D


func _physics_process(delta):
	var target_position = Vector2(GameManager.player_x,GameManager.player_y) - Vector2(10,-10)

	
	if (position.distance_to(target_position)):
		var direction = (target_position-position).normalized()
		velocity = direction*SPEED
	move_and_slide()
