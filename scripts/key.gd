extends Area2D
@onready var animation_player = $AnimationPlayer
@onready var moving_key = $"../moving_key"
var deadly = preload("res://scenes/slime_deadly.tscn")
var moving_k = preload("res://scenes/moving_key.tscn")

func _on_body_entered(body):
	GameManager.flag_key=1
	GameManager.keys=1
	add_sibling(deadly.instantiate())
	var instance = moving_k.instantiate()
	instance.position=Vector2(GameManager.player_x,GameManager.player_y)
	add_sibling(instance)
	#moving_k.instantiate().position(GameManager.player_x,GameManager.player_y)
	animation_player.play("pickup_animation")
