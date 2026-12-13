extends Node3D
## Greybox test level for tuning movement and feel. Built in code so obstacles are easy
## to move around while we iterate. Only basic sun + sky lighting for now.
##
## Areas (spawn at the origin, facing -Z):
##   ramps 10..50 degrees ............ east (+X)
##   stepping-stone paths ............ west (-X)
##   rocky field ..................... north, through the gate
##   stairs, 0.10..0.60 m steps ...... north-east, a row of ten (x 36..67, z -3)
##   irregular, growing, narrow, deep
##   and spiral stairs ............... behind them (z -27)
##   single curbs 0.05..0.60 m ....... east, south of the stairs (x 46..72, z 4)
##   climbing walls 0.6..3.2 m ....... south (+Z), behind the ruins
##
## Debug: run with `-- --screenshot=<file.png>` to save frames and quit. Options:
##   --shot-yaw=<deg> --shot-pitch=<deg> --shot-zoom=<m>   camera
##   --shot-pos=<x,y,z> --shot-face=<deg>                   start position / facing
##   --shot-walk=<deg> --shot-speed=<m/s>                   walk this world heading
##   --shot-jump=<frame,frame,...>                          press jump on these frames
##   --shot-wait=<frames> --shot-count=<n> --shot-every=<frames>   burst of numbered shots
##   --model=<glb file name>                                character model (also in normal runs)
## Outside screenshots, a menu (Tab) picks the character model; see ModelMenu. Entered from
## the race selection, the level plays the chosen race's model (Session autoload).

const GROUND_SIZE := 160.0
## Foot of the first staircase of each row (tools/gait_test.gd walks them from here).
const STAIRS_ORIGIN := Vector3(36, 0, -3)
const STAIRS_SPACING := 3.4
const ODD_STAIRS_ORIGIN := Vector3(36, 0, -27)

var _grass: StandardMaterial3D
var _dirt: StandardMaterial3D
var _stone: StandardMaterial3D
var _bricks: StandardMaterial3D
var _dark_bricks: StandardMaterial3D
var _wood: StandardMaterial3D
var _rock: StandardMaterial3D
var _rng := RandomNumberGenerator.new()


func _ready() -> void:
	_rng.seed = 7
	_make_materials()
	_build_lighting()
	_build_ground()
	_build_wall_gate(Vector3(0, 0, -14))
	_build_ruins(Vector3(0, 0, 12))
	_build_ramps(Vector3(10, 0, -3))
	_build_stairs(STAIRS_ORIGIN)
	_build_odd_stairs(ODD_STAIRS_ORIGIN)
	_build_curbs(Vector3(46, 0, 4))
	_build_stepping_stones(Vector3(-10, 0, -2))
	_build_rocky_field(Vector3(0, 0, -26), Vector2(18, 18))
	_build_climb_walls(Vector3(-15, 0, 24))
	_build_tunnel(Vector3(-36, 0, 8), 10.0)
	if Session.race:
		Session.apply_look($Player/SaurusRig, Session.race)

	var args := _user_args()
	if args.has("screenshot"):
		_run_screenshot(args)
	elif DisplayServer.get_name() != "headless":
		var menu := ModelMenu.new()
		menu.rig = $Player/SaurusRig
		add_child(menu)
		_show_race_banner()


## Names the race chosen on the selection screen, warns if its model is a stand-in, and
## fades out after a few seconds. Nothing when the level was opened from Debug.
func _show_race_banner() -> void:
	if Session.race == null:
		return
	var layer := CanvasLayer.new()
	add_child(layer)
	var box := VBoxContainer.new()
	box.position = Vector2(28, 22)
	layer.add_child(box)
	var name_label := MenuTheme.label(Session.race.text("name"), 30, Session.race.accent)
	name_label.add_theme_constant_override("outline_size", 6)
	box.add_child(name_label)
	if Session.notice != "":
		var notice := MenuTheme.label(Session.notice, 16, Color(1.0, 0.75, 0.42))
		notice.add_theme_constant_override("outline_size", 5)
		box.add_child(notice)
	var hint := MenuTheme.label(I18n.t("level.hint"), 14, MenuTheme.MUTED)
	hint.add_theme_constant_override("outline_size", 4)
	box.add_child(hint)
	var fade := create_tween()
	fade.tween_interval(7.0)
	fade.tween_property(box, "modulate:a", 0.0, 1.5)


