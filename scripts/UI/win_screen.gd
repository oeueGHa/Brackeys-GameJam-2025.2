extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Stats.Score += int(Stats.time * 1000) # добавляет по 1000 очков за каждую сэкономленную секунду, 
										  # чем быстрее пройдешь, тем больше очков 
	if Stats.Score > Stats.best_Score:
		Stats.best_Score = Stats.Score
	if Stats.time > Stats.best_time:
		Stats.best_time = Stats.time
	@warning_ignore("integer_division")
	var minutes: int = (180 - int(Stats.time)) / 60
	var seconds: int = (180 - int(Stats.time)) % 60
	@warning_ignore("integer_division")
	var best_minutes: int = (180 - int(Stats.best_time)) / 60
	var best_seconds: int = (180 - int(Stats.best_time)) % 60
	$Label2.text = "Your Score: " + str(Stats.Score)
	$Label4.text = "Best Score: " + str(Stats.best_Score) 
	$Label3.text = "  Your Time: " + "%02d:%02d" % [minutes, seconds]
	$Label5.text = "  Best Time: " + "%02d:%02d" % [best_minutes, best_seconds]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/UI/menu.tscn")
	SoundManager.main.stop()
