@tool
extends Control
class_name DecalItemController

@export var paint_resource: PaintResource :
	set(value):
		paint_resource = value
		decal_texture_rect.set_instance_shader_parameter(
			PaintCanController.PAINT_UV_OFFSET_KEY,
			paint_resource.shader_uv_offset
		)

@export var decal_resource: DecalResource :
	set(value):
		decal_resource = value
		decal_texture_rect.texture = decal_resource.preview_image

@export var sets_decal_paint: bool

@export_group("References")
@export var decal_texture_rect: TextureRect
@export var selected_check_rect: TextureRect

func _on_decal_design_applied(applied_design: StringName) -> void:
	if sets_decal_paint:
		return
	
	selected_check_rect.visible = applied_design == decal_resource.decal_name

func _on_decal_paint_applied(applied_paint: StringName) -> void:
	if not sets_decal_paint:
		return
	
	selected_check_rect.visible = applied_paint == paint_resource.paint_name
