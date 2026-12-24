class_name MikeStage
extends ArenaStage
## One of Mike's stages, with helpers that spawn his attacks in arena space.

const WireCubeScene := preload("res://Src/Actors/Mike/Attacks/WireCube.tscn")
const EdgeWallScene := preload("res://Src/Actors/Mike/Attacks/EdgeWall.tscn")
const LoopCutScene := preload("res://Src/Actors/Mike/Attacks/LoopCut.tscn")
const ExtrudeScene := preload("res://Src/Actors/Mike/Attacks/Extrude.tscn")
const RenderTileScene := preload("res://Src/Actors/Mike/Attacks/RenderTile.tscn")
const WeaponScene := preload("res://Src/Actors/Mike/Attacks/Weapon.tscn")
const SlashScene := preload("res://Src/Actors/Mike/Attacks/Slash.tscn")
const WEAPON_DIR := "res://Assets/Sprites/Mike/weapons/"
## How far edge rows and loop cuts reach past the arena walls.
const OVERHANG := 30.0
const CUT_THICKNESS := 12.0
## Pixels between the blades of a row. With the weapons' narrowest hitbox, the
## player can't fit between neighbours, only through the row's gap.
const BLADE_SPACING := 32.0
## Seconds between the last keyframe going in and the volley playing back, and
## how long each weapon in it rattles before it flies.
const VOLLEY_PAUSE := 0.45
const VOLLEY_RATTLE := 0.15

## Every weapon sprite, and the long narrow ones among them (swords, spears,
## long axes, forks), loaded by the first of Mike's stages.
static var _weapons: Array[Texture2D] = []
static var _blades: Array[Texture2D] = []


func _ready() -> void:
	_load_weapons()
	super()


## A default cube flying from [param at] along [param direction].
func spawn_cube(at: Vector2, direction: Vector2, speed := 250.0) -> void:
	var cube := WireCubeScene.instantiate()
	cube.position = at
	cube.direction = direction
	cube.speed = speed
	arena.add_child(cube)


## A long weapon swung round [param pivot], from pointing at [param from_angle]
## to [param to_angle], reaching about [param reach] pixels. See Slash.gd for
## which way round it goes.
func spawn_slash(pivot: Vector2, from_angle: float, to_angle: float, reach := 300.0,
		warn_time := 0.7) -> void:
	var slash := SlashScene.instantiate()
	slash.texture = _blades.pick_random()
	slash.position = pivot
	slash.from_angle = from_angle
	slash.to_angle = to_angle
	slash.reach = reach
	slash.warn_time = warn_time
	arena.add_child(slash)


## Weapons put in at [param points] one at a time, every [param load_gap]
## seconds, each wearing a keyframe and turning to follow the player. Once the
## last is in, they play back: in the order they came, one flies at the player
## every [param fire_gap] seconds, aimed just before it goes. Returns once the
## last is in.
func spawn_keyframe_volley(points: Array[Vector2], load_gap := 0.3, fire_gap := 0.12,
		speed := 650.0) -> void:
	for i in points.size():
		var weapon := _new_weapon(points[i], _weapons.pick_random())
		weapon.hold_time = (points.size() - 1 - i) * load_gap + VOLLEY_PAUSE + i * fire_gap
		weapon.rattle_time = VOLLEY_RATTLE
		weapon.track_player = true
		weapon.keyframe = true
		weapon.speed = speed
		arena.add_child(weapon)
		await wait(load_gap)


## A ring of [param count] weapons closing round the player clockwise, one
## every [param load_gap] seconds, all pointing at where the player stood as it
## began. Once it is closed they rattle together for [param lock] seconds, then
## all fly in at once. Returns once the ring is closed.
func spawn_blade_ring(count := 8, radius := 180.0, load_gap := 0.08, lock := 0.5,
		speed := 450.0) -> void:
	var center := player_position()
	var first := randf() * TAU
	for i in count:
		var at := center + Vector2.from_angle(first + TAU * i / count) * radius
		var weapon := _new_weapon(at, _weapons.pick_random())
		weapon.direction = at.direction_to(center)
		weapon.hold_time = (count - 1 - i) * load_gap + lock
		weapon.rattle_time = lock
		weapon.quiet = i > 0
		weapon.speed = speed
		arena.add_child(weapon)
		await wait(load_gap)


