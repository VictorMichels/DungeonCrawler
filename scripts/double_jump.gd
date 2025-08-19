extends Area2D
@onready var animation_player = $AnimationPlayer
@onready var another_chance_timer = $another_chance_timer

func _on_body_entered(body):
	GameManager.flag_double_jump=1
	animation_player.play("pickup_animation")
	another_chance_timer.start()


func _on_another_chance_timer_timeout():
	animation_player.play("RESET")
