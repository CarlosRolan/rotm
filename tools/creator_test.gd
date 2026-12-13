extends SceneTree
## Checks the character creator against made-up meshes with blend shapes.
## Run: Godot_console.exe --headless --path . -s res://tools/creator_test.gd


func _initialize() -> void:
	await process_frame
	var mesh := ArrayMesh.new()
	mesh.add_blend_shape("weight")
	mesh.add_blend_shape("face_2")
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = PackedVector3Array([Vector3.ZERO, Vector3.RIGHT, Vector3.UP])
	var target := []
	target.resize(Mesh.ARRAY_MAX)
	target[Mesh.ARRAY_VERTEX] = arrays[Mesh.ARRAY_VERTEX]
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, [target, target])
	var model := Node3D.new()
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	model.add_child(instance)
	var plates := MeshInstance3D.new()
	var plate_mesh := ArrayMesh.new()
	for i in [1, 2, 3]:
		plate_mesh.add_blend_shape("scales_%d" % i)
	plate_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, [target, target, target])
	plates.mesh = plate_mesh
	model.add_child(plates)
	var tusk := MeshInstance3D.new()
	tusk.name = "acc_tusks_1"
	tusk.mesh = mesh
	model.add_child(tusk)
	for shell_name in ["scales", "scales_hex"]:
		var shell := MeshInstance3D.new()
		shell.name = shell_name
		shell.mesh = mesh
		model.add_child(shell)
	var packs: Array[MeshInstance3D] = []  # the three plate packs
	for i in [1, 2, 3]:
		var pack := MeshInstance3D.new()
		pack.name = "acc_plates_%d" % i
		pack.mesh = mesh
		model.add_child(pack)
		packs.append(pack)
	root.add_child(model)

	var race: Resource = load("res://data/races/earthshakers.tres")
	var creator: Node = load("res://scripts/menus/race_select/character_creator.gd").new()
	root.add_child(creator)
	creator.setup(race, model)
	var weight: HSlider = creator.find_child("weight", true, false)
	var scales: HSlider = creator.find_child("scales", true, false)
	var tusks: OptionButton = creator.find_child("tusks", true, false)
	var ok := weight.editable and scales.editable and not tusk.visible
	ok = ok and creator.find_child("texture", true, false) == null  # untextured mesh, no switch
	scales.value = 0.5  # first third full, second half way, third still hidden
	ok = ok and is_equal_approx(plates.get_blend_shape_value(0), 1.0)
	ok = ok and is_equal_approx(plates.get_blend_shape_value(1), 0.5)
	ok = ok and is_zero_approx(plates.get_blend_shape_value(2))
	var armadillo: MeshInstance3D = model.get_node("scales")
	var shell_hex: MeshInstance3D = model.get_node("scales_hex")
	ok = ok and armadillo.visible and not shell_hex.visible
	(creator.find_child("scale_type", true, false) as OptionButton).item_selected.emit(1)
	ok = ok and shell_hex.visible and not armadillo.visible
	tusks.item_selected.emit(1)
	ok = ok and tusk.visible
	var pack_list: OptionButton = creator.find_child("plates", true, false)  # a pack is on or off, never progressive
	ok = ok and pack_list.item_count == 4 and not packs.any(func(p: MeshInstance3D) -> bool: return p.visible)
	pack_list.item_selected.emit(2)
	ok = ok and packs[1].visible and not packs[0].visible and not packs[2].visible
	scales.value = 0.0
	ok = ok and packs[1].visible
	pack_list.item_selected.emit(0)
	ok = ok and not packs.any(func(p: MeshInstance3D) -> bool: return p.visible)
	weight.value = 0.7
	ok = ok and is_equal_approx(instance.get_blend_shape_value(0), 0.7)
	for button: Button in creator.find_children("*", "Button", true, false):
		if button.text == root.get_node("I18n").t("creator.face_earthshakers_2"):
			button.pressed.emit()
	ok = ok and is_equal_approx(instance.get_blend_shape_value(1), 1.0)
	creator.setup(race, model)  # choices survive a rebuild
	ok = ok and is_equal_approx((creator.find_child("weight", true, false) as HSlider).value, 0.7)
	ok = _hardscales() and ok
	print("creator_test: ", "OK" if ok else "FAIL")
	quit(0 if ok else 1)


