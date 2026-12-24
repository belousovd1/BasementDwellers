extends Projectile
## A slice of ice cream cake shot out of a whole one: cookie crumb, vanilla,
## strawberry, fudge and whipped cream with a cherry on top. It flies in a
## straight line, wobbling, and frees itself once it is well off the screen.

## How far off the screen it can go before it is freed.
const SCREEN_MARGIN := 200.0

@export var speed := 380.0

var direction := Vector2.RIGHT
var _time := 0.0


func _physics_process(delta: float) -> void:
	_time += delta
	position += direction.normalized() * speed * delta
	$Sprite2D.position.y = roundf(sin(_time * 18.0)) * PixelArt.SIZE / 2
	$Sprite2D.flip_h = fmod(_time, 0.4) < 0.2
	if not get_viewport_rect().grow(SCREEN_MARGIN).has_point(global_position):
		queue_free()
