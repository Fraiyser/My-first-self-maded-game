extends Control

@onready var player : Player = get_tree().get_first_node_in_group("player")
@onready var point_text = $CanvasLayer/Label
@onready var level_text = $CanvasLayer/Label2
@onready var lives_text = $CanvasLayer/Label3
@onready var game_over_text = $CanvasLayer/Panel/game_over
@onready var game_over_panel = $CanvasLayer/Panel

func _process(_delta: float) -> void:
	point_text.text = ("очки " + str(player.global_points))
	level_text.text = ("уровень " + str(player.diff_level))
	lives_text.text = ("жизни " + str(player.lives))
	game_over_text.text = ("Вы проиграли достигнув " + str(player.diff_level) + " уровень " + "\n" + "Всего заработано очков: " + str(player.global_points))
	if player.lives <= 0:
		game_over()

func game_over():
	get_tree().paused = true
	game_over_panel.show()
	

func _on_restart_button_pressed() -> void:
	game_over_panel.hide()
	player.points = 0
	player.diff_level = 1
	player.global_points = 0
	player.lives = 3
	var star : Star = get_tree().get_first_node_in_group("star")
	if star:
		star.queue_free()
		star.circle_speed = 100 
	
	get_tree().paused = false


func _on_button_exit_pressed() -> void:
	get_tree().quit()
