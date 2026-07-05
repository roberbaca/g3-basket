extends Spatial








func _ready():
	for c in get_children():
		if not (c is Timer):
			c.play()
			print(c)




