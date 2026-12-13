class_name CharacterCreator
extends VBoxContainer
## The "Customize" tab of the race selection: one slider per blend shape the race lets the
## player choose, the face buttons, one list per slot of optional pieces and per colour, and check
## boxes for the accessories (head features) and the memories (scars). A control stays greyed out
## until the previewed mesh has what it needs.

## Sliders that start in the middle and go both ways, with a word at each end.
const TWO_SIDED := ["muscle"]


## Rebuilds the controls for `race`, acting on the model inside `preview`.
func setup(race: RaceData, preview: Node) -> void:
	for child in get_children():
		child.free()
	add_theme_constant_override("separation", 4)
	var shapes := {}
	for mesh: MeshInstance3D in preview.find_children("*", "MeshInstance3D", true, false):
		for i in mesh.get_blend_shape_count():
			shapes[String((mesh.mesh as ArrayMesh).get_blend_shape_name(i))] = true
	var look := Session.look(race)
	var pending := false
	var grid := GridContainer.new()  # label | control, to fit beside the stats
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 16)
	grid.add_theme_constant_override("v_separation", 4)
	add_child(grid)

	if _is_textured(preview):
		grid.add_child(MenuTheme.label(I18n.t("creator.texture"), 16))
		var skin := CheckBox.new()
		skin.name = "texture"
		skin.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN  # not a full-width button
		skin.button_pressed = look.get("texture", true)
		skin.toggled.connect(func(on: bool) -> void:
			look["texture"] = on
			Session.apply_look(preview, race))
		grid.add_child(skin)

	for shape in race.creator_sliders:
		grid.add_child(MenuTheme.label(I18n.t("creator." + shape), 16))
		var slider := HSlider.new()
		slider.name = shape
		slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		slider.min_value = -0.7 if shape == "weight" else 0.0  # below 0 is leaner
		if shape in TWO_SIDED:
			slider.min_value = -1.0
		slider.max_value = 1.0
		slider.step = 0.01
		slider.value = look.get(shape, 0.0)
		slider.editable = shapes.has(shape) or shapes.has(shape + "_1")
		slider.modulate.a = 1.0 if slider.editable else 0.35
		pending = pending or not slider.editable
		slider.value_changed.connect(func(value: float) -> void:
			look[shape] = value
			Session.apply_look(preview, race))
		if shape in TWO_SIDED:
			grid.add_child(_with_ends(slider, shape))
			continue
		if shape != "scales" or not preview.find_child("scales_hex", true, false):
			grid.add_child(slider)
			continue
		var row := HBoxContainer.new()  # amount of scales, and which kind
		row.add_child(slider)
		var kinds := OptionButton.new()
		kinds.name = "scale_type"
		kinds.add_theme_font_size_override("font_size", 14)
		kinds.add_item(I18n.t("creator.scale_type_0"))
		kinds.add_item(I18n.t("creator.scale_type_1"))
		kinds.select(look.get("scale_type", 0))
		kinds.item_selected.connect(func(index: int) -> void:
			look["scale_type"] = index
			Session.apply_look(preview, race))
		row.add_child(kinds)
		grid.add_child(row)

	if race.creator_faces > 1:
		grid.add_child(MenuTheme.label(I18n.t("creator.face"), 16))
		var row := HFlowContainer.new()  # wraps, so five buttons never push the panel off the screen
		grid.add_child(row)
		var group := ButtonGroup.new()
		for face in range(1, race.creator_faces + 1):
			var button := Button.new()
			button.text = I18n.t("creator.face_%s_%d" % [race.id, face])
			button.toggle_mode = true
			button.button_group = group
			button.disabled = face > 1 and not shapes.has("face_%d" % face)
			button.button_pressed = face == 1 or look.get("face_%d" % face, 0.0) > 0.5
			pending = pending or button.disabled
			button.pressed.connect(func() -> void:
				for other in range(2, race.creator_faces + 1):
					look["face_%d" % other] = 1.0 if other == face else 0.0
				Session.apply_look(preview, race))
			row.add_child(button)

	pending = _add_slots(race.creator_slots, race, preview) or pending
	if not race.creator_accessories.is_empty():
		add_child(MenuTheme.label(I18n.t("creator.accessories"), 16, MenuTheme.BORDER))
		pending = _add_checks(race.creator_accessories, race, preview) or pending
	_add_colors(race, preview)
	if not race.creator_memories.is_empty():
		add_child(MenuTheme.label(I18n.t("creator.memories"), 16, MenuTheme.BORDER))
		pending = _add_checks(race.creator_memories, race, preview) or pending

	if pending:
		var note := MenuTheme.label(I18n.t("creator.pending"), 14, MenuTheme.MUTED)
		note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		add_child(note)
	Session.apply_look(preview, race)


