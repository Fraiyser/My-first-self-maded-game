extends Node2D
@export var star_scene : PackedScene
@onready var window_sizex = get_viewport().get_visible_rect().size.x
@onready var  player :Player = get_tree().get_first_node_in_group("player")
var current_star_speed = 200
func _ready() -> void:
	player.level_changed.connect(on_level_changed)
	


func star_instansiator():
	var star = star_scene.instantiate()
	star.star_uncatched.connect(on_star_uncatched)
	star.circle_speed = current_star_speed
	
	var rand_range = randf_range(0, window_sizex)
	star.global_position = Vector2(rand_range, -100)
	add_child(star)

func  on_star_uncatched():
	player.lives -=1

func _on_timer_timeout() -> void:
	star_instansiator()
	
func on_level_changed(new_star_speed):
	current_star_speed = new_star_speed + 50
