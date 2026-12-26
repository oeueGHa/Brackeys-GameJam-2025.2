extends Area2D


var current_dir: Vector2
@export var speed: float = 0.09875
var dir_node: Node2D

var is_moving: bool = false
var bullet_dir: Vector2
var target_pos: Vector2
var mirrorring_vec: int = 1
var enemy: Area2D


func set_type(_enemy: Area2D) -> void:
	enemy = _enemy


func init(weapon: Node2D) -> void:
	position = weapon.global_position
	dir_node = weapon
	current_dir = dir_node.position


func set_target(target: CharacterBody2D) -> void:
	target_pos = target.global_position


func _physics_process(delta: float) -> void:
	if is_instance_valid(enemy):
		match enemy.type:
			int(Type.Types.Flavor_Enhancer):
				translate(Vector2(0.5 * delta * (target_pos.x - dir_node.global_position.x) * mirrorring_vec, 0.5 * delta * (target_pos.y - dir_node.global_position.y)))
			
			int(Type.Types.Streusel):
				match dir_node.name:
					"1st":
						translate(Vector2(-1 * delta * (global_position.x * 4.75)/14.0 * mirrorring_vec, -1 * delta * (global_position.y * 0.0125)/14.0))
					"2nd":
						translate(Vector2(delta * (global_position.x * 3.25)/14.0 * mirrorring_vec, -1 * delta * (global_position.y * 0.0125)/14.0))
			
			int(Type.Types.Feeder):
				translate(Vector2(speed * delta * (target_pos.x - dir_node.global_position.x) * mirrorring_vec, speed * delta * (target_pos.y - dir_node.global_position.y)))
			
			int(Type.Types.Dough_Kneader):
				match dir_node.name:
					"1st":
						translate(Vector2(speed * delta * 2 * global_position.x * mirrorring_vec, speed * delta * 2000.0))
					"2nd":
						translate(Vector2(-speed * delta * 2 * global_position.x * mirrorring_vec, speed * delta * 2000.0))
					"3rd":
						translate(Vector2(-speed * delta * 9 * global_position.x * mirrorring_vec, -speed * delta * 2000.0))
					"4th":
						translate(Vector2(speed * delta * 9 * global_position.x * mirrorring_vec, -speed * delta * 2000.0))
					"5th":
						translate(Vector2(-speed * delta * 0.15 * global_position.x * mirrorring_vec, speed * delta * 2000.0))
					"6th":
						translate(Vector2(speed * delta * 0.15 * global_position.x * mirrorring_vec, speed * delta * 2000.0))
			
			int(Type.Types.Ebychui_Slychai):
				match dir_node.name:
					"1st":
						translate(Vector2(-speed * delta * -dir_node.global_position.x * mirrorring_vec, speed * delta * 2000.0))
					"2nd":
						translate(Vector2(speed * delta * -dir_node.global_position.x * mirrorring_vec, -speed * delta * 2000.0))
					"3rd":
						translate(Vector2(-speed * delta * -dir_node.global_position.x * mirrorring_vec, -speed * delta * 2000.0))
					"4th":
						translate(Vector2(-speed * delta * -dir_node.global_position.x * mirrorring_vec, speed * delta * 2000.0))
					"5th":
						translate(Vector2(-speed * delta * -dir_node.global_position.x * mirrorring_vec, speed * delta * 2000.0))
					"6th":
						translate(Vector2(speed * delta * -dir_node.global_position.x * mirrorring_vec, speed * delta * 2000.0))
					"8th":
						translate(Vector2(speed * delta * -dir_node.global_position.x * mirrorring_vec, speed * delta * 2000.0))
	else:
		queue_free()
	if not GameManager.is_in_boundary(self):
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("boundary"):
		mirrorring_vec *= -1
	if body.is_in_group("Player"):
		if Stats.i_frames == false:
			Stats.get_hit()


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("boundary"):
		mirrorring_vec *= 1
