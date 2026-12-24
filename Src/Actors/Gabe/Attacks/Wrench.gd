extends Projectile
## A wrench thrown end over end in a straight line: an open jaw at one end and
## a ring at the other. It frees itself once it is well off the screen.

## Radians per second it turns.
const SPIN := 11.0
## How far off the screen it can go before it is freed.
const SCREEN_MARGIN := 200.0

@export var speed := 420.0

var direction := Vector2.DOWN
var _turn := 0.0


func _physics_process(delta: float) -> void:
	position += direction.normalized() * speed * delta
	_turn += SPIN * delta
	$Sprite2D.show_angle(_turn)
	if not get_viewport_rect().grow(SCREEN_MARGIN).has_point(global_position):
		queue_free()
