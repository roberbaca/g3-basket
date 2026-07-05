extends Label


func _ready():
	pass

func _process(delta):
	set_text("FPS: %d" % Engine.get_frames_per_second())
