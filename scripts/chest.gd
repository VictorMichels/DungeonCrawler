extends Area2D
@onready var door_audio = $door_audio
@export var target_lvl : PackedScene


func _on_body_entered(body):
	if(GameManager.keys>0):
		WinMusic.play_win()
		door_audio.play()
		get_tree().change_scene_to_packed(target_lvl)
