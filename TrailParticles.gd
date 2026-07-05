extends CPUParticles








func _ready():
	pass



func _process(delta):
	
	var camera_position = get_viewport().get_camera().global_transform.origin
	get("mesh").material.set_shader_param("camera_position", camera_position)
