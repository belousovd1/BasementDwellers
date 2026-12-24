extends "res://Src/SavedConfig.gd"
## How far the player has got, saved between sessions (autoload "Progress").
## Beating a boss unlocks the entrance of the boss after it, and the Load
## screen only offers entrances that are unlocked.

const PATH := "user://progress.cfg"
const SECTION := "unlocked"


func _ready() -> void:
	load_config(PATH)


## Unlocks [param scene] (a scene path such as a boss's entrance) and saves.
func unlock(scene: String) -> Error:
	if not is_unlocked(scene):
		change(SECTION, _key(scene), true)
	return save()


func is_unlocked(scene: String) -> bool:
	var value: Variant = _config.get_value(SECTION, _key(scene), false)
	return value is bool and value


## Saved by the scene's file name, which keeps the file readable.
func _key(scene: String) -> String:
	return scene.get_file().get_basename()
