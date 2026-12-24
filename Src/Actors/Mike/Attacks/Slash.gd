extends Projectile
## One of Mike's weapons, redrawn in black and white, swung round a pivot (the
## slash's position). For [member warn_time] a dashed outline marks the sector
## it will sweep, blinking faster as the swing nears, while the weapon flickers
## in and draws back. Then it swings through in [member swing_time], leaving a
## white crescent smear, and flickers out. Only the swing hurts: the hitbox is
## the slice of the sector swept since the last physics frame, so even a swing
## this fast can't skip over the player.

## Seconds the smear trails behind the weapon.
const TRAIL_TIME := 0.1
## How far the weapon draws back before it swings, in radians.
const WINDUP := 0.35
## How far in from the tip the smear reaches, as a share of the weapon's length.
const SMEAR_DEPTH := 0.55
## Seconds it flickers as it appears, and as it goes after the swing.
const APPEAR_TIME := 0.15
const VANISH_TIME := 0.25
const FLICKER := 0.04

## Drawn pointing up, head at the top, like every sprite in the set.
@export var texture: Texture2D
## Roughly how far the weapon reaches from the pivot, in pixels. Its sprite is
## scaled up by a whole number to the length nearest this.
@export var reach := 300.0
## Where the weapon points, as angles from the pivot, before and after the
## swing. It swings from one number to the other, so 0 to PI passes through
## PI / 2 (down) and 0 to -PI passes through -PI / 2 (up).
@export var from_angle := PI
@export var to_angle := 0.0
@export var warn_time := 0.7
@export var swing_time := 0.25

var _time := 0.0
var _length := 0.0
var _angle := 0.0
## Where the weapon pointed at the last physics frame.
var _shape_angle := 0.0

@onready var _sprite: Sprite2D = $Sprite2D
@onready var _hitbox: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	var pixel_scale := maxf(roundf(reach / texture.get_height()), 1)
	_length = texture.get_height() * pixel_scale
	_sprite.texture = texture
	_sprite.scale = Vector2.ONE * pixel_scale
	_sprite.offset = Vector2(-texture.get_width() / 2.0, -texture.get_height())
	_hitbox.disabled = true
	_angle = _angle_at(0)
	_shape_angle = _angle
	_update_sprite()


func _process(delta: float) -> void:
	var was_swinging := _time >= warn_time
	_time += delta
	if _time >= warn_time and not was_swinging:
		$Sound.play()
	_angle = _angle_at(_time)
	_update_sprite()
	if _time >= warn_time + swing_time + VANISH_TIME:
		queue_free()
	queue_redraw()


func _physics_process(_delta: float) -> void:
	var swept := _time >= warn_time and absf(_angle - _shape_angle) > 0.001
	_hitbox.disabled = not swept
	if swept:
		var points := PackedVector2Array([Vector2.ZERO])
		for i in 5:
			points.append(Vector2.from_angle(lerpf(_shape_angle, _angle, i / 4.0)) * _length)
		(_hitbox.shape as ConvexPolygonShape2D).set_point_cloud(points)
	_shape_angle = _angle


func _draw() -> void:
	if _time < warn_time:
		var blink := lerpf(0.25, 0.08, _time / warn_time)
		if fmod(_time, blink * 2) < blink:
			_dashed_arc(from_angle, to_angle)
			PixelArt.line(self, Vector2.ZERO, Vector2.from_angle(from_angle) * _length,
					PixelArt.GREY, 1, 3)
			PixelArt.line(self, Vector2.ZERO, Vector2.from_angle(to_angle) * _length,
					PixelArt.GREY, 1, 3)
		return
	# The smear: deepest right behind the weapon, thinning to nothing at its
	# tail. Its spokes are two pixels thick so that neighbours leave no holes.
	var tail := _angle_at(maxf(_time - TRAIL_TIME, warn_time))
	var steps := ceili(absf(_angle - tail) * _length / PixelArt.SIZE)
	for i in steps:
		var along := float(i) / steps
		var direction := Vector2.from_angle(lerpf(_angle, tail, along))
		var inner := lerpf(_length * (1 - SMEAR_DEPTH), _length, along)
		PixelArt.line(self, direction * inner, direction * _length, PixelArt.WHITE, 2)


## The angle the weapon points at [param time] seconds after it appeared.
func _angle_at(time: float) -> float:
	var drawn_back := from_angle - signf(to_angle - from_angle) * WINDUP
	if time < warn_time:
		return lerpf(from_angle, drawn_back, ease(time / warn_time, 0.4))
	var swing := clampf((time - warn_time) / swing_time, 0, 1)
	return lerpf(drawn_back, to_angle, 1 - pow(1 - swing, 3))


func _update_sprite() -> void:
	_sprite.rotation = _angle + PI / 2
	var flickering := _time < APPEAR_TIME or _time > warn_time + swing_time
	_sprite.visible = not flickering or fmod(_time, FLICKER * 2) < FLICKER


func _dashed_arc(from: float, to: float) -> void:
	var steps := ceili(absf(to - from) * _length / PixelArt.SIZE)
	for i in steps + 1:
		@warning_ignore("integer_division")
		if (i / 3) % 2 == 0:
			PixelArt.dot(self, Vector2.from_angle(lerpf(from, to, float(i) / steps)) * _length,
					PixelArt.GREY)
