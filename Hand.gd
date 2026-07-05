extends Spatial

var target: Node
var targetDefault: Node
var thrownBall: Node
var oldThrownBall: Node
var staticBall: Node
var canThrow: bool = true
var throwing: bool = false
var throwReleased: bool = true
var spawner: Node
var power: float = 0
var disabled: bool = false
var game: Node
var throwFollowSpeed: float = 0
var returnFollowSpeed: float = 0
var ballHit: bool = false
var oldBallAngleRatio: float = 0
var buttonPressed: bool = false
var forceLerper: float = 0
var distMod: float = 0
var releasePlayed: bool = false
var waiting: bool = false
var handReturnSpeed: float = 0
var handReleasedDelay: float = 0
var isInactive: bool = false
var isGettingBoard: bool = false
var isRemovingBoard: bool = false
var boardShakeCounter: int = 0
var tutorialShown: bool = false
var forceAdded: float = 0
var canArmBeStretched: bool = true
var waitedAfterRelease: float = 0
var throwReleasePos: Vector3
var targetTranslation: Vector3 = Vector3.ZERO
var translateSpeed: float = 0
var isBallPink: bool = false
var armMaxAngle: float = 0


func _ready():
	get_parent().get_parent().visible = false
	game = get_tree().root.get_node("Game")
	
	targetDefault = $"../../BallStatic"
	target = targetDefault
	staticBall = $"../../BallStatic"
	spawner = $"../.."
	$Timer2.start(4.1)
	yield($Timer2, "timeout")
	_on_InactiveTimer_timeout()


	
func setFollow(newTarget: Node):
	armMaxAngle = - 0.1
	if abs(game.currentShootingAngle) >= 60:
		game.hardshotsTotal += 1
	$"../../../../hoop/Basket".rimSoundsPlayed = 0
	get_tree().call_group("clock", "nudge")
	throwReleasePos = Vector3.ZERO
	waitedAfterRelease = 0
	forceAdded = 0
	game.throws += 1
	isInactive = false
	isGettingBoard = false
	isRemovingBoard = false
	$InactiveTimer.stop()
	
	$"../../AnimationPlayer".stop(false)
	
	$"../../AnimationPlayer2".stop(false)
	
	target = newTarget
	thrownBall = target
	oldThrownBall = thrownBall
	ballHit = false
	$Timer.start(0.5)
	canThrow = false
	throwing = true
	throwReleased = false
	forceLerper = 0.3
	releasePlayed = false
	playThrow()
	handReturnSpeed = 0.3

	
func _input(event):
	if event.is_action_pressed("player1"):
		
		buttonPressed = true

	elif event.is_action_released("player1"):
		
		buttonPressed = false

	
	if not throwReleased and event.is_action_released("player1"):
		if target != targetDefault:
			target.apply_torque_impulse(spawner.global_transform.basis.x * 0.05)
		throwReleased = true
		if not releasePlayed:
			playRelease()
		target = targetDefault
		throwing = false
		handReleasedDelay = 1
		
		
	if event.is_action_pressed("player1") and not disabled:
		
		if true:
			if canThrow and not isInactive:

				var slowDownTime: float = 0.1

				var squatTime: float = 0.3



				spawner.spawn(isBallPink)




			elif canThrow and isInactive:
				isRemovingBoard = true
				$InactiveHelperTimer.start(0.3)
				
func doDisable(d: bool) -> void :
	throwing = false
	disabled = d
	if not disabled:
		staticBall.get_node("Tween").remove_all()
		
		staticBall.get_node("Tween").interpolate_property(staticBall.get_node("MeshInstance").get_surface_material(0), "albedo_color:a", staticBall.get_node("MeshInstance").get_surface_material(0).albedo_color.a, 1, 0.08, Tween.TRANS_LINEAR)

		staticBall.get_node("Tween").start()
	else:
		staticBall.get_node("Tween").remove_all()
		staticBall.get_node("Tween").interpolate_property(staticBall.get_node("MeshInstance").get_surface_material(0), "albedo_color:a", staticBall.get_node("MeshInstance").get_surface_material(0).albedo_color.a, 0.3, 0.08, Tween.TRANS_LINEAR)
		

		staticBall.get_node("Tween").start()
	

