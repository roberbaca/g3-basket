extends StaticBody








func _ready():
	pass



func _process(delta):
	if $FireParticles2.emitting:
		$Burst.unit_db = rand_range( - 11.1, - 11)
		


		
		var tangacc = rand_range( - 0.2, 0.2)
		$FireParticles2.set("tangential_accel", tangacc)
		$FireParticles3.translation.y = rand_range(0.9, 5)
		if $FireParticles3.translation.y > 3 and randf() > 0.5:
			$FireParticles3.translation.y = rand_range(0.9, 3)
			
func start(length: float) -> void :
	
	$Burst.play()
	$Burst.seek(randf())
	$Burst.unit_db = - 11
	$OmniLight.visible = true
	$Tween.remove_all()
	$Tween.interpolate_property($OmniLight, "light_energy", $OmniLight.light_energy, 16, 0.03)
	$Tween.start()

	$FireParticles2.emitting = true
	$FireParticles3.emitting = true
	$Timer.start(length)
	$Timer2.start(length + 0.5)


func _on_Timer_timeout():
	
	$Burst.stop()
	$FireParticles2.emitting = false
	$FireParticles3.emitting = false
	$Smoke2Particles.emitting = true
	$Tween.remove_all()
	$Tween.interpolate_property($OmniLight, "light_energy", $OmniLight.light_energy, 0, 0.2)
	$Tween.start()


func _on_Timer2_timeout():
	
	$Smoke2Particles.emitting = false
	$OmniLight.visible = false
