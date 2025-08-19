extends HBoxContainer

@onready var HeartGUIclass = preload("res://scenes/heart_gui.tscn")


func set_max_hearts(max: int):
	for i in range(max):
		var heart = HeartGUIclass.instantiate()
		add_child(heart)
	
func update_hearts(CurrentHP:int):
	var hearts = get_children()
	for i in range(CurrentHP):
		hearts[i].update_sprite(true)
	for i in range(CurrentHP, hearts.size()):
		hearts[i].update_sprite(false)
