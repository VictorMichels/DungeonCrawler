extends Area2D



func _on_body_entered(body):
	GameManager.flag_climb=1
	print("yeah u in")


func _on_body_exited(body):
	GameManager.flag_climb=0
	print("u out")
