extends RigidBody

var spawner: Node
var groundTouched: int = 0
var velSqr: float
var netSoundPlayed: bool = false
var volMod: float = 0
var hasScored: bool = false
var hasMissed: bool = false
var canScore: bool = false
var impactForce: float
var game: Node
var active: bool = true
var hasHitWall: bool = false
var hasHitRim: bool = false
var wallSoundsPlayed: int = 0
var isPink: bool = false
var impactSoundsBeforeGround: int = 0


func _ready():
	game = get_tree().root.get_node("Game")
	
	
	
	
	game.get_node("Spatial2/Spawner/BallStatic").visible = false
	

func chooseColor(isBallPink: bool = false) -> void :
	isPink = isBallPink
	if isPink:
		$MeshInstance.queue_free()
	else:
		$MeshInstancePink.queue_free()
	
func _integrate_forces(state):
	if groundTouched < 15:
		var limit: float = 0.5
		velSqr = state.linear_velocity.length_squared()
		if true:
			
			if state.get_contact_count() > 0:

				for c in state.get_contact_count():
					var collider = state.get_contact_collider_object(c)
					var colliderName = collider.name
					
					
					if (colliderName == "Basket" or colliderName == "hoop" or colliderName == "Ground" or collider.is_in_group("Ball") or colliderName == "DisplayHolder"):
						if colliderName == "Basket":
							hasHitRim = true
						if colliderName == "hoop":
							hasHitWall = true
						
						impactForce = max(abs(state.get_contact_impulse(c)), impactForce)
						
						
						
						doCollisionHit(state.get_contact_collider_object(c))
						
						
						if groundTouched == 0 and impactForce > 0.1:
							
							var contactPoint = state.get_contact_collider_position(c)
							if not $CPUParticles.emitting and not hasHitRim and game.lightsOn:
								$CPUParticles.global_translation = contactPoint
								$CPUParticles.emitting = true
								$CPUParticles.initial_velocity += impactForce * 0.015
							$Timer.start(impactForce * 0.001)
							if game.lightsOn:
								$TrailParticles.global_translation = contactPoint
								$TrailParticles.emitting = true
							
							
						if colliderName == "Ground":
							groundTouched += 1
							impactForce = 0
					else:
						pass
							
					break


func _physics_process(delta):
	if not sleeping:
		var floorHeight: float = game.get_node("Ground/Plane").global_translation.y
		if get_node_or_null("Reflection"):
			var mesh: MeshInstance
			if isPink:
				mesh = $MeshInstancePink
			else:
				mesh = $MeshInstance
			$Reflection.global_rotation = mesh.global_rotation
			$Reflection.global_rotation.z = - $Reflection.global_rotation.z
			$Reflection.global_translation = global_translation
			$Reflection.global_translation.y = game.get_node("Ground/Plane").global_translation.y - (mesh.global_translation.y - floorHeight)
		
		
		
		
		if volMod > 0:
			volMod -= 1 * delta
		if volMod < 0:
			volMod = 0
			
	
	
	
	

func _on_Timer_timeout():
	$CPUParticles.emitting = false


func _on_Ball_body_exited(body):
	if not netSoundPlayed and hasScored:
		if body.is_in_group("net") and not $Net1.playing and not $Net2.playing:
			netSoundPlayed = true
			var netSound: AudioStreamPlayer3D
	
	
	
	
			if velSqr > 2.5:
				netSound = $Net1


				
				netSound.play()
				netSound.pitch_scale = clamp(1.05 + velSqr * 0.1, 0.95, 1.05)
				netSound.unit_db = clamp( - 10 + velSqr * 0.2, - 10, 0) - 20




