extends Node

var score: int = 0
var scoreShown: int = 0
var streak: int = 0
var bestStreak: int = 0
var throws: int = 0
var misses: int = 0
var rimshots: int = 0
var bankshots: int = 0
var airballs: int = 0
var hoopies: int = 0
var hardshots: int = 0
var hardshotsTotal: int = 0

var throwSpeed: float = 1

var justScored: bool = false

var balls: Array

var distance: float

var resetPressed: bool = false
var resetDelayer: float = 0

var difficulty: int = 0
var quality: int = 0

var currentShootingAngle: float = 0

var is1000active: bool = false
var lastShotRecord: bool = false

var lightsOn: bool = true

var fartPitch: Array = [0.9, 2, 3]
var currentFart: int
var musicVol: float = - 34

var musicBusVol: float = 1
var sfxBusVol: float = 1



func _ready():
	AudioServer.set_bus_mute(6, false)
	AudioServer.set_bus_volume_db(6, 0)
	AudioServer.set_bus_mute(1, false)
	AudioServer.set_bus_volume_db(1, 0)
	playVoice(0)


	changeShootingPos(true)
	$DisplayHolder / Display / Display2 / Score.text = "%0*d" % [3, score]
	$DisplayHolder / Display / Display2 / ScoreHi.text = $DisplayHolder / Display / Display2 / Score.text
	
	$CanvasLayer / Dimmer / AnimationPlayer.play("Fadeout")
	$GhostContainer / Ghost.visible = false
	$DirectionalLight.light_energy = 0.701
	$DirectionalLight.light_color = Color("fff49b")
	$WorldEnvironment.environment.ambient_light_energy = 1.21
	

	
func _process(delta):

	if $Speakers / VoiceTitle.is_playing():
		if $Speakers / VoiceTitle.get_playback_position() > 0.1:
			$Speakers / VoiceTitle.pitch_scale = lerp($Speakers / VoiceTitle.pitch_scale, 1, 40 * delta)
	if $Speakers / Info.is_playing():
		if $Speakers / Info.get_playback_position() > 0.4:
			$Speakers / Info.pitch_scale = lerp($Speakers / Info.pitch_scale, 1, 7 * delta)
	if $Speakers / VoiceRecord.is_playing():
		if $Speakers / VoiceRecord.get_playback_position() > 0.15:
			$Speakers / VoiceRecord.pitch_scale = lerp($Speakers / VoiceRecord.pitch_scale, 1, 30 * delta)
	if $Speakers / VoiceNice.is_playing():
		if $Speakers / VoiceNice.get_playback_position() > 0.07:
			$Speakers / VoiceNice.pitch_scale = lerp($Speakers / VoiceNice.pitch_scale, 0.95, 35 * delta)
	if $Speakers / VoiceSuperNice.is_playing():
		if $Speakers / VoiceSuperNice.get_playback_position() > 0.07:
			$Speakers / VoiceSuperNice.pitch_scale = lerp($Speakers / VoiceSuperNice.pitch_scale, 1, 35 * delta)
		
	
	if not $Spatial2 / Camera / Eyelids / AnimationPlayer.is_playing():
		if resetPressed:
			resetDelayer += 1 * delta
			$CanvasLayer / Dimmer.modulate.a = resetDelayer / 2
			$Speakers / Music1.volume_db = musicVol - resetDelayer * 10
			$CanvasLayer / Dimmer.visible = true
			$Spatial2 / Camera / Eyelids / lid.visible = true
			$Spatial2 / Camera / Eyelids / lid2.visible = true
			$Spatial2 / Camera / Eyelids / lid.rotation_degrees.x = 45 - resetDelayer / 2 * 45
			$Spatial2 / Camera / Eyelids / lid2.rotation_degrees.x = - 45 + resetDelayer / 2 * 45
		else:
			if resetDelayer > 0:
				resetDelayer -= 1 * delta
				$Speakers / Music1.volume_db = musicVol - resetDelayer * 10
				$CanvasLayer / Dimmer.modulate.a = resetDelayer / 2
				$Spatial2 / Camera / Eyelids / lid.rotation_degrees.x = 45 - resetDelayer / 2 * 45
				$Spatial2 / Camera / Eyelids / lid2.rotation_degrees.x = - 45 + resetDelayer / 2 * 45
			else:
				resetDelayer = 0
				$CanvasLayer / Dimmer.visible = false
				$Spatial2 / Camera / Eyelids / lid.visible = false
				$Spatial2 / Camera / Eyelids / lid2.visible = false
		if resetDelayer > 2:
			get_tree().reload_current_scene()

