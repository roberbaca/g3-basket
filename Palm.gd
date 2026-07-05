extends RigidBody



var target_position = Vector3(0, 0, 0)

var force_strength = 50.0

func _physics_process(delta):
	force_strength = 60.0
	
	target_position = $"../Spatial2/Spawner/HandContainer/Hand/Palm".global_translation
	
	
	var direction = target_position - global_transform.origin
	
	var distance = direction.length()

	
	if distance > 0:
		direction = direction.normalized()

		
		var force = direction * force_strength
		
		apply_impulse(Vector3.ZERO, force * delta)

		
		apply_impulse(Vector3.ZERO, - get_linear_velocity() * 0.7)
