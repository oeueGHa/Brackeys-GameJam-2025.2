class_name Lifecycle
extends Node


signal weapon_fired

var spawn: Dictionary = {}
var elapsed_time: float = 0.0
var timeline: Array = []
var previous_second: float = 0.0
var target: CharacterBody2D
var camera_catcher: Camera2D
var coords: Vector2
var animation: bool


func init(root_node: Node2D, enemy: Area2D, _spawn: Dictionary, _timeline: Array, _coords: Vector2) -> void:
	spawn = _spawn
	timeline = _timeline
	coords = _coords
	enemy.translate(_coords)
	if spawn.has("target"):
		target = spawn.target
	camera_catcher = spawn.camera_catcher
	if spawn.has("animation"):
		animation = spawn.animation
	connect("weapon_fired", Callable(root_node, "_on_weapon_fired"))


func process(enemy: Area2D, delta: float) -> void:
	enemy.global_position.y = camera_catcher.global_position.y + coords.y
	
	
	elapsed_time += delta
	if elapsed_time - previous_second > 1.0:
		previous_second += 1
		for event: Dictionary in timeline:
			if event.timestamp <= elapsed_time and not event.has("processed"):
				_process_event(enemy, event)
				event.processed = true
	if spawn.has("target"):
		var to_target: Vector2 = target.global_position - enemy.global_position
		var dir_angle: float = Vector2(to_target.x, to_target.y).angle_to(Vector2.RIGHT)
		enemy.rotation = -dir_angle
	
	if animation:
		enemy.play_anim = true


func _process_event(enemy: Area2D, event: Dictionary) -> void:
	if event.has("fire"):
		if GameManager.is_in_boundary(enemy):
			weapon_fired.emit(enemy, event)
