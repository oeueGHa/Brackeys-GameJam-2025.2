extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_master_value_changed(value: float) -> void:
	SoundManager.set_master_volume(value)


func _on_music_value_changed(value: float) -> void:
	SoundManager.set_music_volume(value)


func _on_sfx_value_changed(value: float) -> void:
	SoundManager.set_sfx_volume(value)


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/UI/menu.tscn")
