extends Camera2D


@export var camera_speed: float = 100.0

var player: CharacterBody2D
var dead_zone_height: float 


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	global_position.y += delta * camera_speed
	pass
	#var camera_center = global_position
	#var target_pos = player.global_position
	#
	#var top_bound = camera_center.y - dead_zone_height / 2
	#var bottom_bound = camera_center.y + dead_zone_height / 2
	#
	#var new_position = camera_center
	#
	#if target_pos.y < top_bound:
		#new_position.y = target_pos.y + dead_zone_height / 2
	#elif target_pos.y > bottom_bound:
		#new_position.y = target_pos.y - dead_zone_height / 2
	#
	#global_position = global_position.lerp(new_position, delta * camera_speed)