func _make_materials() -> void:
	_grass = PixelTex.material(PixelTex.make("grass", Color(0.27, 0.33, 0.16), "speckle", 32, 0.09, 1, Color(0.36, 0.33, 0.17, 0.6)))
	_dirt = PixelTex.material(PixelTex.make("dirt", Color(0.30, 0.24, 0.17), "speckle", 32, 0.12, 2))
	_stone = PixelTex.material(PixelTex.make("stone", Color(0.42, 0.41, 0.38), "noise", 32, 0.12, 3, Color(0.38, 0.40, 0.33, 0.5)))
	_bricks = PixelTex.material(PixelTex.make("bricks", Color(0.45, 0.43, 0.39), "bricks", 32, 0.1, 4))
	_dark_bricks = PixelTex.material(PixelTex.make("dark_bricks", Color(0.26, 0.26, 0.25), "bricks", 32, 0.1, 5))
	_wood = PixelTex.material(PixelTex.make("wood", Color(0.36, 0.25, 0.15), "planks", 32, 0.08, 6))
	_rock = PixelTex.material(PixelTex.make("rock", Color(0.33, 0.33, 0.31), "noise", 32, 0.16, 11, Color(0.30, 0.34, 0.24, 0.4)))


func _build_lighting() -> void:
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.30, 0.38, 0.48)
	sky_mat.sky_horizon_color = Color(0.60, 0.60, 0.56)
	sky_mat.ground_horizon_color = Color(0.45, 0.43, 0.40)
	sky_mat.ground_bottom_color = Color(0.15, 0.14, 0.12)
	var sky := Sky.new()
	sky.sky_material = sky_mat

	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.ambient_light_energy = 0.7
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	var world_env := WorldEnvironment.new()
	world_env.environment = env
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -35, 0)
	sun.light_color = Color(1.0, 0.93, 0.82)
	sun.light_energy = 1.2
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 80.0
	add_child(sun)


func _build_ground() -> void:
	_block(Vector3(0, -0.5, 0), Vector3(GROUND_SIZE, 1, GROUND_SIZE), _grass)
	_hill(Vector3(-30, -8.5, -24), 10.0, 21)
	_hill(Vector3(34, -9.0, 22), 11.0, 22)


## Stone wall with a gate leading to the rocky field.
func _build_wall_gate(center: Vector3) -> void:
	var height := 4.0
	var opening := 3.0
	var segment := 7.5
	for side in [-1, 1]:
		_block(center + Vector3(side * (opening + segment) * 0.5, height * 0.5, 0), Vector3(segment, height, 0.8), _bricks)
	_block(center + Vector3(0, height - 0.6, 0), Vector3(opening, 1.2, 0.8), _bricks)


## Ramps of increasing steepness side by side, each rising to a 2 m platform.
## Floors steeper than the controller's 46 degree limit can't be walked up.
func _build_ramps(origin: Vector3) -> void:
	var height := 2.0
	var width := 3.0
	var angles := [10, 20, 30, 40, 50]
	for i in angles.size():
		var a := deg_to_rad(angles[i])
		var run := height / tan(a)
		var slope_len := sqrt(run * run + height * height)
		var x := origin.x + i * (width + 1.5)
		var thickness := 0.4
		var mid := Vector3(x, height * 0.5 - thickness * 0.5 / cos(a), origin.z - run * 0.5)
		_block(mid, Vector3(width, thickness, slope_len), _stone, Vector3(a, 0, 0))
		# Fill under the slope so it reads as solid, then a landing on top.
		_block(Vector3(x, height * 0.5, origin.z - run - 1.5), Vector3(width, height, 3.0), _stone)
		_label(Vector3(x, 0.6, origin.z + 0.8), "%d°" % angles[i])


## Staircases side by side, each with its own step height, all about 1.8 m tall. Steps up
## to the player's max_step_height (0.45 m) are climbed by walking; higher ones need Space.
func _build_stairs(origin: Vector3) -> void:
	var rises: Array[float] = [0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.45, 0.50, 0.60]
	for i in rises.size():
		var steps: Array[float] = []
		steps.resize(roundi(1.8 / rises[i]))
		steps.fill(rises[i])
		var foot := origin + Vector3(i * STAIRS_SPACING, 0, 0)
		_staircase(foot, steps, 0.45)
		_label(foot + Vector3(0, 0.6, 0.8), "%.2f m" % rises[i])


