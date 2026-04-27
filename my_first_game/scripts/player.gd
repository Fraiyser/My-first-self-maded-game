extends CharacterBody2D

class_name Player 

signal level_changed(star_speed: int)



func _ready() -> void:
	pass



var cube_speed = 300.0 
var points = 0 
var diff_level = 1
var base = 10
var points_to_next_level = base * diff_level
var global_points = 0
var lives = 3


func _physics_process(_delta: float) -> void:
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * cube_speed
	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("star"):
		points +=1
		global_points +=1
		area.queue_free()
		
		if points >= points_to_next_level:
			diff_level += 1
			lives += 1
			points -= points_to_next_level
			points_to_next_level = base * diff_level
			var star = get_tree().get_first_node_in_group("star")
			level_changed.emit(star.circle_speed) 
