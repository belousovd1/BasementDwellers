extends Projectile
## A giant bubble rolling slowly across the arena, like the one a certain band
## rolls over its crowds. It bobs as it goes and frees itself once it is well
## off the screen.

const BOB := 12.0
const SCREEN_MARGIN := 300.0
## The shimmer makes one circuit in four thirds of a second.
const SHIMMER_FRAMES := 160

@export var speed := 140.0

var direction := Vector2.RIGHT
var _path_point := Vector2.ZERO
var _time := 0.0


func _ready() -> void:
	_path_point = position


func _physics_process(delta: float) -> void:
	_time += delta
	_path_point += direction.normalized() * speed * delta
	position = _path_point + Vector2(0, sin(_time * 2.0) * BOB)
	$Sprite2D.frame = floori(_time * SHIMMER_FRAMES * 0.75) % SHIMMER_FRAMES
	if not get_viewport_rect().grow(SCREEN_MARGIN).has_point(global_position):
		queue_free()