func playVoice(voice: int = 0, lastShotRec: bool = false) -> void :
	if not lastShotRec:
		$Speakers / Info.play()
		$Speakers / Info.volume_db = - 16
		$Speakers / Info.pitch_scale = rand_range(0.8, 0.9)
	else:
		$Speakers / InfoShort.play()
		$Speakers / InfoShort.volume_db = - 18


	yield($Speakers / Info, "finished")
	if voice == 0:
		$Speakers / Tween.interpolate_property($Speakers / Music1, "volume_db", $Speakers / Music1.volume_db, musicVol - 10, 0.1)
		$Speakers / Tween.start()
		
		$Speakers / VoiceTitle.play()
		$Speakers / VoiceTitle.volume_db = - 19
		$Speakers / VoiceTitle.pitch_scale = rand_range(0.94, 0.96)
		yield($Speakers / VoiceTitle, "finished")

		$Speakers / Music1.play()
		$Speakers / Music1.volume_db = musicVol
	elif voice == 1:

		$Speakers / VoiceNice.play()
		$Speakers / VoiceNice.volume_db = - 18
		$Speakers / VoiceNice.pitch_scale = rand_range(0.82, 0.86)
		$Speakers / Tween.interpolate_property($Speakers / Music1, "volume_db", $Speakers / Music1.volume_db, musicVol - 10, 0.1)
		$Speakers / Tween.start()
		yield($Speakers / VoiceNice, "finished")

	elif voice == 2 and not lastShotRec:
		$Speakers / Tween.interpolate_property($Speakers / Music1, "volume_db", $Speakers / Music1.volume_db, musicVol - 10, 0.1)
		$Speakers / Tween.start()
		$Speakers / VoiceRecord.play()
		$Speakers / VoiceRecord.volume_db = - 18
		$Speakers / VoiceRecord.pitch_scale = rand_range(0.93, 0.95)
		yield($Speakers / VoiceRecord, "finished")

	elif voice == 3:
		$Speakers / VoiceSuperNice.play()
		$Speakers / VoiceSuperNice.volume_db = - 18
		$Speakers / VoiceSuperNice.pitch_scale = rand_range(0.93, 0.95)
		$Speakers / Tween.interpolate_property($Speakers / Music1, "volume_db", $Speakers / Music1.volume_db, musicVol - 10, 0.1)
		$Speakers / Tween.start()
		yield($Speakers / VoiceSuperNice, "finished")
		
		$Speakers / VoiceTitle.play()
		$Speakers / VoiceTitle.volume_db = - 19
		$Speakers / VoiceTitle.pitch_scale = rand_range(0.88, 0.9)
		yield($Speakers / VoiceTitle, "finished")
		
		if not $Speakers / Music1.is_playing():
			$Speakers / Music1.play()
			$Speakers / Music1.volume_db = musicVol
	$Speakers / Tween.interpolate_property($Speakers / Music1, "volume_db", $Speakers / Music1.volume_db, musicVol, 0.1)
	$Speakers / Tween.start()
		
	
func doPyro(length: float) -> void :
	$Pyros / Pyro1.start(length)
	
