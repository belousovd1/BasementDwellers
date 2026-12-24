class_name DialogueBox
extends Control
## A conversation shown one line at a time, typed out letter by letter with a
## bleep per letter. Accept finishes the current line at once, or moves on to
## the next one. Emits [signal finished] and frees itself after the last line.
##
## [member dialogue_path] points to a JSON array of lines such as
## [code]{"name": "Mitch", "text": "Hi [color=red]kid[/color].", "time": ".05"}[/code],
## where "text" may use BBCode and "time" is the delay per letter in seconds.
## A line may also have an "event" string, which is sent with [signal line_event]
## as the line starts, for the scene to react to.

signal finished
signal line_event(event: String)

## Each speaker's head: the sheet it is cut from and the region of it to show.
const PORTRAITS := {
	"Mitch": [preload("res://Assets/Sprites/Mitch/Mitch_head.png"), Rect2(0, 0, 52, 51)],
	"Mike": [preload("res://Assets/Sprites/Mike/mike.png"), Rect2(29, 5, 36, 36)],
	"Gabe": [preload("res://Assets/Sprites/Gabe/gabe_head.png"), Rect2(0, 0, 30, 32)],
	"Rafi": [preload("res://Assets/Sprites/Rafi/rafi.png"), Rect2(27, 0, 40, 40)],
	"Alex": [preload("res://Assets/Sprites/Alex/alex.png"), Rect2(30, 0, 40, 40)],
}

@export_file("*.json") var dialogue_path := ""

var _lines: Array = []
var _line_index := -1
var _typing := false
var _skip_requested := false

@onready var _speaker: RichTextLabel = $Panel/Name
@onready var _portrait: TextureRect = $Panel/Portait
@onready var _text: RichTextLabel = $Panel/DialogueText
@onready var _next_indicator: CanvasItem = $Panel/NextIndicator
@onready var _bleep: AudioStreamPlayer = $Panel/Bleep
@onready var _letter_timer: Timer = $LetterTimer


func _ready() -> void:
	_text.install_effect(RageEffect.new())
	_lines = _read_dialogue()
	if _lines.is_empty():
		# Callers start awaiting finished immediately after add_child returns.
		set_process_unhandled_input(false)
		_finish.call_deferred()
		return
	_show_next_line()


func _read_dialogue() -> Array:
	var file := FileAccess.open(dialogue_path, FileAccess.READ) if dialogue_path else null
	if not file:
		push_warning("Cannot open dialogue '%s'" % dialogue_path)
		return []
	var json := JSON.new()
	if json.parse(file.get_as_text()) != OK:
		push_warning("%s line %d: %s" % [dialogue_path, json.get_error_line(), json.get_error_message()])
		return []
	if not json.data is Array or json.data.is_empty():
		push_warning("Expected a nonempty dialogue array in %s" % dialogue_path)
		return []
	var valid := []
	for i in json.data.size():
		var line: Variant = json.data[i]
		if _valid_line(line):
			valid.append(line)
		else:
			push_warning("Skipping invalid entry %d in %s" % [i + 1, dialogue_path])
	return valid


func _valid_line(line: Variant) -> bool:
	if not line is Dictionary or not line.get("name") is String or not line.get("text") is String:
		return false
	if line.name.strip_edges().is_empty() or line.text.strip_edges().is_empty():
		return false
	if not line.get("event", "") is String:
		return false
	var delay: Variant = line.get("time")
	if delay is String and delay.is_valid_float():
		delay = delay.to_float()
	return (delay is int or delay is float) and is_finite(delay) and delay > 0


func _finish() -> void:
	set_process_unhandled_input(false)
	finished.emit()
	queue_free()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("ui_accept"):
		return
	if _typing:
		_skip_requested = true
	else:
		_show_next_line()


func _show_next_line() -> void:
	_line_index += 1
	if _line_index >= _lines.size():
		_finish()
		return

	var line: Dictionary = _lines[_line_index]
	_speaker.text = line["name"]
	_show_portrait(line["name"])
	if line.has("event"):
		line_event.emit(line["event"])
	_text.text = line["text"]
	_text.visible_characters = 0
	_letter_timer.wait_time = float(line["time"])
	_typing = true
	# A press that landed during the previous line's last letter shouldn't
	# skip this one.
	_skip_requested = false
	_next_indicator.visible = false

	for letter in _text.get_parsed_text():
		if _skip_requested:
			_skip_requested = false
			_text.visible_characters = -1
			break
		_text.visible_characters += 1
		if letter != " ":
			_bleep.play()
		_letter_timer.start()
		await _letter_timer.timeout

	_typing = false
	_next_indicator.visible = true


func _show_portrait(speaker: String) -> void:
	if not PORTRAITS.has(speaker):
		_portrait.texture = null
		return
	var atlas := AtlasTexture.new()
	atlas.atlas = PORTRAITS[speaker][0]
	atlas.region = PORTRAITS[speaker][1]
	_portrait.texture = atlas
