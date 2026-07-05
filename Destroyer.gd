extends Area








func _ready():
	pass







func _on_Destroyer_body_entered(body):
	
	body.queue_free()
	
