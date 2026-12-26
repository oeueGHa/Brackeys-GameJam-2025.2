extends CollisionPolygon2D


func _ready() -> void:
	$Polygon2D.polygon = polygon

func update_pol(polygon_points: PackedVector2Array) -> void:
	polygon = polygon_points
	$Polygon2D.polygon = polygon
