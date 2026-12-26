extends RichTextLabel


var time: float #time in secs

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	@warning_ignore("integer_division")
	var minutes: int = int(Stats.time) / 60
	var seconds: int = int(Stats.time) % 60
	#var hundredths = int((time - int(time)) * 100)
	Stats.time -= delta
	text = "  TIME: " + "\n" + "\n" + "  %02d:%02d" % [minutes, seconds]
	
