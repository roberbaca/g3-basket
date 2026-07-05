extends RigidBody

var volMod: float = 0
var game: Node
var rimSoundsPlayed: int = 0



func _ready():
	game = get_tree().root.get_node("Game")
	
func _physics_process(delta):
	if volMod > 0:
		volMod -= 1 * delta
	if volMod < 0:
		volMod = 0


func _integrate_forces(state):
	if state.get_contact_count() > 0:
		for c in state.get_contact_count():
			var collider = state.get_contact_collider_object(c)
			if collider.is_in_group("ball"):
				collider.hasHitRim = true
			
			var impactForce: float = abs(state.get_contact_impulse(c))
			
			var contactPoint = state.get_contact_collider_position(c)
			var distFromLoopStem: float = collider.global_translation.z - global_translation.z
			
			
			if impactForce > 0.2 and not $Rim1.playing and not $Rim2.playing and rimSoundsPlayed < 3:
				rimSoundsPlayed += 1
				
				var randSound: int = round(rand_range(1, 1))
				
				var rimSound: AudioStreamPlayer3D











				
				if distFromLoopStem > 0.7:
				
					rimSound = $Rim1
				else:
					rimSound = $Rim2
				
				rimSound.play()
				rimSound.pitch_scale = max(0.1, 1.23 - impactForce * 0.001) - 0.1
				rimSound.unit_db = clamp( - 25 + impactForce * 1 - 5 * volMod - 4 + distFromLoopStem * 3, - 25, - 10) - 10
				
				
				rimSound.seek(rand_range(0, min(0.15, 0.15 - impactForce * 0.05)))
				
				volMod = 1
				
				if impactForce > 2 and game.lightsOn:
					collider.get_node("CPUParticles2").emitting = true
					collider.get_node("CPUParticles2").global_translation = contactPoint
				
				break


func _on_Area_body_entered(body):
	if body.is_in_group("ball"):
		if not body.hasScored and body.canScore:
			get_tree().root.get_node("Game").addScore(body)
			if body.hasHitWall:
				game.bankshots += 1
			if body.hasHitRim:
				game.rimshots += 1
			


func _on_Area2_body_entered(body):
	if body.is_in_group("ball"):
		body.canScore = true
