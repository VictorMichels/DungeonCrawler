extends Area2D
@onready var spring_audio = $spring_audio


func _on_body_entered(body):
	GameManager.flag_spring=1
	spring_audio.play()
