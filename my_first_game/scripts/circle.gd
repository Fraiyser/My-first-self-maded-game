extends Area2D
class_name Star

@onready var player : Player = get_tree().get_first_node_in_group("player")

var circle_speed = 100 
var velocity = Vector2.DOWN 

func _ready() -> void:
	velocity = velocity.normalized() * circle_speed


func _process(delta: float) -> void:
	position += velocity * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	player.lives -= 1
	queue_free()
