extends Label

func _ready() -> void:
	text = ProjectSettings.get_setting("application/config/version", "")
	await get_tree().process_frame
	set_instance_shader_parameter("rect_size", size)