func doCollisionHit(body):
	if groundTouched < 15:
		
		if body.name == "Ground":
			groundTouched += 1
		if groundTouched > 0 or (impactSoundsBeforeGround < 6 and groundTouched == 0):
			
			if body.get_parent().name != "Knots":
				getHit()
				if impactForce > 1:
					
					var ballSound: AudioStreamPlayer3D
					impactSoundsBeforeGround += 1

					if impactForce > 40:
						var randSound: int = round(rand_range(1, 3))

						match randSound:
							1:
								ballSound = $BallBig1
							2:
								ballSound = $BallBig2
							3:
								ballSound = $BallBig3
						
					elif impactForce > 10:
						var randSound: int = round(rand_range(1, 3))

						match randSound:
							1:
								ballSound = $BallSmall1
							2:
								ballSound = $BallSmall2
							3:
								ballSound = $BallSmall3

					else:
						ballSound = $BallTiny

					
					if not $BallSoundTimer.time_left > 0:
						ballSound.play()
					$BallSoundTimer.start(0.2)
					ballSound.unit_db = min(impactForce * 0.2 - 25 * volMod, 0) - 6

					ballSound.pitch_scale = max(0.1, 1 - impactForce * 0.001)
					
					ballSound.seek(clamp(0.1 - impactForce * 0.0015, 0, 0.04))
					
					volMod = 1
					
					if groundTouched == 0 and randf() > 0.5 and impactForce > 60:
						var squeakSound: AudioStreamPlayer3D
						var randSound: int = round(rand_range(1, 4))
						match randSound:
							1:
								squeakSound = $Squeak1
							2:
								squeakSound = $Squeak2
							3:
								squeakSound = $Squeak3
							4:
								squeakSound = $Squeak4
						squeakSound.play()
						
						squeakSound.pitch_scale = max(0.2, 1 - impactForce * 0.001) - rand_range(0, 0.05)
						squeakSound.seek(clamp(0.2 - impactForce * 0.002, 0, 0.2))
						squeakSound.unit_db = min(impactForce * 0.1 - 25 * volMod, 0) - 1
					
					if body.name == "hoop":
						
						ballSound.pitch_scale += 0.1
						ballSound.unit_db -= 14
						$Board1.play()
						$Board1.unit_db = min( - 5 + impactForce * 0.2 - 25 * volMod, - 5) - 4
						
						$Board1.pitch_scale = max(0.1, 1 - impactForce * 0.001) + global_translation.y * 0.1
						$Board1.seek(clamp(0.2 - impactForce * 0.002, 0, 0.2))
						
					if body.name == "DisplayHolder":
						
						ballSound.pitch_scale += 0.1
						ballSound.unit_db -= 14
						$Pole.play()
						$Pole.unit_db = min(8 + impactForce * 0.2 - 25 * volMod, - 2) - 5
						$Pole.pitch_scale = max(0.1, 1 - impactForce * 0.001 + global_translation.y * 0.1 - 0.4)
						$Pole.seek(clamp(0.2 - impactForce * 0.002, 0, 0.2))
						
					if body.name == "Basket":
						ballSound.unit_db = - 35
						
					if groundTouched > 0:
						angular_damp = 0.5
						linear_damp = 0.2
						ballSound.unit_db -= 7
						
					if body.name == "Ground":
						if not hasScored and groundTouched == 0:
							doMiss()
						
						deactivate()
						
func doMiss() -> void :
	deactivate()
	if not hasMissed and not hasScored:
		game.misses += 1
		var airballString: String = ""
		if hasHitRim and hasHitWall:
			game.bankshots += 1
		if not hasHitRim and not hasHitWall:
			airballString = " [color=#5f544a]AIRBALL[/color]"
			game.airballs += 1
		if hasHitRim and not hasHitWall:
			game.rimshots += 1
		hasMissed = true
		
		game.streak = 0
		if game.get_node_or_null("DisplayHolder/Counter"):
			game.get_node("DisplayHolder/Counter").reset()
		
func getHit() -> void :
	game.get_node("Spatial2/Spawner/HandContainer/Hand").ballHit = true
	
func deactivate() -> void :
	if active:
		$Reflection.visible = true
		active = false
		game.get_node("Spatial2/Spawner/HandContainer/Hand").thrownBall = null
		if not hasScored:
			if not game.get_node("Spatial2/Spawner/HandContainer/Hand").waiting:
				$Timer2.start(0.1)
				yield($Timer2, "timeout")
				game.get_node("Spatial2/Spawner/HandContainer/Hand").showBall()
			else:
				$Timer2.start(0.5)
				yield($Timer2, "timeout")
				game.get_node("Spatial2/Spawner/HandContainer/Hand").showBall()
			
					
func destroy() -> void :
	$Reflection.queue_free()
	set_collision_layer_bit(0, false)
	set_collision_mask_bit(0, false)
