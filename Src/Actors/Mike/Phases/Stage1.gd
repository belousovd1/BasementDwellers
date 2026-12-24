extends MikeStage
## Stage 1: medieval weapons out of an imported asset pack. Keyframed volleys
## that play back at the player, slashes, rings of weapons closing round the
## player, and rows of falling blades.

## Where each row of blades leaves its three-blade gap, counting from the left.
const ROW_GAPS: Array[int] = [3, 14, 7, 11]
## Where the volley's weapons go in above the arena, in order, outside in and
## clear of Mike's feet.
const VOLLEY_POINTS: Array[Vector2] = [
	Vector2(-260, -300), Vector2(260, -300), Vector2(-200, -300), Vector2(200, -300),
	Vector2(-140, -300), Vector2(140, -300),
]


func start() -> void:
	call_out("Let's import some assets.")
	await wait(1.5)
	resume()


func resume() -> void:
	# Weapons keyframed in on a slow beat, then played back in a rapid stream.
	call_out("Insert keyframe.")
	await spawn_keyframe_volley(VOLLEY_POINTS)
	call_out("Play.")
	await wait(2.2)

	# An overhead slash, one up from the floor, then scissors from both walls
	# that leave a lane down the middle.
	spawn_slash(Vector2(0, -250), PI, 0, 320)
	await wait(1.3)
	spawn_slash(Vector2(0, 250), 0, -PI, 320)
	await wait(1.3)
	spawn_slash(Vector2(-294, 0), -PI / 2, PI / 2, 230)
	spawn_slash(Vector2(294, 0), -PI / 2, -3 * PI / 2, 230)
	await wait(1.6)

	# Rings closing round the player with a quick tick, then all at once.
	for i in 2:
		await spawn_blade_ring()
		await wait(1.3)

	# Rows of one blade arrayed across the arena, each with its gap somewhere new.
	for gap in ROW_GAPS:
		spawn_blade_row(-300, gap)
		await wait(1.3)
	await wait(2.5)
	attacks_finished.emit()
