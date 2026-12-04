extends Node3D
class_name CameraTilter

@export var degree_to_pixels_ratio : float = 0.0

func _ready() -> void:
	var safe_area : Rect2i = DisplayServer.get_display_safe_area()
	var actual_area := DisplayServer.screen_get_size()
	
	var top_difference := safe_area.position.y
	var bottom_difference := actual_area.y - safe_area.end.y
	
	if degree_to_pixels_ratio == 0:
		return
	
	var total_difference := top_difference - bottom_difference
	var degrees_to_rotation : float = float(total_difference) / degree_to_pixels_ratio
	var radians_to_rotation : float = deg_to_rad(degrees_to_rotation)
	rotate(Vector3.BACK, radians_to_rotation)
