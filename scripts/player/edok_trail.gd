extends Area2D


@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D

@export var max_points: int = 350
@export var point_spacing: float = 5.0
@export var trail_thickness: float = 35.0

var player: Node2D
var points: Array = []


func _ready() -> void:
	pass


func _physics_process(_delta: float) -> void:
	update_trail()
	update_collision()


func update_trail() -> void:
	var current_pos: Vector2 = player.global_position
	
	if points.is_empty() or current_pos.distance_to(points[points.size() - 1]) > point_spacing:
		points.append(current_pos)
		if points.size() > max_points:
			points.remove_at(0)


func update_collision() -> void:
	var polygon: PackedVector2Array = PackedVector2Array()
	
	for i: int in points.size(): # right side
		var dir: Vector2 = calculate_direction(i)
		var perpendicular: Vector2 = Vector2(-dir.y, dir.x).normalized()
		polygon.append(points[i] + perpendicular * trail_thickness / 2)
	
	for i: int in range(points.size() - 1, -1, -1): # left side
		var dir: Vector2 = calculate_direction(i)
		var perpendicular: Vector2 = Vector2(-dir.y, dir.x).normalized()
		polygon.append(points[i] - perpendicular * trail_thickness / 2)
	
	collision_polygon_2d.polygon = polygon


func calculate_direction(index: int) -> Vector2:
	if points.size() == 1:
		return Vector2.RIGHT
	
	if index == 0:
		return (points[1] - points[0]).normalized()
	elif index == points.size() - 1:
		return (points[index] - points[index - 1]).normalized()
	else:
		return (points[index + 1] - points[index - 1]).normalized()
