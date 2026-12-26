extends CharacterBody2D


@export var i_frame_time: float = 2.5

const SYNC_TO_CAM_SPEED: float = 100.0
const BOOST: float = 575.0
const SPEED: float = 300.0
const FOCUS: float = 100.0

var input_dir: Vector2

var active_mode: String = "normal"


func _physics_process(delta: float) -> void:
	_input_reg(delta)
	_i_frame_check()


func _input_reg(delta: float) -> void:
	global_position.y += delta * SYNC_TO_CAM_SPEED
	input_dir = Input.get_vector("Right", "Left", "Down", "Up")
	if input_dir:
		$AnimatedSprite2D.play("default")
		$Crumbs.emitting = true
		$Crumbs2.emitting = true
		if $AudioStreamPlayer2D.playing == false:
			$AudioStreamPlayer2D.play()
		velocity.x = input_dir.x * SPEED 
		velocity.y = input_dir.y * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	if not input_dir:
		$AnimatedSprite2D.stop()
		$Crumbs.emitting = false
		$Crumbs2.emitting = false
	if input_dir == Vector2.LEFT:
		rotation = 190
	if input_dir == Vector2.RIGHT:
		rotation = 30
	if input_dir == Vector2.DOWN:
		rotation = 75.5
	if input_dir == Vector2.UP:
		rotation = -15.5
	
	if not Input.is_action_pressed("Focus") and not Input.is_action_pressed("Boost"):
		active_mode = "normal"
	elif Input.is_action_pressed("Boost") and not Input.is_action_pressed("Focus"):
		active_mode = "boost"
	elif Input.is_action_pressed("Focus") and not Input.is_action_pressed("Boost"):
		active_mode = "focus"
	
	match active_mode:
		"focus":
			velocity.x = input_dir.x * FOCUS
			velocity.y = input_dir.y * FOCUS
		"boost":
			velocity.x = input_dir.x * BOOST
			velocity.y = input_dir.y * BOOST
		"normal":
			velocity.x = input_dir.x * SPEED
			velocity.y = input_dir.y * SPEED
	
	move_and_slide()


func _i_frame_check() -> void:
	if Stats.HP > 0:
		if Stats.i_frames == true:
			$AnimationPlayer.play("invincibility")
			await get_tree().create_timer(i_frame_time).timeout
			Stats.i_frames = false
