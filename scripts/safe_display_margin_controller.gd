extends MarginContainer
class_name SafeDisplayMarginController

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	if not (OS.has_feature("android") or OS.has_feature("ios")):
		return
	
	await get_tree().process_frame
	
	_apply_safe_margins()
	get_viewport().size_changed.connect(_apply_safe_margins)

func _apply_safe_margins() -> void:
	var safe_area : Rect2i = DisplayServer.get_display_safe_area()
	var actual_area := DisplayServer.screen_get_size()
	
	begin_bulk_theme_override()
	add_theme_constant_override("margin_top", safe_area.position.y)
	add_theme_constant_override("margin_left", safe_area.position.x)
	add_theme_constant_override("margin_bottom", actual_area.y - safe_area.end.y)
	add_theme_constant_override("margin_right", actual_area.x - safe_area.end.x)
	end_bulk_theme_override()
