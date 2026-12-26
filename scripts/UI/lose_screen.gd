extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Stats.Score > Stats.best_Score:
		Stats.best_Score = Stats.Score
	#if Stats.time > Stats.best_time:
		#Stats.best_time = Stats.time
	##var minutes = (180 - int(Stats.time)) / 60
	##var seconds = (180 - int(Stats.time)) % 60
	##var best_minutes = (180 - int(Stats.best_time)) / 60
	##var best_seconds = (180 - int(Stats.best_time)) % 60
	$Label2.text = "Your Score: " + str(Stats.Score)
	$Label4.text = "Best Score: " + str(Stats.best_Score) 
	#$Label3.text = "  TIME: " + "%02d:%02d" % [minutes, seconds]
	#$Label5.text = "  BEST TIME: " + "%02d:%02d" % [best_minutes, best_seconds]

func _process(_delta: float) -> void:
	pass


func _on_retry_pressed() -> void:
	Stats.time = 180
	Stats.Score = 0
	Stats.HP = 4 #player die with HP = -1
	GameManager.enemy_counter = 0
	GameManager.instant_enemy_spawn = false
	get_tree().change_scene_to_file("res://scenes/va_za.tscn")
	


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/UI/menu.tscn")
	SoundManager.main.stop()
	
