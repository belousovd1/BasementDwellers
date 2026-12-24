extends Projectile
## One of Mike's medieval weapons (Assets/Sprites/Mike/weapons), redrawn in
## black and white, flying head first in a straight line. It can hang where it
## was spawned for [member hold_time] seconds first, turning to track the
## player if [member track_player], and rattling for the last
## [member rattle_time] of them as a warning. While it hangs it can wear a
## Blender keyframe. It frees itself once it is well off the screen.

## How far off the screen it can go before it is freed.
const SCREEN_MARGIN := 200.0
## The narrowest its hitbox gets, so a row of thin blades leaves no gap the
## player could slip through.
const MIN_HITBOX_WIDTH := 12.0
## Blender's keyframe diamond, drawn upright just past the weapon's pommel.
const KEYFRAME: Array[String] = [
	"  #  ",
	" #.# ",
	"#...#",
	" #.# ",
	"  #  ",
]
const KEYFRAME_PALETTE := {"#": PixelArt.WHITE, ".": PixelArt.GREY}

## Drawn pointing up, head at the top, like every sprite in the set.
@export var texture: Texture2D
@export var speed := 250.0
## Screen pixels per pixel of the sprite.
@export var pixel_scale := 2.0
## Seconds it hangs where it was spawned before it flies.
@export var hold_time := 0.0
## For this many seconds at the end of its hold, it stops tracking and rattles.
@export var rattle_time := 0.0
## Whether it turns to point at the player while it hangs, and flies at them.
@export var track_player := false
@export var keyframe := false
## Whether it stays silent as it sets off, so a group only whooshes once.
@export var quiet := false

var direction := Vector2.DOWN


func _ready() -> void:
	$Sprite2D.texture = texture
	$Sprite2D.scale = Vector2.ONE * pixel_scale
	var size := texture.get_size() * pixel_scale
	($CollisionShape2D.shape as RectangleShape2D).size = Vector2(
			maxf(size.x * 0.6, MIN_HITBOX_WIDTH), size.y * 0.85)
	if track_player:
		_aim()
	rotation = direction.angle() + PI / 2
	if hold_time <= 0:
		_set_off()


func _process(delta: float) -> void:
	if hold_time > 0:
		hold_time -= delta
		var rattling := hold_time <= rattle_time
		if track_player and not rattling:
			_aim()
		$Sprite2D.position.x = randi_range(-1, 1) * pixel_scale if rattling else 0.0
		if hold_time <= 0:
			$Sprite2D.position.x = 0
			_set_off()
		queue_redraw()
		return
	position += direction * speed * delta
	if not get_viewport_rect().grow(SCREEN_MARGIN).has_point(global_position):
		queue_free()


func _draw() -> void:
	if not keyframe or hold_time <= 0:
		return
	draw_set_transform(Vector2(0, texture.get_height() * pixel_scale / 2 + 16), -rotation)
	PixelArt.bitmap(self, KEYFRAME, -PixelArt.bitmap_size(KEYFRAME) / 2, KEYFRAME_PALETTE)


func _aim() -> void:
	var player := get_tree().get_first_node_in_group("player") as Node2D
	direction = global_position.direction_to(player.global_position)
	rotation = direction.angle() + PI / 2


func _set_off() -> void:
	if not quiet:
		$Sound.play()