## Two-sided sliders, correctives, the default look and scars that follow the headcrest.
func _hardscales() -> bool:
	var model := Node3D.new()
	var pieces := {}
	for piece in ["acc_headcrest_1", "acc_headcrest_2", "acc_headcrest_3", "acc_headcrest_4", "acc_headcrest_5",
			"acc_spines_1", "acc_facescar_1_1", "acc_facescar_1_2", "acc_facescar_2_1",
			"acc_nosehorn_1", "acc_jawhorns_1", "acc_eyes_1"]:
		var node := MeshInstance3D.new()
		node.name = piece
		node.mesh = _mesh(["muscle", "muscle_low", "bone", "muscle_x_bone", "muscle_low_x_bone",
				"face_2", "face_3", "face_4", "face_5", "face_5_x_bone"])
		model.add_child(node)
		pieces[piece] = node
	for body in ["body_1", "body_2", "body_3", "body_4", "body_5"]:  # one per head, each with its own texture
		var node := MeshInstance3D.new()
		node.name = body
		node.mesh = _mesh([])
		model.add_child(node)
		pieces[body] = node
	var skin := StandardMaterial3D.new()
	var hardscales: Resource = load("res://data/races/hardscales.tres")
	skin.albedo_texture = root.get_node("Session").palette_of(hardscales)["mask"]  # any texture of the mask's size
	(pieces["acc_spines_1"].mesh as ArrayMesh).surface_set_material(0, skin)
	root.add_child(model)
	var creator: Node = load("res://scripts/menus/race_select/character_creator.gd").new()
	root.add_child(creator)
	creator.setup(load("res://data/races/hardscales.tres"), model)

	var spines: MeshInstance3D = pieces["acc_spines_1"]
	var texture: CheckBox = creator.find_child("texture", true, false)
	var textured: bool = texture != null and texture.button_pressed and spines.material_override == null
	texture.button_pressed = false
	textured = textured and spines.material_override != null
	texture.button_pressed = true
	textured = textured and spines.material_override == null
	var value := func(shape: String) -> float:
		return spines.get_blend_shape_value(spines.find_blend_shape_by_name(shape))
	var head := func(face: int) -> bool:
		return range(1, 6).all(func(n: int) -> bool: return pieces["body_%d" % n].visible == (n == face))
	var masks: Dictionary = root.get_node("Session").palette_of(hardscales)["masks"]
	var ok: bool = not pieces["acc_headcrest_1"].visible and not pieces["acc_headcrest_2"].visible  # bare head
	ok = ok and range(1, 6).all(func(n: int) -> bool: return masks.get("hardscale_skin_head%d" % n) is Texture2D)
	ok = ok and textured
	ok = ok and head.call(1)  # the default face
	(creator.find_child("headcrest", true, false) as OptionButton).item_selected.emit(1)
	ok = ok and pieces["acc_headcrest_1"].visible and not pieces["acc_headcrest_2"].visible
	var crests := creator.find_child("headcrest", true, false) as OptionButton  # the shield and the mosaic are in the list
	ok = ok and crests.get_item_text(crests.item_count - 2) == root.get_node("I18n").t("creator.headcrest_4")
	ok = ok and crests.get_item_text(crests.item_count - 1) == root.get_node("I18n").t("creator.headcrest_5")
	crests.item_selected.emit(crests.item_count - 1)
	ok = ok and pieces["acc_headcrest_5"].visible and not pieces["acc_headcrest_1"].visible
	crests.item_selected.emit(1)
	ok = ok and pieces["acc_headcrest_1"].visible and not pieces["acc_headcrest_5"].visible
	ok = ok and is_equal_approx(value.call("bone"), 0.3) and creator.find_child("scale_type", true, false) == null
	(creator.find_child("muscle", true, false) as HSlider).value = -0.5
	ok = ok and is_zero_approx(value.call("muscle")) and is_equal_approx(value.call("muscle_low"), 0.5)
	ok = ok and is_zero_approx(value.call("muscle_x_bone"))
	ok = ok and is_equal_approx(value.call("muscle_low_x_bone"), 0.15)
	ok = ok and creator.find_child("animality", true, false) == null  # one control for the build
	for button: Button in creator.find_children("*", "Button", true, false):  # four faces, Implacable picked
		if button.text == root.get_node("I18n").t("creator.face_hardscales_3"):
			button.pressed.emit()
	ok = ok and is_equal_approx(value.call("face_3"), 1.0) and is_zero_approx(value.call("face_2"))
	ok = ok and head.call(3) and is_zero_approx(value.call("face_5_x_bone"))
	for button: Button in creator.find_children("*", "Button", true, false):  # the fifth face, Cruel
		if button.text == root.get_node("I18n").t("creator.face_hardscales_5"):
			button.pressed.emit()
	ok = ok and head.call(5) and is_equal_approx(value.call("face_5"), 1.0) and is_zero_approx(value.call("face_3"))
	ok = ok and is_equal_approx(value.call("face_5_x_bone"), value.call("bone"))  # the thickness on that head
	var eyes: OptionButton = creator.find_child("eyes", true, false)  # slit pupils, first choice named "Plain"
	ok = ok and eyes.get_item_text(0) == root.get_node("I18n").t("creator.eyes_0") and not pieces["acc_eyes_1"].visible
	eyes.item_selected.emit(1)
	ok = ok and pieces["acc_eyes_1"].visible
	ok = ok and _colors(creator, spines)
	return ok and _checks(creator, pieces) and _strings()


