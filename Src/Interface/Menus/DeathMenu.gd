class_name DeathMenu
extends Control
## Shown on death. The ending inherits this scene with Restart disabled.
## Restart goes straight back into the last fight.

## The fight Restart goes back to. Each fight sets it when it starts.
static var fight_scene := "res://Src/Interface/Main.tscn"


func _on_Restart_pressed() -> void:
	if not $Restart.disabled:
		get_tree().change_scene_to_file(fight_scene)


func _on_Quit_pressed() -> void:
	get_tree().quit()
