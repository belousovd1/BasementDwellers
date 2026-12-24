class_name BossStage
extends Node2D
## One phase of a boss fight.
##
## A stage plays a scripted round of attacks and then emits
## [signal attacks_finished] so the player can take their turn. Main calls
## [method resume] afterwards to start the next round.
##
## Projectiles are spawned as children of the stage, which is a child of the
## boss, so their positions are in the boss's coordinate space.

signal attacks_finished


func _ready() -> void:
	start()


## The stage's opening. By default it is just the first round of attacks.
func start() -> void:
	resume()


## Plays one round of attacks, ending with [signal attacks_finished].
func resume() -> void:
	pass


## Clear surviving hazards even if the next round starts in the same stage.
func finish_round() -> void:
	for area in find_children("*", "Area2D", true, false):
		if area is Projectile:
			area.retire()
	on_player_turn_started()


## Called when the player's attack bar appears.
func on_player_turn_started() -> void:
	pass


## Called after the player's attack, before [method resume], if the boss survived.
func on_player_turn_ended(_boss_health: int) -> void:
	pass


## Waits [param seconds]. The timer is a child of the stage, so if the stage is
## freed mid-round the waiting attack sequence is simply dropped.
## Keep attack timing and projectile motion on the same fixed clock.
func wait(seconds: float) -> void:
	var timer := Timer.new()
	timer.one_shot = true
	timer.wait_time = seconds
	timer.process_callback = Timer.TIMER_PROCESS_PHYSICS
	add_child(timer)
	timer.start()
	await timer.timeout
	timer.queue_free()
