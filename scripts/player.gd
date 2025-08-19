extends CharacterBody2D
class_name PlayerSidescroller
@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var jump_audio = $jump_audio
var climbing:bool =0

const SPEED = 150.0
var JUMP_VELOCITY = -250
const WALL_PUSHBACK = 400
var is_wall_sliding=false
const wall_slide_gravity=100
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):	
	GameManager.player_x=position.x
	GameManager.player_y=position.y
	var direction = Input.get_axis("Move_Left", "Move_Right")
	
	gravity_walk_friction(direction, delta)
	wall_slide(delta)
	jump()
	spring()
	climbs()
	animations(direction)
	move_and_slide()
	

func gravity_walk_friction(direction, delta):
	if (not is_on_floor() and not climbing): #The universe singss to me
		velocity.y += gravity * delta
	if direction:
		velocity.x = direction * SPEED               #Walking
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)   #Friction
	
	
func climbs():
	if(climbing):
		if(Input.is_action_pressed("Jump")):            #put a timer on this
			velocity.y=-SPEED*0.75
		elif(Input.is_action_pressed("Down")):
			velocity.y=SPEED*0.75
	if(GameManager.flag_climb==0):
		climbing=0
	if(GameManager.flag_climb==1 and Input.is_action_just_pressed("Jump")):
		climbing=1
		velocity.y=0

func animations(direction):
	if (direction >0):
		animated_sprite_2d.flip_h = false
	elif (direction <0):
		animated_sprite_2d.flip_h = true
		
	if (GameManager.flag_hurt==1):
		animated_sprite_2d.play("hurt")
	elif is_on_floor():
		if(direction==0):
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("walk")
	else:
		animated_sprite_2d.play("jump")
		
func spring():
	if(GameManager.flag_side_springr==1):
		velocity.x=1500
	if(GameManager.flag_side_springl==1):
		velocity.x=-1500
	if (GameManager.flag_spring==1):
		velocity.y = JUMP_VELOCITY*1.5
		GameManager.flag_spring=0

func jump():
	if Input.is_action_just_pressed("Jump"):
		if is_on_floor():
			velocity.y=JUMP_VELOCITY
			jump_audio.play()
			animated_sprite_2d.play("jump")
		elif is_on_wall() and Input.is_action_pressed("Move_Right"):
			velocity.y = JUMP_VELOCITY
			velocity.x = -WALL_PUSHBACK
			jump_audio.play()
			animated_sprite_2d.play("jump")
		elif is_on_wall() and Input.is_action_pressed("Move_Left"):
			velocity.y=JUMP_VELOCITY
			velocity.x=WALL_PUSHBACK
			jump_audio.play()
			animated_sprite_2d.play("jump")
		elif GameManager.flag_double_jump==1:
			velocity.y=JUMP_VELOCITY
			jump_audio.play()
			animated_sprite_2d.play("jump")
			GameManager.flag_double_jump=0
			
func wall_slide(delta):
	if is_on_wall() and !is_on_floor():
		if Input.is_action_pressed("Move_Left") or Input.is_action_pressed("Move_Right"):
			is_wall_sliding = true
		else:
			is_wall_sliding = false
	else:
		is_wall_sliding = false
		
	if is_wall_sliding:
		velocity.y += (wall_slide_gravity *delta)
		velocity.y = min(velocity.y, wall_slide_gravity)
