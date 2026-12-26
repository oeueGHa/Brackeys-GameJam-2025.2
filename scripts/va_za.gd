extends Node2D


const AMOUNT_OF_QUADRANTS_TO_DELETE: int = 96 # НЕ ТРОГАЙ, СУКА, ОПТИМИЗАЦИОННЫЙ ПИЗДАВОРОТ. ДЕФОЛТ ВАЛЮЧ = 96
# AMOUNT_OF_QUADRANTS_TO_DELETE должно быть == dynamic_quadrant_grid_size.x * dynamic_quadrant_grid_size.y
const DIFFERENCE_IN_POSITIONS_OF_CAMERA: int = 400 # ДЕФОЛТ ВАЛЮЧ = 400
const QUAD_SPAWNING_CONTER_MULTIPLYER: float = 0.01

@export var quadrant_size: int = 100
@export var carve_radius: int = 40
@export var dynamic_quadrant_grid_size: Vector2 = Vector2(8, 16) # НЕ ТРОГАЙ, СУКА, ОПТИМИЗАЦИОННЫЙ ПИЗДАВОРОТ. ДЕФОЛТ ВАЛЮЧИ = Vector2(8, 16)  

var Quadrant: PackedScene = preload("uid://bxkw6vjotmy03")

@onready var Lord_of_Greatest_Number: Node2D = $"Camera2D/LORD OF GREATEST NUMBER"
@onready var edok_controller: CharacterBody2D = $Edok_controller
@onready var edok_trail: Area2D = $edok_trail
@onready var camera_2d: Camera2D = $Camera2D

var captured_cam_pos_y: float
var quad_counter: float = 1.0
var cur_lvl: Node
var level_loaded: bool = false
var lambs_ready: bool = false


func _ready() -> void:
	Stats.init(self)
	edok_trail.player = edok_controller
	camera_2d.player = edok_controller
	captured_cam_pos_y = camera_2d.position.y
	GameManager.set_player(edok_controller)
	GameManager.set_camera(camera_2d)
	_add_quads()
	lambs_ready = true # bool делает так, что теперь полигончики удаляются


func _process(delta: float) -> void:
	GameManager.set_boundary(
		$Camera2D/Boundaries/Left.global_position.x,
		$Camera2D/Boundaries/Right.global_position.x,
		$Camera2D/Boundaries/Up.global_position.y,
		$Camera2D/Boundaries/Down.global_position.y
	)
	
	"""
	Erase quads, which collide with player's trail collision
	"""
	var four_quadrants: Array = _get_affected_quadrants(edok_controller.position)
	for quadrant: Node2D in four_quadrants:
		quadrant.carve(edok_trail.get_child(0).polygon)
	
	"""
	Определяет позицию спавна полигонов при перемещении камеры
	"""
	if camera_2d.position.y - captured_cam_pos_y >= DIFFERENCE_IN_POSITIONS_OF_CAMERA:
		quad_counter = Lord_of_Greatest_Number.global_position.y * QUAD_SPAWNING_CONTER_MULTIPLYER
		captured_cam_pos_y = camera_2d.position.y
		_add_quads()
		_score_counting() # отвечает за комбо, вне оператора if ломается
	
	"""
	Enemies/Lvl loading
	"""
	if level_loaded:
		cur_lvl.process(self, delta)
	elif not level_loaded:
		_load_level("uid://cagljo0gtlx5s")
	
	"""
	Game Over if time ended
	"""
	if Stats.time <= 0:
		get_tree().change_scene_to_file("res://scenes/lose_screen.tscn")


func _load_level(level: String) -> void:
	cur_lvl = load(level).new()
	cur_lvl.init(self)
	level_loaded = true


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		Engine.time_scale = 5.0
	elif event.is_action_released("ui_accept"):
		Engine.time_scale = 1.0


func _score_counting() -> void:
	if Stats.comboembo == true:
		Stats.combo_multiplyer += 1
	if Stats.comboembo == false:
		Stats.combo_multiplyer = 1


func _add_quads() -> void:
	var lambs_for_slaughter: Array = $QuadrantStorage.get_children()
	for j: float in range(quad_counter, dynamic_quadrant_grid_size.y + quad_counter):
		for i: float in dynamic_quadrant_grid_size.x:
			if i < 2:
				continue
			var dynamic_quadrant: Node2D = Quadrant.instantiate()
			dynamic_quadrant.default_quadrant_polygon = [
				Vector2(quadrant_size*i, quadrant_size*j),
				Vector2(quadrant_size*(i+1), quadrant_size*j),
				Vector2(quadrant_size*(i+1), quadrant_size*(j+1)),
				Vector2(quadrant_size*i, quadrant_size*(j+1))
			]
			$QuadrantStorage.add_child(dynamic_quadrant)
		
	##for child in lambs_for_slaughter:
		##child.queue_free()
	if lambs_ready:
			if lambs_for_slaughter.size() >= 384: # пиздец важная хуйня должно делиться без остатка на AMOUNT_OF_QUADRANTS_TO_DELETE, или жопа полная - полигоны начнут накапливаться...
				for child: int in range(lambs_for_slaughter.size() - AMOUNT_OF_QUADRANTS_TO_DELETE, lambs_for_slaughter.size()):
					lambs_for_slaughter[-child].queue_free()
	##print(lambs_for_slaughter.size())

# Erasing created/spawned polygons by choosen collider-polygon
func _get_affected_quadrants(pos: Vector2) -> Array:
	"""
	Returns array of Quadrants that are affected by
	the carving. Not the best function: sometimes it
	returns some quadrants that are not affected
	"""
	var affected_quadrants: Array = []
	var half_diag: float = sqrt(2)*quadrant_size/2
	for quadrant: Node2D in $QuadrantStorage.get_children():
		var quadrant_top_left: Vector2 = quadrant.default_quadrant_polygon[0]
		var quadrant_center: Vector2 = quadrant_top_left + Vector2(quadrant_size, quadrant_size)/2
		if quadrant_center.distance_to(pos) <= carve_radius + half_diag:
			affected_quadrants.push_back(quadrant)
	return affected_quadrants


func _on_weapon_fired(enemy: Area2D, event: Dictionary) -> void:
	GameManager.fire_enemy_weapon(self, enemy, event)


func _na_etom_vse() -> void:
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/lose_screen.tscn")


@warning_ignore("confusable_identifier")
func _on_ебанное_комбо() -> void:
	Stats.comboembo = true
	var combo_time: float = 2.5
	await get_tree().create_timer(5.5 + combo_time).timeout
	Stats.comboembo = false
