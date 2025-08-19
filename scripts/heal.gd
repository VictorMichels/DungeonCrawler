extends Area2D
@onready var animation_player = $AnimationPlayer


func _on_body_entered(body):
	GameManager.health=3
	GameManager.flag_heal=1
	print("Healed")
	animation_player.play("pickup_animat")
