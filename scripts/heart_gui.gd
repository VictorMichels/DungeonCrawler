extends Panel
@onready var sprite_2d = $Sprite2D

func _ready():
	pass 
func _process(delta):
	pass

func update_sprite(whole:bool):
	if whole: sprite_2d.frame=0
	else: sprite_2d.frame=2
	print("updating sprite")