func addScore(body: RigidBody = null) -> void :
	
	if abs(currentShootingAngle) >= 60:
		hardshots += 1
	score += 1
	body.hasScored = true
	
	var adStandText: String = "SCORE!"
	var adStandStreak: String = ""
	var longChange: int = 0
	
	var hoopieString: String = ""
	
	if not body.hasHitWall and not body.hasHitRim:
		adStandText = "[color=#e1ffab]SWISH![/color]"
		hoopies += 1
		longChange = 1
		hoopieString = "[wave amp=12.0 freq=10.0][color=#929070] SWISH![/color][/wave]"
		
	if score == 1000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm1 / Rolecks1.visible = true
	elif score == 2000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm1 / Rolecks2.visible = true
	if score == 3000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm1 / Rolecks3.visible = true
	if score == 4000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm1 / Rolecks4.visible = true
	if score == 5000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm1 / Rolecks5.visible = true
	if score == 6000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm2 / Rolecks6.visible = true
	if score == 7000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm2 / Rolecks7.visible = true
	if score == 8000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm2 / Rolecks8.visible = true
	if score == 9000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm2 / Rolecks9.visible = true
	if score == 10000:
		$Spatial2 / Spawner / HandContainer / Hand / Arm / Arm2 / Rolecks10.visible = true
	
	body.deactivate()
	justScored = true
	if lightsOn:
		$hoop / Basket / GoalParticles.restart()
		$hoop / Basket / GoalParticles.emitting = true
	$Tween2.interpolate_property($Spatial2 / Camera, "fov", $Spatial2 / Camera.fov, 37, 0.6, Tween.TRANS_BACK, Tween.EASE_OUT)
	$Tween2.interpolate_property($Spatial2 / Camera, "rotation:x", $Spatial2 / Camera.rotation.x, 0.3, 0.45, Tween.TRANS_BACK, Tween.EASE_OUT)
	$Tween2.start()
	var isBestStreak: bool = false
	streak += 1
	if streak > bestStreak:
		bestStreak = streak
		if streak > 1:
			playVoice(2, lastShotRecord)
			lastShotRecord = true
			isBestStreak = true
	else:
		lastShotRecord = false
	
	if score % 50 == 0 and not score % 1000 == 0 and not isBestStreak:
		playVoice(1)
		longChange = 1
		adStandText = "NICE! " + str(score)
		

	if get_node_or_null("DisplayHolder/Counter"):
		$DisplayHolder / Counter.addOne()
	if streak > 1:
		longChange = 1
		adStandStreak = "           [color=#ffdba0]STREAK " + str(streak) + "![/color]"
	else:
		adStandText += "              " + adStandText
	
	if score % 1000 == 0:
		get_tree().call_group("adstand", "changeText", "SUPER   NICE   SUPER   NICE", 2)
	elif not isBestStreak:
		get_tree().call_group("adstand", "changeText", adStandText + adStandStreak, longChange)
	else:
		get_tree().call_group("adstand", "changeText", "[color=#ffdba0]STREAK " + str(streak) + "![/color]   NEW RECORD!", longChange)
	
	$hoop / Basket / Buzzer.play()
	$hoop / Basket / Buzzer.unit_db = - 8
	var shakeAmount: float = 3
	$DisplayHolder.apply_torque_impulse(Vector3.RIGHT * rand_range( - shakeAmount, shakeAmount))
	$DisplayHolder / Display / Display2 / Tween.interpolate_property($DisplayHolder / Display / Display2 / Score, "modulate:a", - 2, 1, 0.4)
	$DisplayHolder / Display / Display2 / Tween.interpolate_property($DisplayHolder / Display / Display2 / ScoreHi, "modulate:a", - 2, 1, 0.4)
	$DisplayHolder / Display / Display2 / Tween.start()
	var scoreToDisplay: int = score % 1000
	$DisplayHolder / Display / Display2 / Score.text = "%0*d" % [3, scoreToDisplay]
	$DisplayHolder / Display / Display2 / ScoreHi.text = $DisplayHolder / Display / Display2 / Score.text
	

	$Spatial2 / Spawner / HandContainer / Hand.doDisable(true)
	
	$Timer.start(0.05)
	yield($Timer, "timeout")

		
	if score % 1000 == 0:
		$Speakers / Music1.stop()
		is1000active = true
		switchLights(false)
		$Timer.start(0.8)
		yield($Timer, "timeout")
		$DisplayHolder / Display / Display2 / Score.text = ""
		$DisplayHolder / Display / Display2 / ScoreHi.text = $DisplayHolder / Display / Display2 / Score.text
		do1000()
		$Timer.start(0.8)
		yield($Timer, "timeout")
		doPyro(5)
		$Timer.start(6)
		yield($Timer, "timeout")
		changeShootingPos(false, false, true)
		is1000active = false
		
		$DisplayHolder / Display / Display2 / Score.text = "%0*d" % [3, scoreToDisplay]
		$DisplayHolder / Display / Display2 / ScoreHi.text = $DisplayHolder / Display / Display2 / Score.text
		playVoice(3)
		yield($Speakers / VoiceSuperNice, "finished")
		switchLights(true)
		$Spatial2 / Spawner / HandContainer / Hand.showBall()
		
	else:
		$Timer.start(0.8)
		yield($Timer, "timeout")
		changeShootingPos()
	