func _is_textured(preview: Node) -> bool:
	for mesh: MeshInstance3D in preview.find_children("*", "MeshInstance3D", true, false):
		for i in mesh.mesh.get_surface_count():
			var material := mesh.mesh.surface_get_material(i) as BaseMaterial3D
			if material and material.albedo_texture:
				return true
	return false


## The slider between the words for its two ends.
func _with_ends(slider: HSlider, shape: String) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	for end: String in ["low", "high"]:
		var word := MenuTheme.label(I18n.t("creator.%s_%s" % [shape, end]), 12, MenuTheme.MUTED)
		word.custom_minimum_size.x = 72  # the same on every row, so the sliders line up
		if end == "low":
			word.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		row.add_child(word)
	row.add_child(slider)
	row.move_child(slider, 1)
	return row


## One list per slot, two per row. Returns whether any is still waiting for the mesh.
func _add_slots(names: PackedStringArray, race: RaceData, preview: Node) -> bool:
	var look := Session.look(race)
	var pending := false
	var slots := GridContainer.new()
	slots.columns = 4
	slots.add_theme_constant_override("h_separation", 8)
	slots.add_theme_constant_override("v_separation", 4)
	add_child(slots)
	for slot in names:
		slots.add_child(MenuTheme.label(I18n.t("creator." + slot), 15))
		var list := OptionButton.new()
		list.name = slot
		list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		list.add_theme_font_size_override("font_size", 14)
		var plain := I18n.t("creator.%s_0" % slot)  # a slot may name its first choice (eyes: "Plain")
		list.add_item(I18n.t("creator.none") if plain.begins_with("creator.") else plain)
		while preview.find_child("acc_%s_%d" % [slot, list.item_count], true, false) \
				or preview.find_child("acc_%s_%d_*" % [slot, list.item_count], true, false):
			list.add_item(I18n.t("creator.%s_%d" % [slot, list.item_count]))
		list.disabled = list.item_count == 1
		pending = pending or list.disabled
		list.select(mini(int(look.get(slot, 0)), list.item_count - 1))
		list.item_selected.connect(func(index: int) -> void:
			look[slot] = index
			Session.apply_look(preview, race))
		slots.add_child(list)
	return pending


## Check boxes for the slots, a box for each piece the mesh has ("acc_<slot>_<n>", n from 1), so any
## set can be on at once. A slot with a text of its own gets a row named by it; the others (the head
## features, named by their box) share one row. A slot the mesh lacks shows one greyed box. Returns
## whether any is still waiting for the mesh.
func _add_checks(names: PackedStringArray, race: RaceData, preview: Node) -> bool:
	var look := Session.look(race)
	var pending := false
	var shared: HFlowContainer
	for slot in names:
		var row: HFlowContainer
		var title := I18n.t("creator." + slot)
		if title.begins_with("creator."):
			shared = shared if shared else _check_row()
			row = shared
		else:
			row = _check_row()
			row.add_child(MenuTheme.label(title, 15))
		var pieces := 0
		while preview.find_child("acc_%s_%d" % [slot, pieces + 1], true, false) \
				or preview.find_child("acc_%s_%d_*" % [slot, pieces + 1], true, false):
			pieces += 1
		pending = pending or pieces == 0
		for n in range(1, maxi(pieces, 1) + 1):
			var key := "%s_%d" % [slot, n]
			var box := CheckBox.new()
			box.name = key
			box.text = I18n.t("creator." + key)
			box.add_theme_font_size_override("font_size", 14)
			box.disabled = pieces == 0
			box.button_pressed = look.get(key, false)
			box.toggled.connect(func(on: bool) -> void:
				look[key] = on
				Session.apply_look(preview, race))
			row.add_child(box)
	return pending


## An empty row of check boxes that wraps, already in the creator.
func _check_row() -> HFlowContainer:
	var row := HFlowContainer.new()
	row.add_theme_constant_override("h_separation", 12)
	add_child(row)
	return row


## One list per colour region of the race's palette (scales, belly, bone, eyes), two per row, under
## the "Spawning" heading. The first choice is always the texture's own colour.
func _add_colors(race: RaceData, preview: Node) -> void:
	var colors: Dictionary = Session.palette_of(race).get("colors", {})
	if colors.is_empty():
		return
	add_child(MenuTheme.label(I18n.t("creator.spawning"), 16, MenuTheme.BORDER))
	var look := Session.look(race)
	var grid := GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 8)
	grid.add_theme_constant_override("v_separation", 4)
	add_child(grid)
	for region: String in colors:
		grid.add_child(MenuTheme.label(I18n.t("creator." + region), 15))
		var list := OptionButton.new()
		list.name = region
		list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		list.add_theme_font_size_override("font_size", 14)
		for n in (colors[region] as Array).size():
			list.add_item(I18n.t("creator.%s_%d" % [region, n]))
		list.select(mini(int(look.get(region, 0)), list.item_count - 1))
		list.item_selected.connect(func(index: int) -> void:
			look[region] = index
			Session.apply_look(preview, race))
		grid.add_child(list)
