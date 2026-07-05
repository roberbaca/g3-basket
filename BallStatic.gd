extends Spatial


func _ready():
	pass


func _process(delta):
	look_at($"../../Camera".global_translation, Vector3.UP)


