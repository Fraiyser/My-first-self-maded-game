extends Area2D
class_name Star
signal star_uncatched


var circle_speed = 100 
var velocity = Vector2.DOWN 

func _ready() -> void:
	velocity = velocity.normalized() * circle_speed


func _process(delta: float) -> void:
	position += velocity * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	star_uncatched.emit()
	queue_free()
