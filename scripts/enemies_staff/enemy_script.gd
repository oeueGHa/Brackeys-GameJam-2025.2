extends Area2D


signal ебанное_комбо

@export var type: Type.Types
@export var hit_points: int
@export var destination: float
@export var duration: float = 1.0


var lifecycle: Lifecycle = Lifecycle.new()
var guns: Array = []
var play_anim: bool = false 
var anim_played: bool = false


func init(root_node: Node2D, spawn: Dictionary, timeline: Array, coords: Vector2) -> void:
	for node: Node in get_children():
		if node.name == "Guns":
			guns = node.get_children()
	lifecycle.init(root_node, self, spawn, timeline, coords)
	if not type == Type.Types.Ebychui_Slychai:
		call_deferred("_on_хуесос_готов") # важная хуйня, считает врагов, влияет на рейтинг очков!
	_animation_match()
	connect("ебанное_комбо", Callable(root_node, "_on_ебанное_комбо"))


func _process(delta: float) -> void:
	lifecycle.process(self, delta)
	
	if type == Type.Types.Ebychui_Slychai:
		$Surarounds/Surrounding1.play()
		await get_tree().create_timer(1.0).timeout
		if $AudioStreamPlayer2D.playing == false:
			$AudioStreamPlayer2D.play()
		$Surarounds/Surrounding2.frame += 1
		$Surarounds/Surrounding3.frame += 1
		await get_tree().create_timer(0.5).timeout
		$AudioStreamPlayer2D.stop()
		await get_tree().create_timer(1.0).timeout
	$AnimatedSprite2D.play("default")
	
	if play_anim:
		pass


func _animation_match() -> void:
	if not anim_played:
		#$AnimationPlayer.play("ringing")
		$AnimationPlayer.play("fade_on")
		if type == Type.Types.Feeder:
			await $AnimationPlayer.animation_finished 
			$AnimationPlayer.play("rotation")
		if type == Type.Types.Ebychui_Slychai:
			await $AnimationPlayer.animation_finished 
			$AnimationPlayer.play("ringing")
		anim_played = true


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("biscuit_trail"):
		hit_points -= 1
		if hit_points > 0:
			$CollisionShape2D.set_deferred("disabled", true)
			await get_tree().create_timer(2.0).timeout
			$CollisionShape2D.set_deferred("disabled", false)
		elif hit_points == 0:
			if type == Type.Types.Ebychui_Slychai:
				await get_tree().create_timer(0.5).timeout
				get_tree().change_scene_to_file("res://scenes/win_screen.tscn")
			else:
				queue_free()
			GameManager.enemy_counter -= 1
		if not type == Type.Types.Ebychui_Slychai:
			ебанное_комбо.emit()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if Stats.i_frames == false:
			Stats.get_hit()


@warning_ignore("confusable_identifier")
func _on_хуесос_готов() -> void:
	if is_inside_tree() and not self.is_in_group("Boss"):
		GameManager.enemy_counter += 1
		GameManager.instant_enemy_spawn = true
