extends Spatial

var number: int = 0
var isFlipping: bool = false
export var isSingles: bool = false
signal flipCompleted
var textureScale: int = 2


func _ready():
	updateNumbers()
	connect("flipCompleted", get_parent(), "doFlipEnd")

func flip(fast: bool = false) -> void :
	$Flip.play()
	$Flip.pitch_scale = rand_range(0.98, 1.02)
	$Flip.unit_db = rand_range( - 16, - 15)
	updateNumbers()
	$Tween.reset($flip1, "rotation_degrees:x")
	$flip0.translation.z = 0
	var zeroer: int = 0
	if number == 9:
		zeroer = - 10
	$flip0 / flipup.region_rect = Rect2(8 * textureScale * (number + 1 + zeroer), 0, 6 * textureScale, 5 * textureScale)
	
	$flip1 / flipup2.region_rect = Rect2(8 * textureScale * (number + 1 + zeroer), 5 * textureScale, 6 * textureScale, 5 * textureScale)
	isFlipping = true
	number += 1
	if number > 9:
		number = 0
	if fast:
		$Tween.interpolate_property($flip1, "rotation_degrees:x", $flip1.rotation_degrees.x, 180, 0.05)
		$Tween.interpolate_property($flip1, "translation:y", $flip1.translation.z, - 0.001, 0.05)
		$Tween.interpolate_property($flip2, "translation:z", $flip2.translation.z, - 0.1, 0.05)
		$Tween.interpolate_property($flip2, "translation:y", $flip2.translation.y, - 0.1, 0.05)
	else:
		$Tween.interpolate_property($flip1, "rotation_degrees:x", $flip1.rotation_degrees.x, 180, 0.9, Tween.TRANS_BOUNCE, Tween.EASE_OUT)
		$Tween.interpolate_property($flip1, "translation:y", $flip1.translation.z, - 0.001, 0.9)
		$Tween.interpolate_property($flip2, "translation:z", $flip2.translation.z, - 0.1, 0.3)
		$Tween.interpolate_property($flip2, "translation:y", $flip2.translation.y, - 0.1, 0.3)
	$Tween.start()
	
	
func updateNumbers() -> void :
	$flip0.translation.z = - 0.005
	$flip2.translation.z = - 0.001
	$flip2.translation.y = 0
	$flip1 / flipup.region_rect = Rect2(8 * textureScale * (number), 0, 6 * textureScale, 5 * textureScale)
	$flip2 / flipdown.region_rect = Rect2(8 * textureScale * (number), 5 * textureScale, 6 * textureScale, 5 * textureScale)


func _on_Tween_tween_all_completed():
	isFlipping = false
	
	emit_signal("flipCompleted")
	
	$flip1.rotation_degrees.x = 0
	updateNumbers()


func _on_Timer_timeout():
	pass