func playThrow() -> void :
	var randSound: int = round(rand_range(1, 4))
	var sound: AudioStreamPlayer3D
	match randSound:
		1:
			sound = $Throw1
		2:
			sound = $Throw2
		3:
			sound = $Throw3
		4:
			sound = $Throw4

	sound.play()
	sound.pitch_scale = rand_range(0.95, 1.05) - 0.05
	sound.unit_db = rand_range( - 0.1, 0) - 16
	
func playRelease() -> void :
	get_tree().call_group("clock", "nudgeBack")
	releasePlayed = true
	var randSound: int = round(rand_range(1, 3))
	var sound: AudioStreamPlayer3D
	match randSound:
		1:
			sound = $Release1
		2:
			sound = $Release2
		3:
			sound = $Release3

	sound.play()
	sound.pitch_scale = rand_range(0.95, 1.05)
	sound.unit_db = rand_range( - 0.1, 0) - 13

	if game.lightsOn and target != targetDefault and forceAdded > 201:
		target.get_node("ReleaseParticles").amount = forceAdded / 60
		target.get_node("ReleaseParticles").emitting = true




func _process(delta):
	distMod = lerp(distMod, (6 - game.distance) * 0.1, 1 * delta)
	if handReleasedDelay > 0:
		handReleasedDelay -= 10 * delta
		


















	if throwing:
		waitedAfterRelease += 1 * delta
		
	




	
	
	rotation_degrees.y
	$"../../../../CanvasLayer/Position".text = "POSITION: " + str(round($"../..".translation.x * 10000) / 100)
	
	if not game.justScored and not isInactive:
		var averageRotX: float
		var averageRotY: float
		
		
		
		if thrownBall:
			throwFollowSpeed = lerp(throwFollowSpeed, 1.7, 4 * delta)
			returnFollowSpeed = 0.2
			
			
			if not ballHit:
				averageRotX = (($"../../../CameraRotationTarget".rotation.x) + 0) / 2 + 0.07
				averageRotY = (($"../../../CameraRotationTarget".rotation.y) * 2 + 0 * 2) / 4
			else:
				averageRotX = (($"../../../CameraRotationTarget".rotation.x) + 0 * 2) / 3 + 0.07
				averageRotY = (($"../../../CameraRotationTarget".rotation.y) + 0 * 4) / 5







			$"../../../CameraRotationTarget".look_at(thrownBall.global_translation, Vector3.UP)
			var upAdd: float = 0

			$"../../../Camera".rotation.x = lerp_angle($"../../../Camera".rotation.x, clamp(averageRotX + max(distMod, 0), 0.02, 0.3) + upAdd, throwFollowSpeed * delta)
			
			$"../../../Camera".fov = lerp($"../../../Camera".fov, 53 - min(9, global_translation.distance_to(thrownBall.global_translation) * 2.5), 6 * delta)
			oldBallAngleRatio = 0.25
		elif target:
			if oldThrownBall:
				oldBallAngleRatio = lerp(oldBallAngleRatio, 0, 7 * delta)
				averageRotX = ((($"../../../CameraRotationTarget".rotation.x) + 0) / 2 + 0.07) * oldBallAngleRatio + (1 - oldBallAngleRatio) * 0.07
				averageRotY = ((($"../../../CameraRotationTarget".rotation.y) * 2 + 0 * 2) / 4) * oldBallAngleRatio + (1 - oldBallAngleRatio) * 0.0
				$"../../../CameraRotationTarget".look_at(oldThrownBall.global_translation, Vector3.UP)
			else:
				averageRotX = 0.07
				averageRotY = 0
				$"../../../CameraRotationTarget".look_at(target.global_translation, Vector3.UP)

			returnFollowSpeed = lerp(returnFollowSpeed, 5, 3 * delta)
			throwFollowSpeed = 0
			
			
			$"../../../Camera".rotation.x = lerp_angle($"../../../Camera".rotation.x, averageRotX + max(distMod, 0), returnFollowSpeed * delta)
			$"../../../Camera".rotation.y = lerp_angle($"../../../Camera".rotation.y, averageRotY, returnFollowSpeed * delta)
			


			$"../../../Camera".fov = lerp($"../../../Camera".fov, 53, returnFollowSpeed * delta)
	if target:
		var handDistanceToSpawner = global_translation.distance_to(spawner.global_translation)
		$Palm / Hand.get_surface_material(0).next_pass.set_shader_param("outline_width", 0.0005 + handDistanceToSpawner * 0.003 + $"../../../Camera".fov * 3.5e-05)
		if throwing:
			power += 1 * delta
		var speed = 0
			
		if throwing and handDistanceToSpawner > 0.8:
			speed = 0.01
		else:
			speed = 7
		
		var dirVec: Vector3 = (target.global_translation - $"../../../Camera".global_translation).normalized()
		
		if not isInactive:
			if (throwing) and forceAdded < 210:
				var yReducer: float = + 0.2 + clamp((dirVec.y - 0.8) * 0.4, - 0.2, 0.1)
				
				
				
				translateSpeed = 999
				targetTranslation = target.global_translation - dirVec * 0.2 - Vector3.UP * (0.1 + yReducer)
				
			else:
				if not releasePlayed and tutorialShown:
					
					playRelease()
					
				if target == targetDefault and canThrow:
					translateSpeed = 35
					targetTranslation = target.global_translation - dirVec * 0.2 - Vector3.UP * 0.1
					
				elif buttonPressed and not game.justScored:
					pass
					canArmBeStretched = false
					if throwReleasePos == Vector3.ZERO:
						throwReleasePos = global_translation
					var sinAdd: float = 0.03 * sin(6 * OS.get_system_time_msecs() / 1000.0 * game.throwSpeed)
					translateSpeed = 7
					targetTranslation = throwReleasePos - Vector3.UP * sinAdd
					
					
					
				
				if not buttonPressed:
					$"../../AnimationPlayer".playback_speed = lerp($"../../AnimationPlayer".playback_speed, 2.0, 8 * delta)
					$"../../AnimationPlayer2".playback_speed = lerp($"../../AnimationPlayer2".playback_speed, 1.3, 8 * delta)







		
		if not isInactive:
			var rotateSpeed: float = 32
			$Arm.rotation.y = lerp($Arm.rotation.y, clamp(1.1 - (handDistanceToSpawner * 0.9), armMaxAngle, 1), rotateSpeed * delta)
			$Arm.rotation.x = lerp($Arm.rotation.x, 0.5 - handDistanceToSpawner * 1.2, rotateSpeed * delta)
			$Arm.rotation.z = lerp($Arm.rotation.z, - 0.4 + handDistanceToSpawner, rotateSpeed * delta)
			$Arm / Arm2.rotation.y = lerp($Arm / Arm2.rotation.y, min( - 2.2 + handDistanceToSpawner * 3.1, 0.02), rotateSpeed * delta)
			
			if $Arm.rotation.y < 0.15:
				if armMaxAngle < 0.15:
					armMaxAngle = lerp(armMaxAngle, 0.2, 0.4 * delta)
					print("maxims")

		var rotatingHand: bool = false
		

		var pose: String = "HandPoseIdle"
		var transSpeed: float = 9
		
		var finger1sin: float = 0.05 * sin(1 * OS.get_system_time_msecs() / 1000.0)
		var finger2sin: float = 0.1 * sin(1 * OS.get_system_time_msecs() / 1000.0 + 1)
		var finger3sin: float = 0.1 * sin(1 * OS.get_system_time_msecs() / 1000.0 + 2)
		var finger4sin: float = 0.08 * sin(1 * OS.get_system_time_msecs() / 1000.0 + 3)
		waiting = false
		
		if throwing and not canThrow and buttonPressed and waitedAfterRelease > 1.2:
			finger1sin = 0
			finger2sin = 0.2 * sin(12 * OS.get_system_time_msecs() / 400.0 * game.throwSpeed + 5)
			finger3sin = 0.2 * sin(12 * OS.get_system_time_msecs() / 400.0 * game.throwSpeed + 10)
			finger4sin = 0.1 * sin(12 * OS.get_system_time_msecs() / 400.0 * game.throwSpeed + 15)
		if (throwing and not canThrow and not buttonPressed) or game.justScored:
			finger1sin = 0
			finger2sin = 0
			finger3sin = 0
			finger4sin = 0
		
		if isInactive:
			
			$Arm.rotation.y = 1.2 - handDistanceToSpawner * 1.3 - 0.3
			$Arm.rotation.x = 0.5 - handDistanceToSpawner * 1.6 - 0.2
			$Arm.rotation.z = - 0.4 + handDistanceToSpawner + 0.7
			if not isRemovingBoard:
				pose = "HandPoseInactive"
			else:
				pose = "HandPoseIdle"
			if isGettingBoard or isRemovingBoard:
				if isGettingBoard:
					staticBall.global_translation.y = global_translation.y
				translateSpeed = 10
				targetTranslation = target.global_translation - dirVec * 0.2 - Vector3.UP * 0.08 - Vector3.UP * 0.7
			else:
				translateSpeed = 10
				targetTranslation = target.global_translation - dirVec * 0.2 - Vector3.UP * 0.08
			
		elif canThrow and not throwing:
			pose = "HandPoseGrabbing"
			transSpeed = 15
			
		elif not canThrow and not throwing and buttonPressed and not game.justScored:
			handReturnSpeed = 8
			rotatingHand = true
			waiting = true

			$".".rotation.x = lerp($".".rotation.x, 0.0, 20 * delta)
			$".".rotation.y = lerp($".".rotation.y, 0.5, 20 * delta)
			$".".rotation.z = lerp($".".rotation.z, 0.5, 20 * delta)
			pose = "HandPoseWaiting1"

			transSpeed = 10
			
		elif not canThrow and not throwing and buttonPressed:
			handReturnSpeed = 8
			waiting = true
			translateSpeed = speed
			targetTranslation = target.global_translation - dirVec * 0.2 - Vector3.UP * 0.08 + Vector3.UP * 0.1
			if game.streak == 1:
				pose = "HandPoseCelebrate1"
			elif game.streak == 2:
				pose = "HandPoseCelebrate2"
			elif game.streak == 3:
				pose = "HandPoseCelebrate3"
			elif game.streak == 4:
				pose = "HandPoseCelebrate4"
			elif game.streak > 4:
				pose = "HandPoseCelebrate5"
			transSpeed = 20
		
		elif ((throwing and forceAdded > 145 and forceAdded < 210) or handReleasedDelay > 0) and buttonPressed:
			pose = "HandPoseThrowEnd"
			transSpeed = 35
			
		elif ((throwing and forceAdded >= 210) or handReleasedDelay > 0) or ( not throwing and not canThrow) and buttonPressed:
			pose = "HandPoseThrowFinish"
			transSpeed = 50
			
		elif throwing:
			pose = "HandPoseThrowStart"
			transSpeed = 22
		
		if not rotatingHand:
			$".".rotation.x = lerp($".".rotation.x, 0, 20 * delta)
			$".".rotation.y = lerp($".".rotation.y, 0, 20 * delta)
			$".".rotation.z = lerp($".".rotation.z, 0, 20 * delta)
			
		if waiting and not throwing and not canThrow:
			var yAdd: float = 0
			if game.justScored:
				yAdd = 0.1
			var sinAdd: float = 0.03 * sin(6 * OS.get_system_time_msecs() / 1000.0)
			translateSpeed = 10
			targetTranslation = targetDefault.global_translation - Vector3.UP * 0.08 + Vector3.UP * 0.3 + Vector3.UP * sinAdd + Vector3.UP * yAdd
		elif not waiting and not throwing and not canThrow:
			var sinAdd: float = 0.04 * sin(3 * OS.get_system_time_msecs() / 1000.0)
			
			
			if handReturnSpeed >= 5:
				handReturnSpeed = 5
			else:
				handReturnSpeed += handReturnSpeed * 5 * delta
			translateSpeed = handReturnSpeed
			
			targetTranslation = target.global_translation - dirVec * 0.2 - Vector3.UP * 0.08 + Vector3.UP * sinAdd - Vector3.UP * 0.6
		
		$Palm.rotation = lerp($Palm.rotation, get_node("../" + pose + "/Palm").rotation, transSpeed * delta)
		$Palm / Finger1.rotation = lerp($Palm / Finger1.rotation, get_node("../" + pose + "/Palm/Finger1").rotation + Vector3.RIGHT * finger1sin, transSpeed * delta)
		$Palm / Finger2.rotation = lerp($Palm / Finger2.rotation, get_node("../" + pose + "/Palm/Finger2").rotation + Vector3.RIGHT * finger2sin, transSpeed * delta)
		$Palm / Finger3.rotation = lerp($Palm / Finger3.rotation, get_node("../" + pose + "/Palm/Finger3").rotation + Vector3.RIGHT * finger3sin, transSpeed * delta)
		$Palm / Finger4.rotation = lerp($Palm / Finger4.rotation, get_node("../" + pose + "/Palm/Finger4").rotation + Vector3.RIGHT * finger4sin, transSpeed * delta)
		$Palm / Finger1 / Tip.rotation = lerp($Palm / Finger1 / Tip.rotation, get_node("../" + pose + "/Palm/Finger1/Tip").rotation + Vector3.RIGHT * finger1sin, transSpeed * delta)
		$Palm / Finger2 / Tip.rotation = lerp($Palm / Finger2 / Tip.rotation, get_node("../" + pose + "/Palm/Finger2/Tip").rotation + Vector3.RIGHT * finger2sin, transSpeed * delta)
		$Palm / Finger3 / Tip.rotation = lerp($Palm / Finger3 / Tip.rotation, get_node("../" + pose + "/Palm/Finger3/Tip").rotation + Vector3.RIGHT * finger3sin, transSpeed * delta)
		$Palm / Finger4 / Tip.rotation = lerp($Palm / Finger4 / Tip.rotation, get_node("../" + pose + "/Palm/Finger4/Tip").rotation + Vector3.RIGHT * finger4sin, transSpeed * delta)
		
		var maxForce: float = 570.75
		var upRatio: float = 0.6115
		var upForce: float = maxForce * upRatio
		var forwardForce: float = maxForce * (1 - upRatio) * (1 - distMod * 1)
			
		
		if forceLerper < 1:
			forceLerper += 9 * delta
		if forceLerper > 1:
			forceLerper = 1
		if throwing and target != targetDefault:
			target.apply_central_impulse(spawner.global_transform.basis.z * - forwardForce * delta * $Timer.time_left * forceLerper)
			target.apply_central_impulse(spawner.global_transform.basis.y * upForce * delta * $Timer.time_left * forceLerper)
			if forceAdded > 161 and forceAdded < 200:
				target.apply_torque_impulse(spawner.global_transform.basis.x * 8.0 * delta * $Timer.time_left * forceLerper)
			if forceAdded < 25:
				target.apply_torque_impulse(spawner.global_transform.basis.x * 13.3 * delta * $Timer.time_left * forceLerper)

			forceAdded += upForce * delta + forwardForce * delta
			
			
		
		if translateSpeed != 999:
			global_translation = lerp(global_translation, targetTranslation, translateSpeed * delta)
		else:
			global_translation = targetTranslation