## Staircases that break the pattern: irregular steps, steps that grow 5 cm at a time (to
## find the limit), very narrow and very deep treads, and a spiral.
func _build_odd_stairs(origin: Vector3) -> void:
	var irregular: Array[float] = [0.15, 0.35, 0.10, 0.40, 0.20, 0.30, 0.05, 0.45, 0.25]
	_staircase(origin, irregular, 0.6)
	_label(origin + Vector3(0, 0.6, 0.8), I18n.t("level.irregular"))

	var growing: Array[float] = []
	for i in 11:
		growing.append(0.05 * (i + 1))
	_staircase(origin + Vector3(4.5, 0, 0), growing, 0.6)
	_label(origin + Vector3(4.5, 0.6, 0.8), I18n.t("level.progressive"))

	var even: Array[float] = []
	even.resize(8)
	even.fill(0.2)
	_staircase(origin + Vector3(9.0, 0, 0), even, 0.25)
	_label(origin + Vector3(9.0, 0.6, 0.8), I18n.t("level.tread", ["0.25"]))
	_staircase(origin + Vector3(13.5, 0, 0), even, 1.2)
	_label(origin + Vector3(13.5, 0.6, 0.8), I18n.t("level.tread", ["1.2"]))

	_build_spiral(origin + Vector3(22.0, 0, -5.0), 20, 0.2)


## One staircase heading north (-Z) from `foot`: up the given step heights, across a
## landing and down the far side with the same steps in reverse, so stepping down is
## tested too. Steps are solid columns from the ground, in alternating materials so each
## one reads clearly.
func _staircase(foot: Vector3, rises: Array[float], tread: float, width := 2.4, landing := 1.6) -> void:
	var tops: Array[float] = []
	var h := 0.0
	for rise in rises:
		h += rise
		tops.append(h)
	var z := foot.z
	for i in tops.size():
		_block(Vector3(foot.x, tops[i] * 0.5, z - tread * 0.5), Vector3(width, tops[i], tread), _bricks if i % 2 == 0 else _stone)
		z -= tread
	_block(Vector3(foot.x, h * 0.5, z - landing * 0.5), Vector3(width, h, landing), _dark_bricks)
	z -= landing
	for i in range(tops.size() - 2, -1, -1):
		_block(Vector3(foot.x, tops[i] * 0.5, z - tread * 0.5), Vector3(width, tops[i], tread), _bricks if i % 2 == 0 else _stone)
		z -= tread


## Spiral staircase around a pillar, one full turn, to test climbing while turning.
func _build_spiral(center: Vector3, steps: int, rise: float) -> void:
	var turn := TAU / steps
	for i in steps:
		var a := i * turn
		var h := rise * (i + 1)
		var out := Vector3(sin(a), 0, cos(a))
		_block(center + out * 1.45 + Vector3(0, h * 0.5, 0), Vector3(0.8, h, 1.9), _bricks if i % 2 == 0 else _stone,
				Vector3(0, a, 0))
	# Landing one step above the last, over the first steps (there is headroom below).
	var top := rise * (steps + 1)
	var landing_dir := Vector3(sin(turn), 0, cos(turn))
	_block(center + landing_dir * 1.45 + Vector3(0, top - 0.15, 0), Vector3(1.8, 0.3, 1.9), _dark_bricks, Vector3(0, turn, 0))
	_pillar(center, 0.55, top + 0.8)
	_label(center + Vector3(0, 0.6, 2.9), I18n.t("level.spiral", [rise]))


## Single blocks from 0.05 m to 0.60 m in 5 cm steps, to try one step up and down at a time.
func _build_curbs(origin: Vector3) -> void:
	for i in 12:
		var h := 0.05 * (i + 1)
		var pos := origin + Vector3(i * 2.4, 0, 0)
		_block(pos + Vector3(0, h * 0.5, 0), Vector3(1.6, h, 1.6), _stone if i % 2 == 0 else _bricks)
		_label(pos + Vector3(0, 0.75, 1.3), "%.2f" % h)