## Head features and scars are check boxes: none on at first, any set at once, and each scar still
## follows the headcrest (1 here, then 2). A slot the mesh lacks gets one greyed box.
func _checks(creator: Node, pieces: Dictionary) -> bool:
	var box := func(key: String) -> CheckBox:
		return creator.find_child(key, true, false)
	var shown := func(piece: String) -> bool:
		return pieces[piece].visible
	var ok: bool = not shown.call("acc_nosehorn_1") and not shown.call("acc_jawhorns_1")  # none by default
	ok = ok and not shown.call("acc_facescar_1_1") and not shown.call("acc_facescar_2_1")
	var nose_text: String = box.call("nosehorn_1").text
	ok = ok and nose_text == root.get_node("I18n").t("creator.nosehorn_1") and not nose_text.begins_with("creator.")
	box.call("nosehorn_1").button_pressed = true
	ok = ok and shown.call("acc_nosehorn_1") and not shown.call("acc_jawhorns_1")
	box.call("jawhorns_1").button_pressed = true  # both at once
	ok = ok and shown.call("acc_nosehorn_1") and shown.call("acc_jawhorns_1")
	box.call("nosehorn_1").button_pressed = false
	ok = ok and not shown.call("acc_nosehorn_1") and shown.call("acc_jawhorns_1")
	box.call("facescar_1").button_pressed = true  # two scars of one group at once
	box.call("facescar_2").button_pressed = true
	ok = ok and shown.call("acc_facescar_1_1") and shown.call("acc_facescar_2_1") and not shown.call("acc_facescar_1_2")
	(creator.find_child("headcrest", true, false) as OptionButton).item_selected.emit(2)
	ok = ok and shown.call("acc_facescar_1_2") and not shown.call("acc_facescar_1_1") and not shown.call("acc_facescar_2_1")
	box.call("facescar_1").button_pressed = false
	ok = ok and not shown.call("acc_facescar_1_2")
	return ok and box.call("crestscar_1").disabled and not box.call("facescar_2").disabled  # no crest scars in the test mesh


## Every text exists in both languages.
func _strings() -> bool:
	var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/i18n/strings.json"))
	for key: String in data["en"]:
		if not data["es"].has(key):
			return false
	for key: String in data["es"]:
		if not data["en"].has(key):
			return false
	return true


## The colour lists (scales 4, belly 3, bone 3, eyes 3) and the recolouring skin they put on.
func _colors(creator: Node, textured: MeshInstance3D) -> bool:
	var counts := {"scale_color": 4, "belly_color": 3, "bone_color": 3, "eye_color": 3}
	var ok := true
	for region: String in counts:
		var list: OptionButton = creator.find_child(region, true, false)
		ok = ok and list != null and list.item_count == counts[region]
		ok = ok and list.get_item_text(0) != "creator.%s_0" % region  # has its own text
	var skin := textured.get_surface_override_material(0) as ShaderMaterial
	ok = ok and skin != null and (skin.get_shader_parameter("eye_color") as Color).a == 0.0  # nothing chosen yet
	(creator.find_child("eye_color", true, false) as OptionButton).item_selected.emit(2)
	(creator.find_child("scale_color", true, false) as OptionButton).item_selected.emit(3)
	return ok and (skin.get_shader_parameter("eye_color") as Color).a == 1.0 			and (skin.get_shader_parameter("scale_color") as Color).a == 1.0 			and (skin.get_shader_parameter("bone_color") as Color).a == 0.0


func _mesh(shapes: Array) -> ArrayMesh:
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = PackedVector3Array([Vector3.ZERO, Vector3.RIGHT, Vector3.UP])
	var target := []
	target.resize(Mesh.ARRAY_MAX)
	target[Mesh.ARRAY_VERTEX] = arrays[Mesh.ARRAY_VERTEX]
	var targets := []
	var mesh := ArrayMesh.new()
	for shape: String in shapes:
		mesh.add_blend_shape(shape)
		targets.append(target)
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays, targets)
	return mesh
