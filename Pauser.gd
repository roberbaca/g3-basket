extends Node








func _ready():
	pass



func _process(delta):
	if OS.is_window_focused():
		get_tree().paused = false
	else:
		get_tree().paused = true
