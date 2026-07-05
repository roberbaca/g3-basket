extends MeshInstance

var material
var noiseTex
var offsetx: float = 0
var mod: float = 1

func _ready():

	if name == "Clouds2":
		mod = 3
		

func _process(delta):
	material = self.get_surface_material(0)

	if not noiseTex:
		if material is SpatialMaterial:
			noiseTex = material.albedo_texture
	else:
		offsetx += 0.01 * delta * mod
		noiseTex.noise_offset = Vector2(offsetx, 1)

