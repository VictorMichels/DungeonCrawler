extends Node2D
const SPEED = 60
@onready var jump_timer = $jump_timer
@export var plus_time : float

func _ready():
	jump_timer.set_wait_time(2+plus_time)
	jump_timer.start()

func _process(delta):
	var tl=jump_timer.time_left
	var tt=jump_timer.get_wait_time( )
	if(tl>(tt/2)):
		position.y+=-SPEED*delta
	elif(tl<(tt/2)):
		position.y+=SPEED*delta
