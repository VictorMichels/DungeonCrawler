extends Node2D

@onready var HeartsContainer = $CanvasLayer/HP_Container
@onready var music = $Player/Music



func _ready():
	HeartsContainer.set_max_hearts(GameManager.max_health)
	HeartsContainer.update_hearts(GameManager.health)
	GameManager.flag_hurt=0
	GameManager.flag_key=0
	GameManager.keys=0


func _process(delta):
	if (GameManager.aux_hurt==true or GameManager.flag_heal==1):
		HeartsContainer.update_hearts(GameManager.health)
		GameManager.flag_heal=0
		GameManager.aux_hurt=false
	
	if(GameManager.flag_key==1):
		music.stop()

func _on_congra_timer_timeout():
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
