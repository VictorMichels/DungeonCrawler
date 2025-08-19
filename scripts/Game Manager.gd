extends Node
#@onready var game_manager = %GameManager

var player_x = 0
var player_y = 0
var coins = 0
var max_health = 3
var health = 3
var keys = 0 #In case you need more than one key
var death_counter=0
var aux_hurt:bool = false

var flag_double_jump=0
var flag_hurt= 0
var flag_win=0
var flag_heal=0
var flag_climb=0
var flag_key=0
var flag_spring=0
var flag_side_springr=0
var flag_side_springl=0
