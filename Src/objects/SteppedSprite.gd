extends Sprite2D
## The first value that displays each frame, sorted from zero. The frames
## run left to right, then top to bottom. Uneven steps keep details snapped
## to the pixel grid as a sprite turns or grows.
@export var frame_starts: PackedFloat64Array


func show_angle(radians: float) -> void:
	show_value(fposmod(radians, TAU))


func show_value(value: float) -> void:
	frame = maxi(0, frame_starts.bsearch(value, false) - 1)
