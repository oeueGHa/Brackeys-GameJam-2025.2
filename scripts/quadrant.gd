extends Node2D


var default_quadrant_polygon: Array = []
@onready var static_body: StaticBody2D = $StaticBody2D
@onready var Pol_Pot: PackedScene = preload("uid://cfkgtj8a2n575")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	"""
	Initiates the default (square) ColPol
	"""
	static_body.add_child(_new_colpol(default_quadrant_polygon))


func carve(clipping_polygon: PackedVector2Array) -> void:
	"""
	Carves the clipping_polygon away from the quadrant
	"""
	for colpol: CollisionPolygon2D in static_body.get_children():
		var clipped_polygons: Array = Geometry2D.clip_polygons(colpol.polygon, clipping_polygon)
		var n_clipped_polygons: int = len(clipped_polygons)
		match n_clipped_polygons:
			0:
				# clipping_polygon completely overlaps colpol
				colpol.free()
			_:
				colpol.update_pol(clipped_polygons[0])
				for i: int in range(n_clipped_polygons-1):
					static_body.add_child(_new_colpol(clipped_polygons[i+1]))


func _new_colpol(polygon: Array) -> CollisionPolygon2D:
	"""
	Returns ColPol instance
	with assigned polygon
	"""
	var colpol: CollisionPolygon2D = Pol_Pot.instantiate()
	colpol.polygon = polygon
	return colpol
