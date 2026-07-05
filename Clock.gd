extends Spatial

var origPos: Vector3
var origRot: Vector3
export var order: int = 0


func _ready():
	origPos = translation
	origRot = rotation

func nudge() -> void :
	$Tween.remove_all()
	var time: float = 0.1
	var amount: float = 0.003 * (order + 0.1)
	var amount2: float = rand_range( - 0.05, 0.05)
	$Tween.interpolate_property(self, "translation:z", translation.z, origPos.z - amount, time, Tween.TRANS_BACK, Tween.EASE_IN)
	$Tween.interpolate_property(self, "rotation:x", rotation.x, origRot.x + amount2, time, Tween.TRANS_BACK, Tween.EASE_IN)
	$Tween.interpolate_property(self, "rotation:y", rotation.y, origRot.y + amount2, time, Tween.TRANS_BACK, Tween.EASE_IN)
	$Tween.interpolate_property(self, "rotation:z", rotation.z, origRot.z + amount2, time, Tween.TRANS_BACK, Tween.EASE_OUT)
	$Tween.start()
	
func nudgeBack() -> void :
	$Tween.remove_all()
	var time: float = 0.1 * (order + 0.1)
	var amount: float = 0.002 * (order + 0.1)
	$Tween.interpolate_property(self, "translation:z", translation.z, origPos.z + amount, time, Tween.TRANS_SINE, Tween.EASE_OUT)
	$Tween.interpolate_property(self, "rotation:x", rotation.x, origRot.x, time, Tween.TRANS_BACK, Tween.EASE_IN)
	$Tween.interpolate_property(self, "rotation:y", rotation.y, origRot.y, time, Tween.TRANS_BACK, Tween.EASE_IN)
	$Tween.interpolate_property(self, "rotation:z", rotation.z, origRot.z, time, Tween.TRANS_SINE, Tween.EASE_OUT)
	$Tween.start()
	yield($Tween, "tween_all_completed")
	time = 0.1 * (order + 0.1)
	$Tween.interpolate_property(self, "translation:z", translation.z, origPos.z, time, Tween.TRANS_SINE, Tween.EASE_OUT)
	$Tween.start()
	

func _physics_process(delta):
	if not visible:
		return
	var time = Time.get_datetime_dict_from_system()
	
	
	$Hours.rotation_degrees.y = - time["hour"] * 30 - (time["minute"] * 6) / 15
	$Minutes.rotation_degrees.y = - time["minute"] * 6
	$Seconds.rotation_degrees.y = - time["second"] * 6
	
