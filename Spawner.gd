extends Spatial

var delayer: float = 0
var game: Node

var ball: PackedScene = preload("res://Ball.tscn")



func _ready():
	game = get_tree().root.get_node("Game")

	
func spawn(isPink: bool = false) -> void :

	var b = ball.instance()
	b.spawner = self
	get_parent().get_parent().add_child(b)
	b.global_transform = $BallStatic.global_transform
	b.global_rotation.x = - 0.24
	b.chooseColor(isPink)
	
	$"../..".balls.append(b)
	var maxBalls: int = 20
	if game.quality == 1:
		maxBalls = 10
	if $"../..".balls.size() > maxBalls:
		$"../..".balls[0].destroy()
		$"../..".balls.remove(0)


	$HandContainer / Hand.setFollow(b)
	

	

	
func _process(delta):
	$BallStatic.translation.y = - 0.008 + $HandContainer / Hand.distMod * 0.5
