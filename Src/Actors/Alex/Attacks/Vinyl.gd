extends Bouncer
## A vinyl record bouncing off the arena walls, spinning: black grooves round a
## coloured label.

const SPIN := 5.0

@export var label_color := Color("e8417a")

var _turn := 0.0


func _init() -> void:
	radius = 9 * PixelArt.SIZE


func _ready() -> void:
	super()
	$Label.self_modulate = label_color


func _moved(delta: float) -> void:
	_turn += SPIN * delta
	$Sprite2D.show_angle(_turn)
