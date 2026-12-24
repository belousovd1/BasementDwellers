extends Projectile
## A road roller dropped from the sky. Its shadow grows where it will land, then
## it falls, slams down and hurts while it sits there, and finally fades away.

## How long the fall takes, from how high it starts, and how long it takes to
## fade once it has done its damage.
const FALL_TIME := 0.2
const FALL_HEIGHT := 900.0
const FADE_TIME := 0.3

## Seconds the shadow warns before the roller lands, and that it sits there.
@export var warn_time := 1.0
@export var hold_time := 0.6

var _time := 0.0

@onready var _size: Vector2 = $Sprite2D.texture.get_size() * PixelArt.SIZE
@onready var _hitbox: CollisionShape2D = $CollisionShape2D
@onready var _impact_sound: AudioStreamPlayer = $Sound


func _ready() -> void:
	(_hitbox.shape as RectangleShape2D).size = _size - Vector2(16, 24)
	_hitbox.position.y = 8
	_hitbox.disabled = true


func _physics_process(delta: float) -> void:
	var was_landed := _time >= warn_time
	_time += delta
	if _time >= warn_time and not was_landed:
		_hitbox.disabled = false
		_impact_sound.play()
	if _time >= warn_time + hold_time:
		_hitbox.disabled = true
	if _time >= warn_time + hold_time + FADE_TIME:
		queue_free()
	var drop := clampf((warn_time - _time) / FALL_TIME, 0, 1)
	$Sprite2D.visible = drop < 1.0
	$Sprite2D.position.y = -FALL_HEIGHT * drop * drop
	modulate.a = 1.0 - clampf((_time - warn_time - hold_time) / FADE_TIME, 0, 1)
	$Shadow.show_value(_time / warn_time if warn_time > 0 else 1.0)
