extends Area2D
@onready var spring_audio = $spring_audio

func _on_body_entered(body):
	GameManager.flag_side_springr=1
	spring_audio.play()


func _on_body_exited(body):
	GameManager.flag_side_springr=0
