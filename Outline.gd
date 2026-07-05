extends MeshInstance

var cam: Camera
export var baseMod: float = 1.003


func _ready():
	cam = get_tree().root.get_node("Game/Spatial2/Camera")


func _process(delta):
	scale = Vector3.ONE * baseMod + (Vector3.ONE * global_translation.distance_to(cam.global_translation) * cam.fov * 0.00027)
