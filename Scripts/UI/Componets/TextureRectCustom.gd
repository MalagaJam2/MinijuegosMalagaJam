@tool
extends TextureRect

func _ready() -> void:
	resized.connect(_update_rect_size)
	_update_rect_size()

func _update_rect_size() -> void:
	if material is ShaderMaterial:
		material.set_shader_parameter("rect_size", size)