func doInactiveCamera(isInactive: bool) -> void :
	if not is1000active:
		var targetFov: float = 53
		var time: float = 1.5
		var eas = Tween.EASE_OUT
		if isInactive:
			targetFov = 54
			eas = Tween.EASE_IN_OUT
		$Tween2.interpolate_property($Spatial2 / Camera, "fov", $Spatial2 / Camera.fov, targetFov, time, Tween.TRANS_CUBIC, eas)
		
		$Tween2.start()

func do1000() -> void :
	$Tween2.remove_all()
	var eas = Tween.EASE_IN_OUT
	var trans = Tween.TRANS_SINE
	var time: float = 1.2
	$Tween2.interpolate_property($Spatial2 / Camera, "rotation:x", $Spatial2 / Camera.rotation.x, 0, time / 2, trans, eas)
	$Tween2.interpolate_property($Spatial2, "rotation_degrees:y", $Spatial2.rotation_degrees.y, 0, time, trans, eas)
	$Tween2.interpolate_property($Spatial2 / Camera, "fov", $Spatial2 / Camera.fov, 66, time / 2, trans, Tween.EASE_OUT)
	$Tween2.start()

func changeShootingPos(default: bool = false, difficultyChange: bool = false, thousand: bool = false) -> void :
	
	var eas = Tween.EASE_IN_OUT
	var trans = Tween.TRANS_SINE
	var time: float = 1.2
	var maxAngle: float = 105
	
	if score < 10:
		maxAngle = 80
		
	if difficulty == 0:
		maxAngle = 60
		
	var newAngle: float = rand_range( - maxAngle, maxAngle)

	var oldAngle: float = $Spatial2.rotation_degrees.y
	var minDif: float = 15
	while newAngle < oldAngle + minDif and newAngle > oldAngle - minDif:
		newAngle = rand_range( - maxAngle, maxAngle)
	if newAngle < 10 and newAngle > - 10:
		newAngle = 0
		
	if default:
		newAngle = 0
		$Spatial2 / Camera.rotation.x = - 0.4
		time = 4
		eas = Tween.EASE_OUT
		trans = Tween.TRANS_CUBIC
		
		
	if difficultyChange:
		if oldAngle < 0:
			newAngle = - maxAngle
		else:
			newAngle = maxAngle
			
	if thousand:
		newAngle = 0
		
	currentShootingAngle = newAngle
		
	distance = 6.425

	
	$Tween2.interpolate_property($Spatial2 / Camera, "rotation:x", $Spatial2 / Camera.rotation.x, 0.07, time / 2, trans, eas)
	$Tween2.interpolate_property($Spatial2 / Camera, "rotation:y", $Spatial2 / Camera.rotation.y, 0, time / 2, trans, eas)
	$Tween2.interpolate_property($Spatial2 / Camera, "translation:z", $Spatial2 / Camera.translation.z, distance + 0.8185, time, trans, eas)
	$Tween2.interpolate_property($Spatial2, "rotation_degrees:y", $Spatial2.rotation_degrees.y, newAngle, time, trans, eas)
	$Tween2.interpolate_property($Spatial2 / Spawner, "translation:z", $Spatial2 / Spawner.translation.z, distance, time, trans, eas)



	
	
	

	$Tween2.interpolate_property($Spatial2 / Camera, "fov", $Spatial2 / Camera.fov, 66, time / 2, trans, Tween.EASE_OUT)
	$Tween2.start()
	
	
	
	yield($Tween2, "tween_all_completed")
	$Spatial2 / Spawner / HandContainer / Hand.doDisable(false)
	$Spatial2 / Spawner / HandContainer / Hand.oldThrownBall = null
	justScored = false
	if ( not default and not difficultyChange and not thousand):
		$Spatial2 / Spawner / HandContainer / Hand.showBall()
		
