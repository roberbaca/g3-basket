extends Spatial


var game: Node


func _ready():
	game = get_tree().root.get_node("Game")

func updateBoard() -> void :
	$Throws.text = str(game.throws)
	$Baskets.text = str(game.score)
	$Misses.text = str(game.misses)
	$CurrentStreak.text = str(game.streak)
	$BestStreak.text = str(game.bestStreak)
	$Hoopies.text = str(game.hoopies)
	$Rimshots.text = str(game.rimshots)
	$Bankshots.text = str(game.bankshots)
	$Airballs.text = str(game.airballs)
	$HardShots.text = str(game.hardshots)
	$HardShotsPercent.text = str(game.hardshots * 100 / max(game.hardshotsTotal, 1)) + "%"
	
