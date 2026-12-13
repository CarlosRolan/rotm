extends Node
## Autoload "I18n": every player-facing text lives in `data/i18n/strings.json` as
## {"<lang>": {"<key>": "text"}}. English is the default and the fallback; the chosen
## language is saved in `user://settings.cfg`. Scenes build their text once, so a language
## change takes effect by reloading the scene (see settings.gd).

const STRINGS_PATH := "res://data/i18n/strings.json"
const SETTINGS_PATH := "user://settings.cfg"
const DEFAULT := "en"

var language := DEFAULT
var _strings: Dictionary = {}


func _ready() -> void:
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(STRINGS_PATH))
	if parsed is Dictionary:
		_strings = parsed
	else:
		push_error("Could not read %s" % STRINGS_PATH)
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) == OK:
		var saved: String = config.get_value("game", "language", DEFAULT)
		if _strings.has(saved):
			language = saved


## Text for `key` in the current language, then English, then the key itself.
## `args` fill the `%s` / `%d` placeholders.
func t(key: String, args: Array = []) -> String:
	var text: String = _strings.get(language, {}).get(key, _strings.get(DEFAULT, {}).get(key, key))
	return text % args if not args.is_empty() else text


func languages() -> Array:
	return _strings.keys()


func language_name(code: String) -> String:
	return _strings.get(code, {}).get("language.name", code)


func set_language(code: String) -> void:
	if not _strings.has(code):
		return
	language = code
	var config := ConfigFile.new()
	config.load(SETTINGS_PATH)  # keep other settings if the file exists
	config.set_value("game", "language", code)
	config.save(SETTINGS_PATH)
