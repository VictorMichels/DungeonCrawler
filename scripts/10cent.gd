extends Node
@onready var timer_to_death = $timer_to_death
@onready var label = $Label
@onready var ten_seconds_audio = $ten_seconds_audio

var redcolor:Color = Color(1.0,0.0,0.0,1.0)
var aux=0
func _process(delta):
	if(aux!=GameManager.flag_key):
		timer_to_death.start()
		ten_seconds_audio.play()
	aux=GameManager.flag_key
	if(timer_to_death.time_left==0):
		label.text = ""
	else:
		label.text = str(ceil(timer_to_death.time_left))
	if(timer_to_death.time_left<5 and timer_to_death.time_left!=0):
		label.modulate = redcolor

func _on_timer_to_death_timeout():
	GameManager.death_counter+=1
	Engine.time_scale=1.0
	get_tree().reload_current_scene()
	GameManager.health = 3
	GameManager.coins = 0
	GameManager.flag_hurt=0
	GameManager.flag_key=0
	GameManager.keys=0