func switchLights(on: bool) -> void :
		if not on:
			$GhostContainer / Ghost.visible = true
			
			if quality == 0:
				$DustParticles.visible = false
				$DustParticles2.visible = false
			$DirectionalLight.light_energy = 1.118
			$DirectionalLight.light_color = Color("17435e")
			if quality == 0:
				$Omni.visible = false
			if lightsOn:
				$Speakers / SwitchOff.play()
			$WorldEnvironment.environment.ambient_light_energy = 0.4
			lightsOn = false
		else:
			$GhostContainer / Ghost.visible = false
			
			if quality == 0:
				$DustParticles.visible = true
				$DustParticles2.visible = true
			$DirectionalLight.light_energy = 0.701
			$DirectionalLight.light_color = Color("fff49b")
			if not lightsOn:
				$Speakers / SwitchOn.play()
			if quality == 0:
				$Omni.visible = true
			$WorldEnvironment.environment.ambient_light_energy = 1.21
			lightsOn = true

	
func _input(event):




	if $Ads / ViewportContainer.readyToRedo:
		var textUpdateDelay = 0.1
		if event.is_action_pressed("number1"):
			var musicText: String = "100%"
			musicBusVol += 0.25
			if musicBusVol > 1:
				musicBusVol = 0
			AudioServer.set_bus_mute(6, false)
			match musicBusVol:
				0.0:
					AudioServer.set_bus_mute(6, true)
					AudioServer.set_bus_volume_db(6, - 80)
					musicText = "0%"
				0.25:
					AudioServer.set_bus_volume_db(6, - 16)
					musicText = "25%"
				0.5:
					AudioServer.set_bus_volume_db(6, - 8)
					musicText = "50%"
				0.75:
					AudioServer.set_bus_volume_db(6, - 4)
					musicText = "75%"
				1.0:
					AudioServer.set_bus_volume_db(6, 0)
					musicText = "100%"
					
			get_tree().call_group("adstand", "changeText", "MUSIC " + musicText, false, textUpdateDelay)
			
		if event.is_action_pressed("number2"):
			var sfxText: String = "100%"
			sfxBusVol += 0.25
			if sfxBusVol > 1:
				sfxBusVol = 0
			AudioServer.set_bus_mute(1, false)
			match sfxBusVol:
				0.0:
					AudioServer.set_bus_mute(1, true)
					AudioServer.set_bus_volume_db(1, - 80)
					sfxText = "0%"
				0.25:
					AudioServer.set_bus_volume_db(1, - 16)
					sfxText = "25%"
				0.5:
					AudioServer.set_bus_volume_db(1, - 8)
					sfxText = "50%"
				0.75:
					AudioServer.set_bus_volume_db(1, - 4)
					sfxText = "75%"
				1.0:
					AudioServer.set_bus_volume_db(1, 0)
					sfxText = "100%"
					
			get_tree().call_group("adstand", "changeText", "SOUND EFFECTS " + sfxText, false, textUpdateDelay)
			
			
		if event.is_action_pressed("number3"):
			var difString: String = "EASY ANGLES"
			difficulty += 1
			if difficulty > 1:
				difficulty = 0
				
			if difficulty == 1:
				difString = "HARD ANGLES"
			else:
				if abs(currentShootingAngle) > 60:
					changeShootingPos(false, true)
					if $Spatial2 / Spawner / HandContainer / Hand.isInactive:
						$Spatial2 / Spawner / HandContainer / Hand.isRemovingBoard = true
						$Spatial2 / Spawner / HandContainer / Hand / InactiveTimer.start(0.3)
			get_tree().call_group("adstand", "changeText", difString + "   " + difString, false, textUpdateDelay)
			
				
		if event.is_action_pressed("number4"):
			doPyro(0.9)
			
		if event.is_action_pressed("number5"):
			quality += 1
			if quality > 1:
				quality = 0
			if quality == 1:
				$DustParticles.emitting = false
				$DustParticles2.emitting = false
				$DustParticles.visible = false
				$DustParticles2.visible = false
				get_tree().call_group("adstand", "changeText", "LOW  QUALITY  LOW", false, textUpdateDelay)
				$Omni.visible = false
				$DirectionalLight.shadow_enabled = false
				$Pyros / Pyro1 / OmniLight.shadow_enabled = false
			else:
				$DustParticles.emitting = true
				$DustParticles2.emitting = true
				$DustParticles.visible = true
				$DustParticles2.visible = true
				get_tree().call_group("adstand", "changeText", "HIGH  QUALITY  HIGH", false, textUpdateDelay)
				if lightsOn:
					$Omni.visible = true
				$DirectionalLight.shadow_enabled = true
				$Pyros / Pyro1 / OmniLight.shadow_enabled = true
				
		if event.is_action_pressed("number6"):
			switchLights( not lightsOn)
			
		if event.is_action_pressed("number7"):
			$Spatial2 / Spawner / BallStatic / FartTimer.stop()
			$Spatial2 / Spawner / BallStatic / FartTimer.start(10)
			$Spatial2 / Spawner / BallStatic / Fart.stop()
			$Spatial2 / Spawner / BallStatic / Fart3.stop()
			fartPitch = [0.85, 0.85, 0.9, 1, 1, 0.9, 0.85, 0.76, 0.67, 0.67, 0.76, 0.85, 0.85, 0.76, 0.76, 
			0.85, 0.85, 0.9, 1, 1, 0.9, 0.85, 0.76, 0.67, 0.67, 0.76, 0.85, 0.76, 0.67, 0.67, 
			0.76, 0.76, 0.85, 0.67, 0.76, 0.9, 0.85, 0.67, 0.76, 0.9, 0.85, 0.76, 0.67, 0.76, 1, 
			0.85, 0.85, 0.9, 1, 1, 0.9, 0.85, 0.76, 0.67, 0.67, 0.76, 0.85, 0.76, 0.67, 0.67]
			var fartSound: AudioStreamPlayer3D
			var rand = 1
			if currentFart == 14 or currentFart == 29 or currentFart == 44 or currentFart == 59:
				rand = 2

			match rand:
				1:
					fartSound = $Spatial2 / Spawner / BallStatic / Fart
				2:
					fartSound = $Spatial2 / Spawner / BallStatic / Fart3
			
			fartSound.play(randf() * 0.04)
			fartSound.seek(1)
			fartSound.pitch_scale = fartPitch[currentFart] + rand_range( - 0.015, 0.015)
			if rand == 1:
				fartSound.unit_db = rand_range( - 9, - 8) - 8
			else:
				fartSound.unit_db = rand_range( - 3, - 2) - 8
			currentFart += 1
			if currentFart > fartPitch.size() - 1:
				playVoice(1)
				currentFart = 0

			
		if event.is_action_pressed("number8"):
			OS.window_fullscreen = not OS.window_fullscreen
			get_tree().call_group("adstand", "changeText", "SET WINDOW SIZE", false, textUpdateDelay)
			
		if event.is_action_pressed("number9"):
			resetPressed = true
			get_tree().call_group("adstand", "changeText", "KEEP PRESSED TO RESET", false, textUpdateDelay)
	if event.is_action_released("number9"):
		resetPressed = false
				
	var canPressButton: bool = true
	if not $Spatial2 / Spawner / HandContainer / Hand.tutorialShown or $Spatial2 / Spawner / HandContainer / Hand.isGettingBoard:
		canPressButton = false
	if ((event is InputEventKey and not event.is_echo()) or event is InputEventScreenTouch or event is InputEventJoypadButton):
		if not (event.is_action("number1") or event.is_action("number2") or event.is_action("number3") or event.is_action("number4") or event.is_action("number5") or event.is_action("number6") or event.is_action("number7") or event.is_action("number8") or event.is_action("number9") or event.is_action("number0")):
			if event.is_pressed() and canPressButton:
				var a = InputEventAction.new()
				a.action = "player1"
				a.pressed = true
				Input.parse_input_event(a)
			#elif event.is_released():
			elif not event.is_pressed():
				var a = InputEventAction.new()
				a.action = "player1"
				a.pressed = false
				Input.parse_input_event(a)


func _on_FartTimer_timeout():
	currentFart = 0
