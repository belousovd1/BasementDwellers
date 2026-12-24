class_name Tire
extends Bouncer
## A loose tyre bouncing off the arena walls, its rim turning as it rolls.

var _turn := 0.0


func _init() -> void:
	radius = 8 * PixelArt.SIZE


## Roll: the rim turns with the distance travelled sideways.
func _moved(delta: float) -> void:
	_turn += _velocity.x / radius * delta
	$Sprite2D.show_angle(_turn)