## One blade copied across the arena, like Blender's Array modifier, hanging
## at height [param y] for [param hold] seconds and then dropping. The row is
## 20 blades long, with [param gap_size] of them missing from blade
## [param gap_index] (counting from 0 at the left). Blades 0 and 19 sit past
## the walls, so keep the gap within blades 1 to 18.
func spawn_blade_row(y: float, gap_index: int, gap_size := 3, hold := 0.6,
		speed := 220.0) -> void:
	var blade: Texture2D = _blades.pick_random()
	var span := ARENA_HALF_SIZE.x + OVERHANG
	var quiet := false
	for i in int(span * 2 / BLADE_SPACING) + 1:
		if i >= gap_index and i < gap_index + gap_size:
			continue
		var weapon := _new_weapon(Vector2(-span + i * BLADE_SPACING, y), blade)
		weapon.speed = speed
		weapon.hold_time = hold
		weapon.rattle_time = hold
		weapon.quiet = quiet
		arena.add_child(weapon)
		quiet = true


## A weapon at [param at], set up but not yet added to the arena.
func _new_weapon(at: Vector2, texture: Texture2D) -> Node:
	var weapon := WeaponScene.instantiate()
	weapon.position = at
	weapon.texture = texture
	return weapon


static func _load_weapons() -> void:
	if not _weapons.is_empty():
		return
	for file in ResourceLoader.list_directory(WEAPON_DIR):
		if not file.ends_with(".png"):
			continue
		var texture: Texture2D = load(WEAPON_DIR + file)
		_weapons.append(texture)
		if texture.get_height() >= 41 and texture.get_width() <= 18:
			_blades.append(texture)


## A row of vertices spanning the arena that sweeps from [param at] along
## [param direction], with [param gap_size] edges missing from edge
## [param gap_index]. Edges count from the left, or from the top for a row
## sweeping sideways; the end edges reach past the walls, so leave gaps inside.
func spawn_edge_wall(at: Vector2, direction: Vector2, gap_index: int, gap_size := 1,
		speed := 200.0) -> void:
	var wall := EdgeWallScene.instantiate()
	var sideways := direction.x != 0
	wall.position = at
	wall.direction = direction
	wall.speed = speed
	wall.gap_index = gap_index
	wall.gap_size = gap_size
	wall.rotation = PI / 2 if sideways else 0.0
	wall.length = ((ARENA_HALF_SIZE.y if sideways else ARENA_HALF_SIZE.x) + OVERHANG) * 2
	wall.vertex_count = 7 if sideways else 9
	arena.add_child(wall)


## A loop cut across the arena: a level line [param offset] pixels below the
## middle, or with [param vertical], an upright line that far to the right.
func spawn_loop_cut(offset: float, vertical := false, warn_time := 0.8) -> void:
	var cut := LoopCutScene.instantiate()
	if vertical:
		cut.position = Vector2(offset, 0)
		cut.size = Vector2(CUT_THICKNESS, (ARENA_HALF_SIZE.y + OVERHANG) * 2)
	else:
		cut.position = Vector2(0, offset)
		cut.size = Vector2((ARENA_HALF_SIZE.x + OVERHANG) * 2, CUT_THICKNESS)
	cut.warn_time = warn_time
	arena.add_child(cut)


## [param count] loop cuts at once, evenly spaced, leaving lanes between them.
func spawn_loop_cuts(count: int, vertical := false, warn_time := 0.9) -> void:
	var half := ARENA_HALF_SIZE.x if vertical else ARENA_HALF_SIZE.y
	for i in count:
		spawn_loop_cut(lerpf(-half, half, (i + 1.0) / (count + 1)), vertical, warn_time)


## A face extruded out of the [param wall] side of the arena (such as
## [constant Vector2.LEFT]), [param along] pixels from the middle of that wall.
func spawn_extrude(wall: Vector2, along: float, width := 160.0, depth := 300.0) -> void:
	var extrude := ExtrudeScene.instantiate()
	var across := Vector2(wall.y, wall.x).abs()
	extrude.position = wall * ARENA_HALF_SIZE + across * along
	extrude.rotation = (-wall).angle() - PI / 2
	extrude.width = width
	extrude.depth = depth
	arena.add_child(extrude)


## Renders [param tile] of a grid of [param tiles] laid over the arena.
func spawn_render_tile(tile: Vector2i, tiles: Vector2i, warn_time := 0.7) -> void:
	var render := RenderTileScene.instantiate()
	var size := ARENA_HALF_SIZE * 2 / Vector2(tiles)
	render.size = size
	render.position = -ARENA_HALF_SIZE + size * (Vector2(tile) + Vector2(0.5, 0.5))
	render.warn_time = warn_time
	arena.add_child(render)