## Three stepping-stone paths heading north: low, medium and high/irregular stones.
func _build_stepping_stones(origin: Vector3) -> void:
	var paths := [[0.04, 0.14, 0.75], [0.1, 0.3, 0.85], [0.15, 0.45, 1.0]]
	for p in paths.size():
		var x := origin.x - p * 4.0
		var z := origin.z
		var cfg: Array = paths[p]
		while z > origin.z - 22.0:
			var r := _rng.randf_range(0.3, 0.45)
			var h := _rng.randf_range(cfg[0], cfg[1])
			var pos := Vector3(x + _rng.randf_range(-0.5, 0.5), h * 0.5, z)
			_stone_slab(pos, r, h, Vector3(_rng.randf_range(-0.08, 0.08), _rng.randf(), _rng.randf_range(-0.08, 0.08)))
			z -= cfg[2] + _rng.randf_range(-0.1, 0.25)
		_label(Vector3(x, 0.6, origin.z + 1.5), ["low", "medium", "high"][p])


## Field of half-buried rocks of many sizes to walk and run across.
func _build_rocky_field(center: Vector3, size: Vector2) -> void:
	for i in 170:
		var p := center + Vector3(_rng.randf_range(-size.x, size.x) * 0.5, 0, _rng.randf_range(-size.y, size.y) * 0.5)
		var r := _rng.randf_range(0.08, 0.32) if i % 7 != 0 else _rng.randf_range(0.35, 0.6)
		p.y = r * _rng.randf_range(-0.2, 0.3)
		_boulder(p, r, 200 + i)


## Walls of increasing height: low ones are mantled with Space, high ones need a jump
## and a ledge grab.
func _build_climb_walls(origin: Vector3) -> void:
	var heights := [0.6, 1.0, 1.4, 2.0, 2.6, 3.2]
	for i in heights.size():
		var h: float = heights[i]
		var x := origin.x + i * 5.0
		_block(Vector3(x, h * 0.5, origin.z + 1.5), Vector3(3.5, h, 3.0), _bricks if i % 2 == 0 else _dark_bricks)
		_label(Vector3(x, 0.6, origin.z - 0.8), "%.1f m" % h)


## Tunnel running along Z: two walls and a roof, with a dirt floor.
func _build_tunnel(center: Vector3, length: float) -> void:
	var inner_width := 3.2
	var inner_height := 3.0
	var t := 0.8
	for side in [-1, 1]:
		_block(center + Vector3(side * (inner_width + t) * 0.5, inner_height * 0.5, 0), Vector3(t, inner_height, length), _dark_bricks)
	_block(center + Vector3(0, inner_height + t * 0.5, 0), Vector3(inner_width + t * 2.0, t, length), _dark_bricks)
	_decal_box(center + Vector3(0, 0.01, 0), Vector3(inner_width, 0.02, length + 2.0), _dirt)


## Ring of broken pillars.
func _build_ruins(center: Vector3) -> void:
	for i in 7:
		var a := TAU * i / 7.0
		var pos := center + Vector3(cos(a), 0, sin(a)) * 6.0
		var h := _rng.randf_range(1.2, 4.5)
		_pillar(pos, 0.5, h)
		if h > 3.5:
			_block(pos + Vector3(0, h + 0.2, 0), Vector3(1.4, 0.4, 1.4), _stone, Vector3(0, a, 0))


func _label(pos: Vector3, text: String) -> void:
	var label := Label3D.new()
	label.text = text
	label.position = pos
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.pixel_size = 0.01
	label.font_size = 48
	label.outline_size = 12
	add_child(label)


func _block(pos: Vector3, size: Vector3, mat: Material, rot := Vector3.ZERO) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.position = pos
	body.rotation = rot
	var mesh := BoxMesh.new()
	mesh.size = size
	var shape := BoxShape3D.new()
	shape.size = size
	_add_visual_and_shape(body, mesh, mat, shape)
	add_child(body)
	return body