func _on_Timer_timeout():
	return










func showBall() -> void :
	if game.score > 100 and randf() > 0.999:
		isBallPink = true
		$"../../BallStatic/MeshInstancePink".visible = true
		$"../../BallStatic/MeshInstance".visible = false
	else:
		isBallPink = false
		$"../../BallStatic/MeshInstancePink".visible = false
		$"../../BallStatic/MeshInstance".visible = true
	target = targetDefault
	staticBall.get_node("MeshInstance").scale = Vector3.ZERO
	staticBall.get_node("MeshInstancePink").scale = Vector3.ZERO
	var a = InputEventAction.new()
	a.action = "player1"
	a.pressed = false
	Input.parse_input_event(a)
	

	$InactiveTimer.start(6)
	$"../../AnimationPlayer".play()
	$"../../AnimationPlayer2".play()
	
	$"../..".rotation = Vector3.ZERO
	canThrow = true
	power = 0
	staticBall.visible = true




	var inflateSound: AudioStreamPlayer3D
	if randf() > 0.5:
		inflateSound = $"../../BallStatic/Inflate1"
	else:
		inflateSound = $"../../BallStatic/Inflate2"
	inflateSound.play()
	inflateSound.pitch_scale = rand_range(0.98, 1.02) - 0.3
	inflateSound.unit_db = rand_range( - 1, - 0.8) - 14
	inflateSound.seek(rand_range(0, 0.02))
	
	$"../../BallStatic/Grab1".play()
	$"../../BallStatic/Grab1".pitch_scale = rand_range(0.98, 1.02)
	$"../../BallStatic/Grab1".unit_db = rand_range(1.1, 1.2) - 8
	
	staticBall.get_node("Tween").interpolate_property(staticBall.get_node("MeshInstance"), "scale", Vector3.ONE * 0.0, Vector3.ONE * 0.97, 0.3, Tween.TRANS_BACK, Tween.EASE_OUT)
	staticBall.get_node("Tween").interpolate_property(staticBall.get_node("MeshInstancePink"), "scale", Vector3.ONE * 0.0, Vector3.ONE * 0.97, 0.3, Tween.TRANS_BACK, Tween.EASE_OUT)
	
	staticBall.get_node("Tween").start()


