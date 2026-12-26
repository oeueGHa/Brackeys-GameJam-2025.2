extends Node


@onready var main: AudioStreamPlayer = $Main
@onready var menu: AudioStreamPlayer = $Menu

var master_bus: int
var music_bus: int
var sfx_bus: int


func _ready() -> void:
	master_bus = AudioServer.get_bus_index("Master")
	music_bus = AudioServer.get_bus_index("Music")
	sfx_bus = AudioServer.get_bus_index("SFX")


func set_master_volume(value: float) -> void:
	AudioServer.set_bus_volume_db(master_bus, linear_to_db(value))

func set_music_volume(value: float) -> void:
	AudioServer.set_bus_volume_db(music_bus, linear_to_db(value))

func set_sfx_volume(value: float) -> void:
	AudioServer.set_bus_volume_db(sfx_bus, linear_to_db(value))


func music_main() -> void:
	await get_tree().create_timer(1.5).timeout
	main.play()


func music_menu() -> void:
	menu.play()
	
