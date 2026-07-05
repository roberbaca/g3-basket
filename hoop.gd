extends Spatial

var line
var line2


func _ready():
	line = $LineRenderer


func _physics_process(delta):
	line.points.clear()
	line.points.append($Basket / Attach1.global_translation)
	line.points.append($Knots / Knot8.global_translation)
	line.points.append($Basket / Attach2.global_translation)

	line.points.append($Knots / Knot9.global_translation)
	line.points.append($Basket / Attach3.global_translation)
	
	line.points.append($Knots / Knot10.global_translation)
	line.points.append($Basket / Attach4.global_translation)
	
	line.points.append($Knots / Knot11.global_translation)
	line.points.append($Basket / Attach5.global_translation)
	
	line.points.append($Knots / Knot12.global_translation)
	line.points.append($Basket / Attach6.global_translation)
	
	line.points.append($Knots / Knot7.global_translation)
	line.points.append($Basket / Attach1.global_translation)

	line.points.append($Knots / Knot8.global_translation)
	line.points.append($Knots / Knot9.global_translation)
	line.points.append($Knots / Knot10.global_translation)
	line.points.append($Knots / Knot11.global_translation)
	line.points.append($Knots / Knot12.global_translation)
	line.points.append($Knots / Knot7.global_translation)
	line.points.append($Knots / Knot8.global_translation)

	line.points.append($Knots / Knot13.global_translation)
	line.points.append($Knots / Knot8.global_translation)
	
	line.points.append($Knots / Knot14.global_translation)
	line.points.append($Knots / Knot9.global_translation)
	
	line.points.append($Knots / Knot15.global_translation)
	line.points.append($Knots / Knot10.global_translation)
	
	line.points.append($Knots / Knot16.global_translation)
	line.points.append($Knots / Knot11.global_translation)
	
	line.points.append($Knots / Knot17.global_translation)
	line.points.append($Knots / Knot12.global_translation)
	
	line.points.append($Knots / Knot18.global_translation)
	line.points.append($Knots / Knot7.global_translation)
	line.points.append($Knots / Knot13.global_translation)
	
	line.points.append($Knots / Knot14.global_translation)
	line.points.append($Knots / Knot15.global_translation)
	line.points.append($Knots / Knot16.global_translation)
	line.points.append($Knots / Knot17.global_translation)
	line.points.append($Knots / Knot18.global_translation)

	line.points.append($Knots / Knot19.global_translation)
	
	line.points.append($Knots / Knot13.global_translation)
	line.points.append($Knots / Knot20.global_translation)
	
	line.points.append($Knots / Knot14.global_translation)
	line.points.append($Knots / Knot21.global_translation)

	line.points.append($Knots / Knot15.global_translation)
	line.points.append($Knots / Knot22.global_translation)
	
	line.points.append($Knots / Knot16.global_translation)
	line.points.append($Knots / Knot23.global_translation)
	
	line.points.append($Knots / Knot17.global_translation)
	line.points.append($Knots / Knot24.global_translation)
	line.points.append($Knots / Knot18.global_translation)
	
	line.points.append($Knots / Knot19.global_translation)
	line.points.append($Knots / Knot20.global_translation)
	line.points.append($Knots / Knot21.global_translation)
	line.points.append($Knots / Knot22.global_translation)
	line.points.append($Knots / Knot23.global_translation)
	line.points.append($Knots / Knot24.global_translation)
	line.points.append($Knots / Knot19.global_translation)


	line.points.append($Knots / Knot25.global_translation)
	line.points.append($Knots / Knot20.global_translation)
	
	line.points.append($Knots / Knot26.global_translation)
	line.points.append($Knots / Knot21.global_translation)
	
	line.points.append($Knots / Knot27.global_translation)
	line.points.append($Knots / Knot22.global_translation)
	
	line.points.append($Knots / Knot28.global_translation)
	line.points.append($Knots / Knot23.global_translation)
	
	line.points.append($Knots / Knot29.global_translation)
	line.points.append($Knots / Knot24.global_translation)
	
	line.points.append($Knots / Knot30.global_translation)
	line.points.append($Knots / Knot19.global_translation)
	line.points.append($Knots / Knot25.global_translation)
