extends Spatial

var number: int = 0
var singlesReady: bool = true
var tensReady: bool = true



func _ready():
	pass
	







func addOne() -> void :
	number += 1
	doFlips()
	
func reset() -> void :
	number = 0
	doFlips()
		
func doFlipEnd(isSingles: bool = false) -> void :
	if isSingles:
		singlesReady = true
	else:
		tensReady = true
		
func doFlips() -> void :
	singlesReady = false
	tensReady = false
	
	if int(abs(number / 10)) % 10 > $Tens.number or (int(abs(number / 10)) % 10 == 0 and $Tens.number == 9):
		$Tens.flip()
	else:
		while $Tens.number > abs(number % 100):
			$TimerTens.start(0.07)
			$Tens.flip($Tens.number != 9)
			yield($TimerTens, "timeout")
			
	if abs(number % 10) > $Singles.number or (abs(number % 10) == 0 and $Singles.number == 9):
		$Singles.flip()
	else:
		while $Singles.number > abs(number % 10):
			$TimerSingles.start(0.07)
			$Singles.flip($Singles.number != 9)
			yield($TimerSingles, "timeout")
			

		
	








func _on_TimerSingles_timeout():
	pass


func _on_TimerTens_timeout():
	pass
