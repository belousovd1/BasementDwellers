extends Node2D
## A musical staff across the arena: five lines and a treble clef. It fades in,
## stays for [member duration] seconds and fades away. It doesn't hurt by
## itself; it shows the lines that notes will slide along.

## Heights of the five lines, top to bottom, in arena space.
const LINES: Array[float] = [-160, -80, 0, 80, 160]
const FADE_TIME := 0.4

## Half the staff's length, in pixels.
@export var half_length := 304.0
@export var duration := 4.0

var _time := 0.0


func _ready() -> void:
	$Sprite2D.position.x = -half_length - ($Sprite2D.texture.get_width() / 2.0 + 1) * PixelArt.SIZE
	modulate.a = 0.0


func _physics_process(delta: float) -> void:
	_time += delta
	if _time > duration + FADE_TIME:
		queue_free()
	modulate.a = clampf(minf(_time, duration + FADE_TIME - _time) / FADE_TIME, 0, 1)


func _draw() -> void:
	for y in LINES:
		PixelArt.line(self, Vector2(-half_length, y), Vector2(half_length, y), PixelArt.GREY, 1, 4)
