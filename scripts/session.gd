extends Node
## Autoload "Session": what the player chose before entering the test level, kept across
## scene changes. Empty when the level was opened from Debug, which then uses the model
## picked in the level's own menu (see ModelCatalog.initial).

var race: RaceData
var model_path := ""
## Shown in the test level when the race's own model isn't playable yet.
var notice := ""
## Character-creator choices: race id -> {slider or slot name: value}.
## shortcut: kept only while the game runs; save to user:// once there are save games.
var looks := {}
## Worn instead of the mesh's own material while the player has the texture turned off.
var _clay := StandardMaterial3D.new()
## Colour choices per race id (see load_palette) and the recolouring skin of each texture.
var _palettes := {}
var _skins := {}
const SKIN_SHADER := preload("res://shaders/skin_palette.gdshader")


func _init() -> void:
	_clay.albedo_color = Color(0.6, 0.6, 0.58)
	_clay.roughness = 0.9


func look(race: RaceData) -> Dictionary:
	return looks.get_or_add(race.id, race.creator_defaults.duplicate())


## Dresses the model under `root` with the race's choices: texture on or off, blend shapes and
## optional pieces (meshes "acc_<slot>_<n>", or "acc_<slot>_<n>_<headcrest>"). A list slot shows the
## piece whose number it holds; a check-box slot (accessories, memories) flags each piece as
## look["<slot>_<n>"], so several can show at once. A model with several bodies ("body_<faces>",
## one per set of faces it serves) shows the one of the chosen face.
func apply_look(root: Node, chosen: RaceData) -> void:
	var values := look(chosen)
	var palette := palette_of(chosen)
	var checks := chosen.creator_accessories + chosen.creator_memories
	var face := 1
	for n in range(2, chosen.creator_faces + 1):
		if float(values.get("face_%d" % n, 0.0)) > 0.5:
			face = n
	for mesh: MeshInstance3D in root.find_children("*", "MeshInstance3D", true, false):
		if values.has("texture"):
			mesh.material_override = null if values["texture"] else _clay
		var part := String(mesh.name).split("_")
		if part[0] == "acc":
			var picked: bool = bool(values.get("%s_%s" % [part[1], part[2]], false)) if part[1] in checks \
					else int(values.get(part[1], 0)) == int(part[2])
			mesh.visible = picked and (part.size() < 4 or int(values.get("headcrest", 0)) == int(part[3]))
		elif part[0] == "body" and part.size() > 1 and part[1].is_valid_int():
			mesh.visible = str(face) in part[1]
		elif part[0] == "scales":  # "scales" (armadillo) or "scales_hex" (turtle shell)
			mesh.visible = (part.size() > 1) == (int(values.get("scale_type", 0)) == 1)
		for i in mesh.get_blend_shape_count():
			var shape := String((mesh.mesh as ArrayMesh).get_blend_shape_name(i))
			mesh.set_blend_shape_value(i, _shape_value(mesh, shape, values))
		if not palette.is_empty():
			_dress_skin(mesh, palette, values)


## The race's colour choices (RaceData.creator_palette): {"mask": Texture2D, "source": Vector4,
## "contrast", "eye_glow", "eye_roughness", "colors": {region: [Color or null, ...]}}; empty without any.
func palette_of(chosen: RaceData) -> Dictionary:
	if chosen.creator_palette == "":
		return {}
	if not _palettes.has(chosen.id):
		var data: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(chosen.creator_palette))
		var colors := {}
		for region: String in data["colors"]:
			colors[region] = (data["colors"][region] as Array).map(
					func(hex: Variant) -> Variant: return null if hex == null else Color(String(hex)))
		var src: Dictionary = data["source"]
		var con: Dictionary = data["contrast"]
		var masks := {}
		var listed: Dictionary = data.get("masks", {})
		for material: String in listed:
			masks[material] = load(listed[material]) as Texture2D
		_palettes[chosen.id] = {
			"mask": load(data["mask"]) as Texture2D,
			"masks": masks,
			"source": Vector4(src["scale_color"], src["belly_color"], src["bone_color"], src["eye_color"]),
			"contrast": Vector4(con["scale_color"], con["belly_color"], con["bone_color"], con["eye_color"]),
			"eye_glow": data.get("eye_glow", 0.5), "eye_roughness": data.get("eye_roughness", 0.12),
			"colors": colors}
	return _palettes[chosen.id]


## Wears the recolouring skin over every textured surface of the model's own skin texture (same
## size as the mask; other models are left alone). With no colour chosen it still gives the eyes
## their shine.
func _dress_skin(mesh: MeshInstance3D, palette: Dictionary, values: Dictionary) -> void:
	for i in mesh.mesh.get_surface_count():
		var base := mesh.mesh.surface_get_material(i) as BaseMaterial3D
		if base == null or base.albedo_texture == null:
			continue
		# a skin with its own layout (each Hardscale head) has its own mask, listed by material name
		var mask: Texture2D = palette["masks"].get(base.resource_name, palette["mask"])
		if base.albedo_texture.get_size() != mask.get_size():
			continue
		var skin: ShaderMaterial = _skins.get(base.albedo_texture)
		if skin == null:
			skin = ShaderMaterial.new()
			skin.shader = SKIN_SHADER
			skin.set_shader_parameter("albedo_tex", base.albedo_texture)
			skin.set_shader_parameter("mask_tex", mask)
			skin.set_shader_parameter("roughness", base.roughness)
			skin.set_shader_parameter("source_luma", palette["source"])
			skin.set_shader_parameter("contrast", palette["contrast"])
			skin.set_shader_parameter("eye_glow", palette["eye_glow"])
			skin.set_shader_parameter("eye_roughness", palette["eye_roughness"])
			_skins[base.albedo_texture] = skin
		for region: String in palette["colors"]:
			var options: Array = palette["colors"][region]
			var color: Variant = options[clampi(int(values.get(region, 0)), 0, options.size() - 1)]
			skin.set_shader_parameter(region, Color(0, 0, 0, 0) if color == null else color)
		mesh.set_surface_override_material(i, skin)


## "scales_1..3" come out in turn, so the plates spread as "scales" grows; "<x>_low" is the
## negative side of the two-sided slider <x>; "<a>_x_<b>" is a corrective for both at once.
func _shape_value(mesh: MeshInstance3D, shape: String, values: Dictionary) -> float:
	var value := 1.0
	for factor in shape.split("_x_"):
		if factor.begins_with("scales_"):
			value *= clampf(values.get("scales", 0.0) * 3.0 - (int(factor.get_slice("_", 1)) - 1), 0.0, 1.0)
		elif factor.ends_with("_low"):
			value *= maxf(-float(values.get(factor.trim_suffix("_low"), 0.0)), 0.0)
		elif mesh.find_blend_shape_by_name(factor + "_low") >= 0:
			value *= maxf(float(values.get(factor, 0.0)), 0.0)
		else:
			value *= float(values.get(factor, 0.0))
	return value


func choose_race(chosen: RaceData) -> void:
	race = chosen
	model_path = RaceCatalog.playable_model(chosen)
	notice = ""
	if model_path != RaceCatalog.race_mesh(chosen):
		notice = I18n.t("notice.stand_in", [RaceCatalog.model_name(model_path), chosen.text("name")])


func clear() -> void:
	race = null
	model_path = ""
	notice = ""
