extends Node
@onready var label = $Label
@onready var scrolling_timer = $scrolling_timer

func _ready():
	scrolling_timer.start()
func _process(delta):
	label.position.y+=-10*delta

func _on_scrolling_timer_timeout():
		get_tree().change_scene_to_file("res://levels/main_menu.tscn")
