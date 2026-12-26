extends Area2D


@export var tier: String

var start_count: bool = false


func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if start_count:
		match tier:
			"First":
				Stats.Score += 20 * Stats.combo_multiplyer
			"Second":
				Stats.Score += 10 * Stats.combo_multiplyer
			"Third":
				Stats.Score += 5 * Stats.combo_multiplyer
			"Forth":
				Stats.Score += 2 * Stats.combo_multiplyer
			"Fifth":
				Stats.Score += 1 * Stats.combo_multiplyer


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		start_count = true


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		start_count = false
