class_name RaceData
extends Resource
## One playable Kaurka subrace, as shown on the race-selection screen. The instances live
## in `res://data/races/`; its texts are in `data/i18n/strings.json` and follow the canon of
## `docs/lore/kaurkas.md`.

@export var id := ""
## Height (metres) the viewer scales the model to, inside the canon range.
@export var height_m := 2.0
## File name (without .glb) of the race's own mesh anywhere under `imported_models/`.
@export var mesh_name := ""
## Rigged model used until the race's own mesh is rigged (and shown if it doesn't exist).
@export_file("*.glb") var fallback_model := ""
@export var background: PackedScene
@export var accent := Color.WHITE
## Character-creator sliders (0..1, or -1..1 for the two-sided ones). Each drives the mesh's
## blend shape of the same name.
@export var creator_sliders := PackedStringArray()
## Selectable faces; face N (from 2) is the blend shape "face_N". 1 = nothing to choose.
@export var creator_faces := 1
## Optional pieces: the player picks none or one of the meshes "acc_<slot>_<n>". A mesh named
## "acc_<slot>_<n>_<c>" is the version that lies over headcrest <c>.
@export var creator_slots := PackedStringArray()
## Head features (horns, spikes), listed under "Accessories". Unlike creator_slots, each mesh
## "acc_<slot>_<n>" gets its own check box, so any set can be on at once (look["<slot>_<n>"]).
@export var creator_accessories := PackedStringArray()
## Memories (scars): check boxes like creator_accessories, listed under their own heading.
@export var creator_memories := PackedStringArray()
## JSON with the colour choices (data/palettes/*.json: mask of the texture, colours per region).
## One list per region in the creator; empty = no colour choices.
@export_file("*.json") var creator_palette := ""
## What a new character starts with, e.g. {"headcrest": 1, "bone": 0.3}.
@export var creator_defaults := {}


## Player-facing text for `field` (name, singular, epithet, lore, height, strength), in the
## current language (data/i18n/strings.json). The lore may use BBCode.
func text(field: String) -> String:
	return I18n.t("race.%s.%s" % [id, field])
