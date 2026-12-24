extends Projectile
## One of Mitch's kidney stones, dropped on the player. A pale shadow grows
## where it will land, blinking just before, while the stone tumbles down from
## above the screen, speeding up;
## it lands with a crunch and a puff of dust, sits there hurting anyone who
## touches it, then fades away. With [member shatter] it bursts into shards
## as it lands. Top-level, positioned on the screen.

const KidneyShardScene := preload("res://Src/Actors/Mitch/Attacks/KidneyShard.tscn")
## The shadow, pale so it shows up on the black floor, and its rim.
const SHADOW := Color(0.72, 0.72, 0.74)
## How far above its landing spot it starts falling.
const FALL_HEIGHT := 900.0
const DUST_TIME := 0.3
const FADE_TIME := 0.2
const SHARDS := 6
const SHARD_SPEED := 340.0

## Seconds from appearing to landing, and how long it then sits there.
@export var warn_time := 1.0
@export var rest_time := 0.5
## Whether it bursts into shards when it lands.
@export var shatter := false

var _time := 0.0
var _landed := false

@onready var _hitbox: CollisionShape2D = $CollisionShape2D
@onready var _crunch: AudioStreamPlayer = $Crunch


func _ready() -> void:
	_hitbox.disabled = true
	_update_sprite()


func _physics_process(delta: float) -> void:
	_time += delta
	if _time >= warn_time and not _landed:
		_land()
	if _time >= warn_time + rest_time + FADE_TIME:
		queue_free()
		return
	if _time >= warn_time + rest_time:
		modulate.a = 1.0 - (_time - warn_time - rest_time) / FADE_TIME
	_update_sprite()


func _land() -> void:
	_landed = true
	_hitbox.disabled = false
	_crunch.play()
	if not shatter:
		return
	for i in SHARDS:
		var shard := KidneyShardScene.instantiate()
		shard.top_level = true
		shard.position = global_position
		var angle := TAU * i / SHARDS + randf_range(-0.3, 0.3)
		shard.velocity = Vector2.from_angle(angle) * SHARD_SPEED * randf_range(0.8, 1.2)
		get_parent().add_child(shard)


func _update_sprite() -> void:
	var falling := 1.0 if _landed or warn_time <= 0 else _time / warn_time
	$Shadow.show_value(falling)
	$Rim.frame = $Shadow.frame
	$Shadow.self_modulate = Color(SHADOW, 0.15 + 0.3 * falling)
	var blink := falling < 0.6 or fmod(_time, 0.12) < 0.06
	$Rim.self_modulate = Color(Color.WHITE, 0.4 + 0.6 * falling) if blink and not _landed else $Shadow.self_modulate
	if not _landed:
		$Sprite2D.position.y = -FALL_HEIGHT * (1.0 - falling * falling)
		$Sprite2D.flip_h = fmod(_time, 0.2) < 0.1
		return

	var since := _time - warn_time
	$Sprite2D.position.y = PixelArt.SIZE if since < 0.08 else 0.0
	$Sprite2D.flip_h = false
	$Dust.visible = since < DUST_TIME
	if $Dust.visible:
		$Dust.show_value(since / DUST_TIME)
		$Dust.self_modulate.a = 1.0 - since / DUST_TIME
