extends Area2D
@onready var animation_player = $AnimationPlayer

func _on_body_entered(body):
	GameManager.coins+=1
	print(GameManager.coins)
	animation_player.play("pickup_animation")
