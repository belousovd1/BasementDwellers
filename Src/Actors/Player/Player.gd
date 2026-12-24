extends CharacterBody2D
## The heart the player steers around the arena.

## Emitted after every hit that gets through, with the remaining health.
signal hit(health: int)
signal died
## Emitted by the death animation when it ends.
signal death_animation_finished

@export var speed := 500.0
@export var max_health := 140

var health: int
var alive := true
var invincible := false
var _defending := true

@onready var _detector: Area2D = $ProjectileDetector
@onready var _animation_player: AnimationPlayer = $AnimationPlayer
@onready var _invincibility_timer: Timer = $InvTimer


func _ready() -> void:
	health = max_health


func set_defending(enabled: bool) -> void:
	_defending = enabled
	if not enabled:
		velocity = Vector2.ZERO


func _physics_process(_delta: float) -> void:
	if not alive or not _defending or not is_visible_in_tree():
		return
	velocity = Input.get_vector("left", "right", "up", "down") * speed
	move_and_slide()
	# Check ongoing contact too, including hazards entered during immunity.
	if not invincible:
		for area in _detector.get_overlapping_areas():
			if area is Projectile and not area.is_queued_for_deletion():
				take_hit(area.damage)
				break


## Damages the player, unless they are still invincible from the last hit or
## hidden (the arena is put away during the player's turn and dialogue).
func take_hit(damage: int) -> void:
	if invincible or not alive or not _defending or not is_visible_in_tree():
		return
	health = maxi(health - damage, 0)
	if health == 0:
		_die()
	else:
		_animation_player.play("Hit")
	invincible = true
	_invincibility_timer.start()
	hit.emit(health)


func _die() -> void:
	alive = false
	died.emit()
	_animation_player.play("death")


func _on_InvTimer_timeout() -> void:
	invincible = false


# Called from the end of the "death" animation.
func _on_death_animation_finished() -> void:
	death_animation_finished.emit()
