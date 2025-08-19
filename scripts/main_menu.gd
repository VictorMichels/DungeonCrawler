extends Node


func _on_level_1_pressed():
	get_tree().change_scene_to_file("res://levels/level_1.tscn")

func _on_credits_pressed():
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