func _on_Timer3_timeout():
	pass

func _on_InactiveTimer_timeout():
	game.doInactiveCamera(true)
	isInactive = true
	isGettingBoard = true
	if game.score % 1000 == 0 and game.score != 0:
		get_tree().call_group("adstand", "changeText", "GAME BY OTTO OJALA", 3)
	$InactiveHelperTimer.start(0.3)
	
	$"../../AnimationPlayer".stop()

func doBoardShakeAnimEnd() -> void :
	if boardShakeCounter > 1:
		$"../../AnimationPlayer4".play("BoardFlip")
		$CoachBoard / Postit / AnimationPlayer.play("Shake")
		$CoachBoard / Postit2 / AnimationPlayer.play("Shake")
	else:
		boardShakeCounter += 1
	
func doBoardFlipAnimEnd() -> void :
	boardShakeCounter = 0
	$"../../AnimationPlayer4".play("BoardShake")
	$CoachBoard / Postit / AnimationPlayer.play("Shake2")
	$CoachBoard / Postit2 / AnimationPlayer.play("Shake2")

func _on_InactiveHelperTimer_timeout():
	get_parent().get_parent().visible = true
	if isGettingBoard:
		isGettingBoard = false
		if tutorialShown:
			$"../../AnimationPlayer4".play("BoardShake")
		else:
			
			tutorialShown = true
			$"../../AnimationPlayer4".play("BoardFlip")
		staticBall.visible = false
		$CoachBoard.visible = true
		$CoachBoard.updateBoard()
		
	if isRemovingBoard:
		
		isRemovingBoard = false
		game.doInactiveCamera(false)
		isInactive = false
		$"../../AnimationPlayer4".stop()
		$"../../AnimationPlayer".play()
		
		
		
		$CoachBoard.visible = false
		
		showBall()
		
