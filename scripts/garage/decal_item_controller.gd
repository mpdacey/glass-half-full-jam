extends Control
class_name DecalItemController

@export var paint_resource: PaintResource
@export var decal_resource: DecalResource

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
