extends Spatial



func _ready():
	rotation.y = rand_range( - 1.2, - 1)
	$Ghost / Timer.start(rand_range(9, 13))

func move() -> void :
	$Ghost / Tween.interpolate_property(self, "rotation:y", rotation.y, rand_range( - 1.2, - 1), rand_range(7, 8), Tween.TRANS_BACK, Tween.EASE_IN_OUT)
	$Ghost / Tween.start()

func _on_Timer_timeout():
	move()
	$Ghost / Timer.start(rand_range(9, 13))
