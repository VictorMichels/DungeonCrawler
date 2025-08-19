extends Node
@onready var win_audio = $win_audio
@onready var win_rare_audio = $win_rare_audio

func play_win():
	if(GameManager.death_counter<50):
		win_audio.play()
	else:
		win_rare_audio.play()
