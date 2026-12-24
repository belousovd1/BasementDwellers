extends Node2D
## Blender's 3D cursor: a red and white ring with crosshairs. It drifts towards
## [member target], and while it is locked it stops and blinks, marking where
## the next cube will be added. It doesn't hurt by itself.

## Seconds the cursor is shown, then hidden, while it blinks.
const BLINK := 0.08

@export var speed := 160.0

## Where the cursor drifts towards, in its parent's coordinates.
var target := Vector2.ZERO
var _locked := false
var _time := 0.0

@onready var _lock_sound: AudioStreamPlayer = $LockSound


func _physics_process(delta: float) -> void:
	_time += delta
	if not _locked:
		position = position.move_toward(target, speed * delta)
	$Sprite2D.visible = not _locked or fmod(_time, BLINK * 2) < BLINK


## Stops the cursor where it is and starts it blinking.
func lock() -> void:
	_locked = true
	_time = 0.0
	_lock_sound.play()


func unlock() -> void:
	_locked = false
