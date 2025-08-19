extends Area2D
@onready var death_timer = $death_timer
@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var hurt_timer = $hurt_timer
@onready var hurt_audio = $hurt_audio
@onready var death_audio = $death_audio
@onready var hurt_rare_audio = $hurt_rare_audio


func _on_body_entered(body):
	GameManager.health-=1
	GameManager.flag_hurt=1
	GameManager.aux_hurt=true
	hurt_timer.start()
	if (GameManager.death_counter<50):
		hurt_audio.play()
	else:
		hurt_rare_audio.play()
	print("Damage Taken ",GameManager.health)
	if(GameManager.health==0):                           #DEATH
		if (GameManager.death_counter<50):
			death_audio.play()
		else:
			hurt_rare_audio.play()
		Engine.time_scale=0.5
		body.get_node("CollisionShape2D").queue_free()
		death_timer.start()


func _on_death_timer_timeout():
	GameManager.death_counter+=1
	Engine.time_scale=1.0
	get_tree().reload_current_scene()
	GameManager.health = 3
	GameManager.coins = 0
	GameManager.flag_hurt=0
	GameManager.flag_key=0
	GameManager.keys=0

func _on_hurt_timer_timeout():
	GameManager.flag_hurt=0
