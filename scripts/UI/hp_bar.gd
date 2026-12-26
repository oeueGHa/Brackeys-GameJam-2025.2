extends Node2D


var heart: PackedScene = preload("res://scenes/UI/heart.tscn")


func _ready() -> void:
	for i: int in 3:
		var player_heart: Sprite2D = heart.instantiate()
		add_child(player_heart)
	self.get_children()[0].position = Vector2(-26, -110)
	self.get_children()[1].position = Vector2(-2, 130)
	self.get_children()[2].position = Vector2(-26, 410)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Stats.HP <= 3:
		if Stats.HP > 0:
			if Stats.hp_became_less:
				Stats.hp_became_less = false
				if get_child_count() > 0:
					get_children().pop_back().free()
