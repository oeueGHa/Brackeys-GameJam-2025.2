extends Node


var boundary: Dictionary = {
	"left": 0.0,
	"right": 0.0,
	"top": 0.0,
	"bottom": 0.0,
}
var boundary_margin: float = 10.0

var player: CharacterBody2D
var camera: Camera2D
var enemy_counter: int
var instant_enemy_spawn: bool = false

var time: float


func _process(delta: float) -> void:
	time += delta


func set_player(_player: CharacterBody2D) -> void:
	player = _player


func set_camera(_camera: Camera2D) -> void:
	camera = _camera


func set_boundary(left: float, right: float, top: float, bottom: float) -> void:
	boundary.left = left
	boundary.right = right
	boundary.top = top
	boundary.bottom = bottom


func is_in_boundary(node: Node, add_margin: bool = true) -> bool:
	var margin: float = boundary_margin if add_margin else 0.0
	return (node.global_position.x < boundary.left - margin 
		and node.global_position.x > boundary.right + margin
		and node.global_position.y < boundary.top - margin
		and node.global_position.y > boundary.bottom + margin)


func fire_enemy_weapon(root_node: Node2D, enemy: Area2D, event: Dictionary) -> void:
	for weapon: Node2D in enemy.guns:
		if is_in_boundary(weapon, false):
			var bullet: Area2D = event.fire.shot.instantiate()
			bullet.init(weapon)
			bullet.set_target(player)
			bullet.set_type(enemy)
			root_node.add_child(bullet)