func _stone_slab(pos: Vector3, radius: float, height: float, rot: Vector3) -> void:
	var body := StaticBody3D.new()
	body.position = pos
	body.rotation = rot
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius * 0.85
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 7
	mesh.rings = 1
	var shape := CylinderShape3D.new()
	shape.radius = radius
	shape.height = height
	_add_visual_and_shape(body, mesh, _stone, shape)
	add_child(body)


func _pillar(pos: Vector3, radius: float, height: float) -> void:
	var body := StaticBody3D.new()
	body.position = pos + Vector3(0, height * 0.5, 0)
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius * 0.9
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 10
	var shape := CylinderShape3D.new()
	shape.radius = radius
	shape.height = height
	_add_visual_and_shape(body, mesh, _stone, shape)
	add_child(body)


func _boulder(pos: Vector3, radius: float, seed: int) -> void:
	var body := StaticBody3D.new()
	body.position = pos
	body.rotation.y = seed * 1.7
	var shape := SphereShape3D.new()
	shape.radius = radius * 0.9
	_add_visual_and_shape(body, LowPoly.faceted_sphere(radius, seed, 8, 5, 0.3), _rock, shape)
	add_child(body)


func _hill(pos: Vector3, radius: float, seed: int) -> void:
	var body := StaticBody3D.new()
	body.position = pos
	var shape := SphereShape3D.new()
	shape.radius = radius
	_add_visual_and_shape(body, LowPoly.faceted_sphere(radius, seed, 24, 12, 0.03), _grass, shape)
	add_child(body)


## Visual-only box (no collision), e.g. floor detail.
func _decal_box(pos: Vector3, size: Vector3, mat: Material) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat
	mi.position = pos
	add_child(mi)


func _add_visual_and_shape(body: StaticBody3D, mesh: Mesh, mat: Material, shape: Shape3D) -> void:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat
	body.add_child(mi)
	var col := CollisionShape3D.new()
	col.shape = shape
	body.add_child(col)


func _user_args() -> Dictionary:
	var args := {}
	for arg in OS.get_cmdline_user_args():
		var parts := arg.trim_prefix("--").split("=", true, 1)
		args[parts[0]] = parts[1] if parts.size() > 1 else ""
	return args


func _run_screenshot(args: Dictionary) -> void:
	var player := $Player
	var yaw: Node3D = $Player/CameraYaw
	var pitch: Node3D = $Player/CameraYaw/CameraPitch
	var arm: SpringArm3D = $Player/CameraYaw/CameraPitch/SpringArm
	var rig: SaurusRig = $Player/SaurusRig
	if args.has("shot-pos"):
		var p: PackedFloat64Array = args["shot-pos"].split_floats(",")
		player.global_position = Vector3(p[0], p[1], p[2])
	await get_tree().physics_frame
	await get_tree().physics_frame
	rig.reset_feet()
	if args.has("shot-face"):
		rig.rotation.y = deg_to_rad(float(args["shot-face"]))
	if args.has("shot-yaw"):
		yaw.rotation.y = deg_to_rad(float(args["shot-yaw"]))
	if args.has("shot-pitch"):
		pitch.rotation.x = deg_to_rad(float(args["shot-pitch"]))
	if args.has("shot-zoom"):
		player.set("_zoom", float(args["shot-zoom"]))
		arm.spring_length = float(args["shot-zoom"])
	if args.has("shot-walk"):
		var heading := deg_to_rad(float(args["shot-walk"]))
		player.debug_move = Vector3(-sin(heading), 0, -cos(heading))
		player.debug_speed = float(args.get("shot-speed", "4.5"))
	var jumps := PackedInt32Array()
	if args.has("shot-jump"):
		for s in args["shot-jump"].split(","):
			jumps.append(int(s))

	var wait := int(args.get("shot-wait", "45"))
	var count := int(args.get("shot-count", "1"))
	var every := int(args.get("shot-every", "10"))
	var path: String = args["screenshot"]
	var frame := 0
	var taken := 0
	while taken < count:
		await get_tree().physics_frame
		frame += 1
		if frame in jumps:
			player.debug_jump = true
		if frame >= wait and (frame - wait) % every == 0:
			await RenderingServer.frame_post_draw
			var out := path if count == 1 else path.replace(".png", "_%02d.png" % taken)
			get_viewport().get_texture().get_image().save_png(out)
			taken += 1
	get_tree().quit()
