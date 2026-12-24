extends Node
## Shared by the settings and progress autoloads. Changes survive scene switches
## and are only marked saved after a verified temporary file replaces the old one.

var _config := ConfigFile.new()
var _path: String
var _dirty := false
var _load_error := OK
var _retry := Timer.new()
var _warning: Label


func load_config(path: String) -> void:
	_path = path
	_retry.wait_time = 5.0
	_retry.timeout.connect(save)
	add_child(_retry)
	_load_error = _config.load(_path)
	if _load_error == ERR_FILE_NOT_FOUND:
		_load_error = OK
	elif _load_error != OK:
		_config.clear()
		push_warning("Cannot read %s (%s)" % [_path, error_string(_load_error)])


func change(section: String, key: String, value: Variant) -> void:
	_config.set_value(section, key, value)
	_dirty = true


func save() -> Error:
	if not _dirty:
		return OK
	var error := _write()
	if error == OK:
		_dirty = false
		_retry.stop()
		if _warning:
			_warning.hide()
	elif is_inside_tree() and _retry.is_stopped():
		push_warning("Cannot save %s (%s), retrying" % [_path, error_string(error)])
		_retry.start()
		_show_warning()
	return error


func _write() -> Error:
	if _load_error != OK:
		# Never replace an unreadable file with defaults. If it is accessible
		# again, merge our changes, or preserve malformed data for recovery.
		var previous := ConfigFile.new()
		var error := previous.load(_path)
		if error == OK:
			for section in _config.get_sections():
				for key in _config.get_section_keys(section):
					previous.set_value(section, key, _config.get_value(section, key))
			_config = previous
		elif error == ERR_PARSE_ERROR:
			error = DirAccess.copy_absolute(_path, _path + ".bak")
			if error != OK:
				return error
		elif error != ERR_FILE_NOT_FOUND:
			return error
		_load_error = OK

	var temp := _path + ".tmp"
	var result := _config.save(temp)
	if result != OK:
		return result
	var check := ConfigFile.new()
	if check.load(temp) != OK or check.encode_to_text() != _config.encode_to_text():
		return ERR_FILE_CANT_WRITE
	return DirAccess.rename_absolute(temp, _path)


func _show_warning() -> void:
	if not _warning:
		var overlay := CanvasLayer.new()
		overlay.layer = 100
		add_child(overlay)
		_warning = Label.new()
		_warning.text = "%s could not be saved. Retrying..." % name
		_warning.position = Vector2(24, 24 if name == "Progress" else 72)
		_warning.add_theme_font_size_override("font_size", 30)
		_warning.add_theme_constant_override("outline_size", 6)
		overlay.add_child(_warning)
	_warning.show()


func _exit_tree() -> void:
	if _dirty:
		var error := _write()
		if error != OK:
			push_error("Unsaved changes to %s (%s)" % [_path, error_string(error)])
