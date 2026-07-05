extends ViewportContainer

var viewportTexImg: Texture
var readyToRedo: bool = true


func _ready():
	pass


func getTextureImg() -> Texture:
	if readyToRedo:
		
		var vp = $Viewport
		var img = vp.get_texture().get_data()
		img.lock()
		viewportTexImg = ImageTexture.new()
		viewportTexImg.create_from_image(img)
		viewportTexImg.set_flags(Texture.FLAG_REPEAT | Texture.FLAG_FILTER)
		img.unlock()
		readyToRedo = false
		$Timer.start(0.2)
	return viewportTexImg


func _on_Timer_timeout():
	readyToRedo = true
