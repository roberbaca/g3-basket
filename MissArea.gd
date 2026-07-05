extends Area








func _ready():
	pass







func _on_MissArea_body_entered(body):
	if body.is_in_group("ball"):
		body.doMiss()
