extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("opening")
	await $AnimationPlayer.animation_finished
	SoundManager.music_menu()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	Stats.Score = 0
	Stats.time = 180
	Stats.HP = 4
	Stats.i_frames = false
	GameManager.enemy_counter = 0
	GameManager.instant_enemy_spawn = false
	get_tree().change_scene_to_file("res://scenes/va_za.tscn")
	SoundManager.menu.stop()
	SoundManager.music_main()


func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/UI/settings.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
