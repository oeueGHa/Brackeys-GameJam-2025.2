extends Node


signal na_etom_vse

var HP: int = 3
var Score: int = 0
var comboembo: bool = false
var combo_multiplyer: int = 1
var i_frames: bool = false
var hp_became_less: bool = false
var time: float = 180

var best_time: float = 0.0
@warning_ignore("narrowing_conversion")
var best_Score: int = 0.0

# Game Over signal
func init(root_node: Node2D) -> void:
	connect("na_etom_vse", Callable(root_node, "_na_etom_vse"))


func get_hit() -> void:
	HP -= 1
	i_frames = true
	hp_became_less = true
	if HP == 0:
		na_etom_vse.emit()
