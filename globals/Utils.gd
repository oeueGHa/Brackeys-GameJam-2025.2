extends Node


func random_with_step_float(min_val: float, max_val: float, step: float) -> float:
	var random_value: float = randf_range(min_val, max_val)
	return snapped(random_value, step)
