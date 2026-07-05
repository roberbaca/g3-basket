extends StaticBody

export var order: int = 0
export var type: int = 0


var currentAd: int = 0
var currentKofiAd: int = round(rand_range(0, 40))
var kofiChangeDelayer: int = 0
var kofiShown: bool = false

var showDuration: float = 10

var newText: String = ""
var longTextShow: int = 0

var adTexture: Texture

func updateText(text: String, long: int = 0) -> void :
	$Ad / ViewportMesh.get_surface_material(0).albedo_texture = $"../ViewportContainer".getTextureImg()
	$Ad / ViewportMesh.get_surface_material(0).uv1_offset.x = order * 0.23 - 0.2
	$Ad2 / ViewportMesh.get_surface_material(0).albedo_texture
	$Ad2 / ViewportMesh.get_surface_material(0).uv1_offset.x = $Ad / ViewportMesh.get_surface_material(0).uv1_offset.x
	
	
	$Ad / Tween.interpolate_property($Ad / Black.get_surface_material(0), "albedo_color:a", $Ad / Black.get_surface_material(0).albedo_color.a, 1, 0.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	
	$Ad / Tween.start()
	yield($Ad / Tween, "tween_all_completed")
	$Ad / Tween.interpolate_property($Ad / ViewportMesh.get_surface_material(0), "albedo_color:a", $Ad / ViewportMesh.get_surface_material(0).albedo_color.a, 1, 0.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Ad / Tween.start()
	if long == 0:
		$Ad / Timer.start(3)
	elif long == 1:
		$Ad / Timer.start(6)
	elif long == 2:
		$Ad / Timer.start(12)
	elif long == 3:
		$Ad / Timer.start(999)
	yield($Ad / Timer, "timeout")
	$Ad / Tween.interpolate_property($Ad / ViewportMesh.get_surface_material(0), "albedo_color:a", $Ad / ViewportMesh.get_surface_material(0).albedo_color.a, 0, 0.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Ad / Tween.start()
	yield($Ad / Tween, "tween_all_completed")
	$Ad / Tween.interpolate_property($Ad / Black.get_surface_material(0), "albedo_color:a", $Ad / Black.get_surface_material(0).albedo_color.a, 0, 0.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Ad / Tween.start()
	

func changeText(text: String, long: int = 0, delay: float = 0.6) -> void :
	var pre: String = ""
	var suf: String = ""
	var word: String = text
	$"../ViewportContainer/Viewport/AdText".bbcode_text = pre
	
	$"../ViewportContainer/Viewport/AdText".bbcode_text += word + "       "
	$"../ViewportContainer/Viewport/AdText".bbcode_text += suf
	$UpdateTextTimer.start(delay)
	newText = text
	longTextShow = long










func _ready():
	
	$Ad.texture = preload("res://ad2.png")
	$Ad2.texture = preload("res://ad2.png")
	if type == 1:
		$Ad.texture = preload("res://ad.png")
		$Ad2.texture = preload("res://ad.png")
	$KofiAd.texture = preload("res://adsupporters.png")
	$KofiAd2.texture = $KofiAd.texture
	
	
	changeAd()
	$Timer.start(rand_range(0, 0.1))
	
	changeText("Otto's Basketball Game", true)

func changeAd() -> void :

	currentAd += 1
	if kofiChangeDelayer == 2:
		currentKofiAd -= 1
		
	if kofiShown:
		kofiShown = false

		currentKofiAd += 1
		
	if kofiChangeDelayer == 5:
		kofiShown = true
		kofiChangeDelayer = 0

		currentKofiAd += 1
	
	kofiChangeDelayer += 1


	
	
	
	$Tween.interpolate_property($Ad, "region_rect", $Ad.region_rect, Rect2(0, currentAd * - 80, 216, 80), 1.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Tween.interpolate_property($Ad2, "region_rect", $Ad2.region_rect, Rect2(0, currentAd * - 80, 216, 80), 1.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Tween.interpolate_property($KofiAd, "region_rect", $KofiAd.region_rect, Rect2(0, currentKofiAd * - 80, 216, 80), 1.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Tween.interpolate_property($KofiAd2, "region_rect", $KofiAd2.region_rect, Rect2(0, currentKofiAd * - 80, 216, 80), 1.5, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
	$Tween.start()


func _on_Timer_timeout():
	changeAd()
	$Timer.start(showDuration)
	
func _process(delta):



	
	$Ad / ViewportMesh.get_surface_material(0).uv1_offset.x += 0.12 * delta
	


func _on_UpdateTextTimer_timeout():
	updateText(newText, longTextShow)
