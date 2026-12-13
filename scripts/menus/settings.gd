extends Control
## Settings screen: for now only the language. Changing it reloads this scene so every text
## is rebuilt in the new language. Esc goes back to the title screen.

var _picker: OptionButton


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	theme = MenuTheme.build()
	var backdrop := ColorRect.new()
	backdrop.color = Color(0.04, 0.03, 0.05)
	backdrop.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(backdrop)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 18)
	center.add_child(box)
	var title := MenuTheme.label(I18n.t("settings.title"), 40)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(title)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 24)
	box.add_child(row)
	row.add_child(MenuTheme.label(I18n.t("settings.language"), 24))
	_picker = OptionButton.new()
	_picker.custom_minimum_size = Vector2(220, 48)
	_picker.add_theme_font_size_override("font_size", 22)
	for code: String in I18n.languages():
		_picker.add_item(I18n.language_name(code))
		_picker.set_item_metadata(_picker.item_count - 1, code)
		if code == I18n.language:
			_picker.select(_picker.item_count - 1)
	_picker.item_selected.connect(_on_language)
	row.add_child(_picker)

	var back := Button.new()
	back.text = I18n.t("settings.back")
	back.custom_minimum_size = Vector2(280, 54)
	back.add_theme_font_size_override("font_size", 24)
	back.pressed.connect(_back)
	box.add_child(back)
	back.grab_focus.call_deferred()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_back()


func _on_language(index: int) -> void:
	I18n.set_language(_picker.get_item_metadata(index))
	get_tree().reload_current_scene.call_deferred()


func _back() -> void:
	get_tree().change_scene_to_file(ScenePaths.START_MENU)
