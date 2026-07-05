extends ColorRect

var mat: ShaderMaterial

func _ready():
	mat = material
	get_tree().get_root().connect("size_changed", self, "updateViewportSize")
	updateViewportSize()


func updateViewportSize():
	var size: Vector2 = get_viewport().size
	if mat != null:
		mat.set_shader_param("viewport_size", size)
