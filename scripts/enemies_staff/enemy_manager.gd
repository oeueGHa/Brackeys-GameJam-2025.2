extends Node


var flavor_enhancer: Resource = load("uid://dhbw7qw01c0f")
var streusel: Resource = load("uid://b7mmcdo27i2me")
var feeder: Resource = load("uid://dypqptcarb2kt")
var dough_kneader: Resource = load("uid://cew6bq235cdyt")
var ebychui_slychai: Resource = load("uid://ckvxddalp31ak")

var simple_bullet: PackedScene = preload("uid://e0nh77esrjik")

var timeline: Array = []
var elapsed_time: float = 0.0
var previous_second: int = 0

var amount_of_flavor_enhancer: int
var amount_of_streusel: int
var amount_of_feeder: int
var amount_of_dough_kneader: int
var amount_of_ebychui_slychai: int

var coords_for_flavor_enhancer: Array
var coords_for_streusel: Array
var coords_for_feeder: Array
var coords_for_dough_kneader: Array
var coords_for_ebychui_slychai: Array


func init(_root_node: Node2D) -> void:
	### tutorial ###
	amount_of_flavor_enhancer = 1 # check this
	coords_for_flavor_enhancer = CoordsDataBase.tutorial_wave_flavor_enhancer # than this
	timeline.append({ "timestamp": 1, "enemy_spawner_1": get_flavor_enhancer(), "enemy_spawner_2": null, "enemy_spawner_3": null}) # than this and after that insulting yourself
	
	### 1st wave ###
	amount_of_flavor_enhancer = 3
	coords_for_flavor_enhancer = CoordsDataBase.wave_1_flavor_enhancer
	timeline.append({ "timestamp": 10, "enemy_spawner_1": get_flavor_enhancer(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	#
	### 2nd wave ###
	amount_of_streusel = 1
	coords_for_streusel = CoordsDataBase.wave_2_streusel
	timeline.append({ "timestamp":  20, "enemy_spawner_1": get_streusel(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	
	### 3rd wave ###
	amount_of_flavor_enhancer = 4
	coords_for_flavor_enhancer = CoordsDataBase.wave_3_flavor_enhancer
	timeline.append({ "timestamp": 25, "enemy_spawner_1": get_flavor_enhancer(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	
	### 4th wave ###
	amount_of_flavor_enhancer = 3
	amount_of_streusel = 1
	coords_for_flavor_enhancer = CoordsDataBase.wave_4_flavor_enhancer
	coords_for_streusel = CoordsDataBase.wave_4_streusel
	timeline.append({ "timestamp": 35, "enemy_spawner_1": get_flavor_enhancer(), "enemy_spawner_2": get_streusel(), "enemy_spawner_3": null})
	
	### 5th wave ###
	amount_of_feeder = 1
	coords_for_feeder = CoordsDataBase.wave_5_feeder
	timeline.append({ "timestamp": 45, "enemy_spawner_1": get_feeder(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	
	#### 6th wave ###
	amount_of_flavor_enhancer = 2
	amount_of_feeder = 1
	coords_for_flavor_enhancer = CoordsDataBase.wave_6_flavor_enhancer
	coords_for_feeder = CoordsDataBase.wave_6_feeder
	timeline.append({ "timestamp": 55, "enemy_spawner_1": get_flavor_enhancer(), "enemy_spawner_2": get_feeder(), "enemy_spawner_3": null})
	
	#### 7th wave ###
	amount_of_flavor_enhancer = 1
	amount_of_streusel = 2
	amount_of_feeder = 1
	coords_for_flavor_enhancer = CoordsDataBase.wave_7_flavor_enhancer
	coords_for_streusel = CoordsDataBase.wave_7_streusel
	coords_for_feeder = CoordsDataBase.wave_7_feeder
	timeline.append({ "timestamp": 65, "enemy_spawner_1": get_flavor_enhancer(), "enemy_spawner_2": get_streusel(), "enemy_spawner_3": get_feeder()})
	
	### 8th wave ###
	amount_of_flavor_enhancer = 1
	amount_of_dough_kneader = 1
	coords_for_flavor_enhancer = CoordsDataBase.wave_8_flavor_enhancer
	coords_for_dough_kneader = CoordsDataBase.wave_8_dough_kneader
	timeline.append({ "timestamp": 70, "enemy_spawner_1": get_dough_kneader(), "enemy_spawner_2":get_flavor_enhancer(), "enemy_spawner_3": null})
	
	### 9th wave ###
	amount_of_dough_kneader = 2
	coords_for_dough_kneader = CoordsDataBase.wave_9_dough_kneader
	timeline.append({ "timestamp": 85, "enemy_spawner_1": get_dough_kneader(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	
	### BOSS WAVE ###
	amount_of_flavor_enhancer = 1
	amount_of_streusel = 1
	amount_of_feeder = 1
	amount_of_ebychui_slychai = 1
	coords_for_flavor_enhancer = CoordsDataBase.BOSS_WAVE_flavor_enhancer
	coords_for_streusel = CoordsDataBase.BOSS_WAVE_streusel
	coords_for_feeder = CoordsDataBase.BOSS_WAVE_feeder
	coords_for_ebychui_slychai = CoordsDataBase.BOSS_WAVE_EBYCHUI_SLYCHAI
	timeline.append({ "timestamp": 100, "enemy_spawner_1": get_ebychui_slychai(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	#timeline.append({ "timestamp": 100, "enemy_spawner_1": get_flavor_enhancer(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	#timeline.append({ "timestamp":  999, "enemy_spawner_1": get_streusel(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	#timeline.append({ "timestamp": 999, "enemy_spawner_1": get_feeder(), "enemy_spawner_2": null, "enemy_spawner_3": null})
	


func process(root_node: Node2D, delta: float) -> void:
	elapsed_time += delta
	if elapsed_time - previous_second > 1.0:
		previous_second += 1
		for event: Dictionary in timeline:
			if GameManager.instant_enemy_spawn and GameManager.enemy_counter == 0 and not event.has("processed"):
				GameManager.instant_enemy_spawn = false
				process_wave(root_node, event.enemy_spawner_1, event.enemy_spawner_2, event.enemy_spawner_3)
				event.processed = true
			if event.timestamp <= elapsed_time and not event.has("processed"):
				process_wave(root_node, event.enemy_spawner_1, event.enemy_spawner_2, event.enemy_spawner_3)
				event.processed = true


@warning_ignore("untyped_declaration")
func process_wave(node: Node2D, enemy_spawner_1, enemy_spawner_2, enemy_spawner_3):
	for item: Dictionary in enemy_spawner_1:
		var enemy: Area2D = item.enemy.enemy_scene.instantiate()
		enemy.init(node,  item.spawn, item.timeline, item.coords) #Spawning enemy unit
		node.add_child(enemy)
	if not enemy_spawner_2 == null:
		for jtem: Dictionary in enemy_spawner_2:
			var enemy: Area2D = jtem.enemy.enemy_scene.instantiate()
			enemy.init(node,  jtem.spawn, jtem.timeline, jtem.coords) #Spawning enemy unit
			node.add_child(enemy)
	if not enemy_spawner_3 == null:
		for ktem: Dictionary in enemy_spawner_3:
			var enemy: Area2D = ktem.enemy.enemy_scene.instantiate()
			enemy.init(node,  ktem.spawn, ktem.timeline, ktem.coords) #Spawning enemy unit
			node.add_child(enemy)


func get_flavor_enhancer() -> Array:
	var wave: Array = []
	for i: int in amount_of_flavor_enhancer:
		wave.append({
			"enemy": flavor_enhancer,
			"spawn": {
				"target": GameManager.player,
				"camera_catcher": GameManager.camera,
				"animation":  i % 2 == 0,
			},
			"timeline": get_flavor_enhancer_timeline(),
			"coords":  coords_for_flavor_enhancer[i],
		})
	return wave


func get_flavor_enhancer_timeline() -> Array:
	var events: Array = []
	for i: int in 999:
		events.append({
				"timestamp": (i + 1) * 1,
				"fire": {
					"shot": simple_bullet,
				}
			}
		)
	return events


func get_streusel() -> Array:
	var wave: Array = []
	for i: int in amount_of_streusel:
		wave.append({
			"enemy": streusel,
			"spawn": {
				"camera_catcher": GameManager.camera
			},
			"timeline": get_streusel_timeline(),
			"coords": coords_for_streusel[i]
		})
	return wave


func get_streusel_timeline() -> Array:
	var events: Array = []
	for i: int in 999:
		events.append({
				"timestamp": (i + 1) * 1,
				"fire": {
					"shot": simple_bullet,
				}
			}
		)
	return events


func get_feeder() -> Array:
	var wave: Array = []
	for i: int in amount_of_feeder:
		wave.append({
			"enemy": feeder,
			"spawn": {
				"camera_catcher": GameManager.camera,
			},
			"timeline": get_feeder_timeline(),
			"coords": coords_for_feeder[i]
		})
	return wave


func get_feeder_timeline() -> Array:
	var events: Array = []
	for i: int in 999:
		events.append({
				"timestamp": (i + 1) * 1,
				"fire": {
					"shot": simple_bullet,
				}
			}
		)
	return events


func get_dough_kneader() -> Array:
	var wave: Array = []
	for i: int in amount_of_dough_kneader:
		wave.append({
			"enemy": dough_kneader,
			"spawn": {
				"camera_catcher": GameManager.camera,
			},
			"timeline": get_dough_kneader_timeline(),
			"coords": coords_for_dough_kneader[i]
		})
	return wave


func get_dough_kneader_timeline() -> Array:
	var events: Array = []
	for i: int in 999:
		events.append({
				"timestamp": i * 1,
				"fire": {
					"shot": simple_bullet,
				}
			}
		)
	return events


func get_ebychui_slychai() -> Array:
	var wave: Array = []
	for i: int in amount_of_ebychui_slychai:
		wave.append({
			"enemy": ebychui_slychai,
			"spawn": {
				"camera_catcher": GameManager.camera,
			},
			"timeline": get_ebychui_slychai_timeline(),
			"coords": coords_for_ebychui_slychai[i]
		})
	return wave


func get_ebychui_slychai_timeline() -> Array:
	var events: Array = []
	for i: int in 999:
		events.append({
				"timestamp": i * 1,
				"fire": {
					"shot": simple_bullet,
				}
			}
		)
	return events
