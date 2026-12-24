extends Projectile
## An Apple logo flying in a straight line, in white or, with [member rainbow],
## in the old six-stripe rainbow. It frees itself once it is well off the
## screen.

## How far off the screen it can go before it is freed.
const SCREEN_MARGIN := 200.0

@export var speed := 260.0
@export var rainbow := false

var direction := Vector2.DOWN


func _physics_process(delta: float) -> void:
	position += direction.normalized() * speed * delta
	if not get_viewport_rect().grow(SCREEN_MARGIN).has_point(global_position):
		queue_free()


func _ready() -> void:
	$Sprite2D.frame = 1 if rainbow else 0
