# Character creator

Every option the player has today, per subrace, how the meshes are built and what is still
pending. Design canon: `docs/lore/kaurkas.md`. Each race's design notes:
`docs/lore/<race>/variations.md`. Screen flow: `docs/menus.md`.

**Update this file whenever an option is added, changed or removed.**

## Rules for every race (decided by the user)

- **Never change the character's height** (it keeps testing manageable).
- Work from the original mesh; reduce polygons only when asked or when the task requires it.
- No colour options yet: there are no textures.
- In-game option names are our own. Reference characters (Kroq-Gar, Gor-Rok, Cubone) are
  only named in these docs.

## Hardscales (Escamaduras) — built 2026-12-04

**Since 2026-12-06** every option works on the new base (textured, Egomaniac head), built by
`work/make_options.py` (faces and muscle by `make_faces.py`); since 2026-12-13 the game shows
`work/mesh_hardscale_final.glb`: `work/make_game.py` builds the five heads (see *Redone mouths*) and
`work/make_final.py` puts the approved retopologised, symmetrical head in their place (see *New head*). The pre-2026-12-06 creator mesh is kept as `work/mesh_hardscale_creator.glb`
(copy it over `../mesh_hardscale.glb` and import to go back).

How the faces are made: the Egomaniac head is the base; each other face is a blend shape that
carries it to that head's shape using the generator's own jaw and head functions, plus the
brow ridge and eye size. Measured against the real builds (`neck_intransigent/implacable/sadistic`): the
skin of the head is within 1.0 / 1.7 / 1.8 mm on average (90% under 3 / 7 / 3.5 mm); the
bone plate within 0.4 / 0.2 / 0.6 mm. **Cruel** (the fifth face, made from the Implacable's head)
is the least exact: skin 3.1 mm on average, 90% under 13 mm, worst 25 mm; plate 1.0 mm on
average. Not carried: the lower fangs' larger size and the eye socket depth. Muscle: `muscle` and `muscle_low` (rebuilt 2026-12-06 in `make_faces.py`: the chest and the legs
now change a lot, and the lean side softens the relief instead of sharpening it, so no hard
corners remain). Every optional piece (crests, spines, tail, scars, scales) gets the face and muscle
keys it needs by copying the body's own delta at the skin under each vertex, so all of them
follow all four faces and the whole muscle range. The crest shapes were first drawn on the
Kaurka's original head and are remapped to this head by landmarks (nose, eye, back of the
skull) in `NY`/`NZ` of `make_options.py`.

**Teeth** (since 2026-12-06, `work/teeth.py`, called by `make_faces.py`): the teeth are no longer
carried by the face morph (which sheared them: the lower jaw moved more at a tooth's root than at its
tip, up to 46 degrees of lean). For each face every tooth is built again: its seat on the lip is
found once by ray casts on the Egomaniac's skin and carried by the face morph, so the dentition
follows a longer muzzle or a narrower jaw, and the tooth is a straight cone **perpendicular to the lip
line** of its jaw, with no lean to the sides (measured: 0 degrees sideways, at most 5.7 forwards or
back, the slope of the lip line; the shape is identical in every face up to the head's size).
The 18 teeth keep the 19-vertex topology and the UVs of `neck.py`, so only coordinates change. The
real builds `necks/neck_<name>.blend` still have the old teeth (they are only used to measure the
skin, and for the Intransigent's jaw, below).

Each tooth is set again on the face's own finished skin (the seat carried from the Egomaniac can be
a few mm off a morphed lip), and the four front teeth are clamped so a point never goes through the
opposite lip (`_room`, then a shrink until it clears). **Intransigent jaw**: its forward chin crumpled when
carried, so `make_faces.py` (`snap_jaw`) snaps the jaw-front vertices to the real build's skin and
relaxes them tangentially (jaw band against the real build: 0.04 mm on average, 99% under 1.9 mm).
It is applied to the Intransigent only; the other faces' carried jaws were judged fine.

**Dentitions** (`DENTITION` in `teeth.py`; a rule is "which teeth: length / width times the
reference", later rules override). The Egomaniac is the reference and is never changed:

| Face | Dentition |
|---|---|
| Egomaniac | the race's standard: a big canine up and down, then ever smaller teeth, all aligned |
| Intransigent | the Sadistic's, plus the upper **+x canine snapped** (a blunt stump, 55% left, cut on a slant with a ragged rim and a hollow) and shorter incisors |
| Implacable | smaller overall (x0.85); long slim canines; the four rear teeth of each side are flat **blades** for tearing; tiny incisors (x0.60) |
| Sadistic | thick and tall like a T. rex (x1.12 long, x1.40 wide), wider canines; the rear upper pair are **shark teeth** (flat triangles, x1.45 long); small stout incisors |
| Cruel | finer and longer (x1.15, x0.75 wide), the upper ones most (x1.32); vampire canines x1.42 long, x0.68 wide |

Measured on the five faces: every tooth stands 0 degrees sideways and at most 5.7 degrees forwards
or back; no two teeth intersect. Known limits: the shark teeth and blades are flattened 19-vertex
cones (broad triangles, no serration); the Intransigent's inner incisor on the -x side is a buried stub (it has
no room); a pale/red fringe of rim polygons at the lip exists on the Egomaniac too and is not fixed.

**Bone plate texture** (2026-12-06, `make_options.py`): every bone plate (the standard crest,
the great plate, the skull mask and the shield; horns and spikes keep the plain ivory, and so does the mosaic) wears the same suture
texture, a mosaic of bone plates with dark joints. It is a 72 x 72 px tile that repeats every 48 px
(30 cm at 6.2 mm per texel), painted in a free block of the 512 px atlas (x 91, row 397 from the top)
with the recipe of the standard crest in `neck.py` (`cells()`: cells of about 6 cm, joints x0.72, grain
1.5 cm, 1/40 quantisation); `paint_suture_tile()` asserts that no UV of the body touches the block.
`suture_uv()` lays every face of a plate on it by a planar projection along the axis the face looks
along (no streaks on the sides), wrapped to the face's own period: a 12 px margin repeats the tile, so
a face that crosses the edge still reads the right texels. Shell parts are flagged with `shell()` in
the builders. **Recolour fix:** the standard crest used to keep its texture in loose islands of the atlas
that the colour mask never covered, so it ignored the bone colour; its UVs now go to the tile too (the
old islands are unused) and `make_palette.py` counts the block as bone, forced (`TILE`), so every plate
follows the bone colour (checked in-game: black and greenish).

**Standard crest over the snout** (2026-12-06): the plate carried from the real build ended 3 cm short of
the nose (the snout stuck out ahead of it) and had the nose horn built in. `build_standard_crest()` cuts
its front off (y < -0.44, the horn with it) and joins a new front: eleven rows on the skin along the
top of the snout to its very tip (`PLATE_YS`, finer near the tip, each row a smaller arc so the end
closes like a dome; width `PLATE_HALF`, taken from the old plate's tongue). Thickness 4 mm at the tip
to 11 mm at the joint: the old plate stands 10 mm off the skin there and its cut edge is ragged, so
the front stays 1 mm above it until the edge is covered and dips under the plate further back (a
thinner front left the edge as a lip). Both are one object, `acc_headcrest_1`, and the scars lie on
the merged shape. The first row is 1 cm behind the Egomaniac's tip; each face carries it with its
snout. Cruel's and the Sadistic's longer snouts are covered the same way (checked on the five faces).

**Head features** (2026-12-06, `FEATURES` in `make_options.py`): horns and spikes that no crest carries,
each a piece of its own that fits any face and any crest (or none). Each is one slot with one mesh,
`acc_<feature>_1`. Since 2026-12-07 the creator lists them under **Accessories / Accesorios** as a check
box each (`RaceData.creator_accessories`; `Session.apply_look` shows the piece when `look["<feature>_1"]`
is true; all, none or any set; the Bone slider grows them). Anchors are on the Egomaniac
(mouth to y -0.37, eye at y -0.387 z 0.766, jaw angle near y -0.31, lower jaw z 0.65..0.69) and the
faces move them like the skin (`follow`). They use the ivory block like any horn, so they take the bone
colour.

| Feature | Mesh | What it is |
|---|---|---|
| Nose horn / Cuerno de nariz | `acc_nosehorn_1` | After `nose_horn_front.png` (user, 2026-12-12): a thick rhino-like cone on the bridge of the snout (y -0.47), flared into the nose, blunt tip leaning forward, with a low blade lying back from its foot towards the brow; 5.5 cm tall at Bone 0.3, 7 cm at 1. **It belongs to no plate**: it stands out of the bare head or of any crest (its foot is buried 1.4 cm, deeper than a plate is thick), on all five faces |
| Jaw horns / Cuernos de mandíbula | `acc_jawhorns_1` | At each jaw angle, at the end of the mouth, a big horn sweeping out and back (up to 7.8 cm) and a smaller one below it pointing back and down |

The user cut the list to these two (2026-12-06): the rows of cheek spikes and jaw spikes that were
first built are gone, and so is any facial spike but the two at each jaw angle.

Not modelled (asked for "later" earlier): spikes on the nape or the back of the skull.

| Control (EN / ES) | Values | What it does |
|---|---|---|
| Diet / Dieta | -1..1, 0 | The only build control, called Muscle / Musculatura until 2026-12-07 (replaces animality, build and shoulders, 2026-12-06). 0 is the base body; -1 lean (climber), +1 heavy (bodybuilder). Always defined, never Earthshaker (Tiemblatierra) fat |
| Personality / Personalidad | 5 buttons (the face; called Face / Cara until 2026-12-07; they wrap onto a second line when the panel is narrow) | **Egomaniac** (default) · Intransigent · Implacable · Sadistic · **Cruel** (the most serpentine: Implacable size, flat low skull, narrow snout). Blend shapes `face_2..5` of the head, plate and teeth (2026-12-06) |
| Bone / Hueso | 0..1, 0.3 | Grows the great plate, skull mask, crest and mosaic, the head features and the back and tail protrusions, from subtle to full. The standard crest does not change |
| Accessories / Accesorios (the head features) | check boxes, none ticked | **Nose horn / Cuerno de nariz** · **Jaw horns / Cuernos de mandíbula**, each on or off on its own (creator since 2026-12-07): all, none or any set, with any face and any crest or none. Meshes `acc_nosehorn_1`, `acc_jawhorns_1` (see "Head features" above) |
| Scales / Escamas | 0..1, 0 | Pointed keeled saurus scutes on top of the base's own sculpted scales, none at 0. First third: nape, shoulders, upper back, upper arms. Then mid and lower back, tail top and sides. Last third: forearms, outer thighs. **Never chest, belly, throat, inner sides, head, hands or feet.** Each scute takes the colour of the skin under it |
| Destiny / Destino | list (the crest; called Crest / Cresta until 2026-12-07) | **None** (default: bare head) · Standard / Estándar (the saurus plate, called Plate / Placa until 2026-12-13; since 2026-12-06 it reaches the very tip of the snout and has no horn: the nose horn is a head feature of its own, below) · Great plate (Gor-Rok, the white lizard: a rounded dome of overlapping scales over the skull that flares down the sides of the head, two thick horns out and back at the temples and two small brow cones) · Skull mask (Cubone-like, see `hardscale4.png` and the pixel-art reference: the creature's own skull pushing out through the skin of the head; eye sockets with the eyes showing, nostrils, **no horns or spikes of its own** (head features are separate); **no teeth of its own**, the mouth keeps the real ones). · **Crest** (named "Shield" until the user asked for the plain name, 2026-12-12; `bone_plate_shield.png`: a smooth shield, narrow at the nose and wide behind the brows, a boss between the brows, the back edge a crown of three lobes that carries on level over the nape; wears the suture texture) · **Mosaic** (`bone_plate_mosaic.png`: five columns by five rows of flat-topped scutes with grooves between them, covering the whole top of the head down to the brow and the snout, the back edge a fan of five spikes, the middle one longest; plain ivory, no suture tile, whose lines would cut across the scutes). All fit the five faces and, but the mosaic, wear the same suture texture (below) |
| Eyes / Ojos | list | **Plain** (no pupils) · Slit (gold iris with a vertical slit pupil, as on the old "Cruel" head). An overlay shell `acc_eyes_1` over the eyeballs, with its own iris block in the texture. Fits all five faces |
| Spawning / Desove: Scale colour / Color escamas | list | **Teal** (the texture's own) · Spell blue · White · Army green |
| Spawning / Desove: Belly colour / Color vientre | list | **Pale** (own) · Dark purple · Lime. Belly, chest and inner limbs, the skin without scales |
| Spawning / Desove: Bone colour / Color hueso | list | **Dull bone** (own) · Black · Greenish. Crests, horns, spikes, claws and teeth |
| Spawning / Desove: Eye colour / Color ojos | list | **Orange** (own) · Rot green · Black red. The eyes also shine (low roughness and a little glow) in every colour |
| Back / Lomo | list | None · **Curved spines** (default) · Plates (keeled bone plates and shoulder caps) |
| Tail / Cola | list | None · **Saw** (default) · Great spikes |
| Memories / Recuerdos: Face / Cara | check boxes, none ticked | Across the eye · Claw marks · Jaw (any set at once; since 2026-12-07, before a list of one) |
| Memories / Recuerdos: Crest / Cresta | check boxes, none ticked | Cracked · Gouges (any set at once) |

Bold = default. Every scar is fitted to each crest (and to the bare skull) and follows the
face. The eye and jaw scars are on the character's left side. The bone pieces use the ivory
block of the texture, tan at the skin and brighter towards the tips.

**Sections of the creator** (the user's names, 2026-12-06; built 2026-12-07; EN / ES): the build slider
is **Diet / Dieta**, the face buttons **Personality / Personalidad**, the crest list **Destiny /
Destino**; three groups have a heading: **Accessories / Accesorios** (the head features, check
boxes), **Spawning / Desove** (the four colour lists) and **Memories / Recuerdos** (the scars, check
boxes in a Face row and a Crest row). A check box is named `<slot>_<n>` (`nosehorn_1`, `facescar_2`)
and reads its text from `creator.<slot>_<n>`; ticking it sets `look["<slot>_<n>"]`. The tick boxes
are drawn by `MenuTheme` (a bone frame, filled when ticked), because the engine's default vanishes on
the dark buttons. There are no "all" / "none" buttons: tick or untick each box.

## Earthshakers (Tiemblatierras) — first pass 2026-12-02

| Control (EN / ES) | Values | What it does |
|---|---|---|
| Weight / Peso | -0.7..1, 0 | Leaner ↔ big soft belly |
| Definition / Definición | 0..1, 0 | Marked chest and abdomen |
| Scales / Escamas | 0..1, 0 | The body keeps the **relief scales of the original mesh** (shoulders, arms, nape, outer thighs; always there). The slider fills the gaps between them with generated scales, organically, tougher hide first: lower back, flanks and top of the tail in the first third, then the rest of the back, sides and legs, and last the soft belly, chest and inner sides, plus bony protrusions on shoulders, elbows and head. At the maximum almost everything is covered |
| Scale type (next to Scales) | list | **Armadillo** (stacked, approved) · Shell / Caparazón (hexagonal, turtle-like) |
| Face / Cara | buttons | Default · Alternative (greyed out: the mesh has none yet) |
| Tusks / Colmillos | list | None · Fangs / Cortos · Long tusks / Largos |
| Crest / Cresta | list | None · Bone crown / Corona ósea · Blades / Láminas (against the canon "no crest": keep only if the user confirms) |
| Knuckles / Nudillos | list | None · Knobs / Romos · Spikes / Puntas |
| Back / Lomo | list | None · Plates / Placas (stegosaurus) · Spikes / Púas |
| Plate pack / Pack de placas (2026-12-09) | list | None · Armadillo (banded plates) · Shell / Caparazón (hexagonal scutes) · Mantle / Manto (feather plates, like the tabletop miniature). A complete set, all on or all off: **not progressive**, independent from Scales and its type; it follows Weight and Definition |

## Smiley Ones (Sonrientes)

No mesh and no creator yet.

## Pending (requested, not done)

Earthshakers, asked on 2026-12-02:

- A less exaggerated belly, with weight gained more evenly: thighs, arms, neck and tail.
- The original mesh should not be the leanest middle point: at the minimum of the weight
  slider they should look a bit thinner than that, like a saggy-skinned turtle.
- Definition should also affect the arms (open question: textures or modelling).
- The alternative face.

Hardscales (Escamaduras):

- **Base mesh** (approved 2026-12-06): bare saurus head (wide skull, standing brows), eyes
  without pupils; the source body's back, trapezius and deltoids kept as they are, with the
  trapezius raised behind the head; throat with the sternocleidomastoids and curved
  collarbones of the face mesh; straight tail, 18 separate low-poly teeth, 512 px pixel
  texture that follows the modelled scales, standard crest as `acc_headcrest_1`;
  about 48k triangles. Generator `work/necks/neck.py`; the game mesh has about 24k body
  vertices plus the optional pieces (10 MB).
- **Five faces, all kept** (user, 2026-12-05/06): **Sadistic** (the first bare head, heavy
  jaw), **Egomaniac** (the default), **Intransigent**, **Implacable** and **Cruel**. Each is saved in
  `imported_models/hardscales/mesh_hardscale/work/faces/hardscale_face_<name>.blend/.glb` (textured, with
  eyes, teeth and the bone plate that fits it; `_raw.blend` is the head piece before joining
  the neck). The creator switches between them (see the table above).
  - Egomaniac: 92% size, jaws level, fine snout, soft brow, slightly larger eyes.
  - Intransigent: 95%, lower jaw about 1 cm ahead of the upper, heavy brow, bigger lower fangs
    (one non-manifold edge inside the mouth: fix if it is used).
  - Implacable: 88%, jaws level, shorter muzzle, narrow lower jaw.
  - Cruel (2026-12-06): the most serpentine. Built from the Implacable's head, not copied from the
    old head of the same name (it had errors): Implacable size (88% of the Egomaniac), flat and
    low in front, narrow and long snout, a hint of a chin, brow still standing, bigger eyes.
    Same height as the others (the crown keeps its height). New generator parameters `flat`
    (lowers the skull in front of the crown) and `narrow` (narrows the snout) and a negative
    `short`. Real build `work/necks/neck_cruel.*`, saved head `work/faces/hardscale_face_cruel.*`.
    Muzzle volume redone 2026-12-06 (`flat` 0.15, `snout` 0.84, `narrow` 0.12, `chin` 0.45: the
    first values, `flat` 0.50 and `snout` 0.72, made a flat bar): still the longest and most
    pointed muzzle, now with a top, sides and jaw of its own.
  - The first four: lighter jaw, hanging jaw corners drawn up, grooves beside the neck filled.
  - Rebuild a full body with `neck.py egomaniac|intransigent|implacable|cruel <outdir>` (`sadistic` is neck `D` unchanged);
    built as `work/necks/neck_<name>.*`, side by side in `work/necks/heads_compare.blend`
    (sheets `opciones_color.png` and `opciones_relieve.png`: rows Sadistic, 1 Egomaniac,
    2 Intransigent, 3 Implacable).
- **Saved copy of the approved model** (not in git, local only):
  `imported_models/hardscales/backups/kaurka_hardscale_opt/` (mesh, `.blend`, and `kaurka_hardscale_opt.py D
  <outdir>` to rebuild it as it was, before the neck-groove fix).
- **Saved copies** (not in git, local only): `imported_models/hardscales/backups/kaurka_hardscale_faces/` holds
  the heads (`heads/`), the full bodies (`bodies/`), the default model
  (`kaurka_hardscale_default_egomaniac.*`), the face and options meshes and their scripts.
- **Crests redone 2026-12-06** after the Warhammer Fantasy lizardmen references
  (`ref_saurus_plate_warrior.jpg`, `ref_saurus_white_spiked.jpg`): the first war crest read as a
  lion's mane and the first great plate as a triceratops (nose horn, brow horns and a frill),
  both removed. Redone again the same day after the user's Kroq-Gar sketch and two Gor-Rok
  images (a fan of flat spikes; a scale dome with side horns). To tune: spines and plates sit where the old head put them. The skull
  mask has no teeth since 2026-12-06 (it is part of the body, not a mask) and covers the snout
  with a front cap. The Cruel face's carried shape is rougher than the others (see above); the
  eye socket and the lower fangs are not morphed.
  **No crest has spikes on the jaw or at the back of the head** (user, 2026-12-06; those are
  separate features, see "Head features"): the (since dropped) war crest was a fan on the crown pointing up, the
  great plate has one pair of horns at the temples and two brow cones, the skull mask is plate,
  front cap and nostrils only. `jaw()` in `make_options.py` now serves the jaw and cheek features.
- **Bone plate reaching the snout** (like the tabletop miniature), asked on 2026-12-05: done on
  2026-12-06 in the standard crest itself ("Standard crest over the snout" above), not as a new option.
- Seen at extreme settings: Earthshaker scales sink into the body in dark patches (heavy
  weight or definition), and the Hardscale great plate reads as a box from the front.
- The legs come from the base body and have a **raised heel**; the canon says heel on the
  ground. The legs have not been touched.
- The mesh is not rigged: the test level plays the stand-in model. Scales and optional pieces
  are not bound to any bone yet.

Both: choices are kept only while the game runs (no save yet).

## How it works

- **Mesh:** `imported_models/<race>/mesh_<subrace>/mesh_<subrace>.glb` (not in git). The creator reads
  what the mesh has; a control is greyed out when the mesh lacks it.
- **Names inside the mesh:**
  - shape key `<slider>` on every mesh it deforms; `<slider>_low` is its negative side;
    `<a>_x_<b>` is a correction driven by a × b;
  - `scales_1..3` bring the scales out by zones; a second mesh `scales_hex` adds the scale
    type list;
  - optional pieces `acc_<slot>_<n>` (n from 1), or `acc_<slot>_<n>_<c>` for the version
    that fits head crest c. A list slot (`creator_slots`) shows the piece whose number
    `look[<slot>]` holds; a check-box slot (`creator_accessories`, `creator_memories`) shows each
    piece whose flag `look["<slot>_<n>"]` is true, so several can show at once (a head feature is a
    slot with a single piece, `acc_nosehorn_1`).
- **Race data** (`data/races/<race>.tres`): `creator_sliders`, `creator_faces`,
  `creator_slots`, `creator_accessories`, `creator_memories`, `creator_defaults`.
- **Texts** (`data/i18n/strings.json`): `creator.<name>`, `creator.<slot>_<n>` (list entries and
  check boxes), `creator.<slider>_low` / `_high`, `creator.face_<race>_<n>` (face names), and the
  headings `creator.accessories`, `creator.spawning`, `creator.memories`.
- **Code:** `scripts/menus/race_select/character_creator.gd` (controls; sliders with a middle
  point are listed in `TWO_SIDED`) and `Session.apply_look` (drives the mesh, also in the
  test level).
- **Test:** `--headless --path . -s res://tools/creator_test.gd` (it also checks the check boxes and
  that every text exists in both languages). `-- --creator` opens the tab for screenshots.

## Redone mouths (Hardscales (Escamaduras), 2026-12-07)

All five mouths are redone and in the game (rounded jaw edge, a little red past it, nothing joining the
jaws inside, symmetrical teeth, each head's own dentition). Each head lives in a copy in `work/mouth_trial/`:

- **Egomaniac** `mesh_hardscale_mouth_trial_v5.blend`, made by that folder's `fix.py` → `round.py` →
  `hollow.py` → `mirror.py` → `seat.py`, each on the previous one's output.
- **Intransigent, Implacable, Sadistic, Cruel** `mesh_hardscale_mouth_<name>.blend`, made by `head.py`:
  `blender -b ../mesh_hardscale_options.blend -P head.py -- <intransigent|implacable|sadistic|cruel>
  mesh_hardscale_mouth_trial_v5.blend <out.blend>` It carries the Egomaniac mouth through
  the face formula and gives it that head's teeth (`teeth.py`'s table), as mirror twins except the Intransigent's
  snapped fang; no tooth goes more than 2 mm into the other jaw. Each copy also holds that head's own pieces
  (crests, plates, scars, nose and jaw horns): the Egomaniac's game pieces through the same formula, because
  the face keys of `make_options.py` tore them. The list of pieces is the one in `mesh_hardscale_game.blend`, not the copy's, so a new piece
  (the shield, the mosaic) is carried too. `mouth_trial/run_heads.sh` runs the four heads at once (about a minute).

`make_game.py` assembles one body per head, `body_1` … `body_5`, each with **its own texture** (material
`hardscale_skin_head<n>`) and colour mask: the Egomaniac plus that head's key `face_<n>` from its copy. The head
pieces get their `face_<n>` keys from the same copies, and `face_<n>_x_bone` so the thickness slider stays right on
each head. It also:

- lifts the bone of the skull mask and great plate off the front teeth;
- closes the specks of skin that came through the brow of the skull mask (`pinholes.py`);
- lays out each head's hide on its own shape and draws its scales anew there (`unstretch.py`; no vertex moves), so
  no head has smeared pixels. Colour and light are read from the old texture vertex by vertex; the mouth, the red
  past the lips and the nostrils keep their texels. Only slivers stay stretched (under 2 cm² on any head).

**State 2026-12-08:** the per-head textures are approved by the user and in the game.

## Sixth head and Cubone mask trial (Hardscales (Escamaduras), 2026-12-10)

**Not in the game and not in the creator**: copies to be judged first. The creator's own "Skull mask" crest
(`acc_headcrest_3`) is untouched. The first try, the mask on a copy of the Egomaniac (2026-12-09), was deleted at
the user's request.

**Sixth head, `tyrant`** (working name; the user has not named it yet): the morphology of `hardscale4.png`, a
broad skull and a long muzzle that stays broad. It is a variant of `work/necks/neck.py` like the other five
(`s=0.96, depth=0.30, rear=0.40, width=1.0, reach=0.0140, chin=0.25, snout=1.0, short=-0.036, bridge=0.004,
brow=1.05, eye=1.0, fang=1.1, wide=1.12`). `wide` is a new parameter (default 1.0, so the other heads do not
change): the whole head is widened, a little less at the muzzle tip. Its dentition in `teeth.py` is the
Egomaniac's, a little longer (sides x1.12 long, x1.05 thick; front x1.10). The copy with the approved mouth is
`work/mouth_trial/mesh_hardscale_mouth_tyrant.blend`, made by `head.py -- tyrant` (head.py now accepts a head that
has no face key in the build: it skips the formula check and the slit-eye key). Its hide is still the Egomaniac's
texture, stretched; its own texture (`unstretch.py`), face key `face_6`, colour mask and creator button come when
the user approves it.

**Cubone mask** (`work/cubone_mask/`), every detail of `hardscale4.png`:

- `cubone_mask.py` builds `tyrant_cubone_mask.blend` (`blender -b -P cubone_mask.py`, a few seconds; `BONE=0..1` is
  the Bone slider, 0.8 by default). The pieces are drawn on the approved Egomaniac
  (`mouth_trial/mesh_hardscale_mouth_trial_v5.blend`, read only), where every crest is drawn, with
  `make_options.py`'s helpers (run up to its head features; `plate()` patched in memory to take tilted ellipse
  holes), then carried to the sixth head by the face formula, as `head.py` carries the crests, and set on that
  head's body. `render_head.py` makes Workbench renders, `open_view.py` frames the head in the Blender GUI,
  `previews/` holds the last renders.
- Objects: `cubone_skull` (helmet over snout, brow, cranium and cheeks down to the line of the upper teeth, thick
  bone edge, end of the snout capped; **tilted orbit** with a heavy brow and rim, a smaller **temporal opening**
  behind it, a **shallow dish** (plain ivory, no suture tile) between eye and nostril, two ridges along the crown,
  small slanted **nostrils**), `cubone_back_horns` (a horn at each rear top corner), `cubone_jaw_spikes` (three
  cones down each cheek behind the mouth corner), `cubone_nape_spines` (three **teal** fins along the midline of
  the crown, skin colour, leaning back). The upper teeth are the mouth's own, coming out from under the bone edge;
  the lower teeth and jaw are the character's.
- The three spike objects are separate on purpose: the 2026-12-06 rule is **no spikes on the jaw or the back of
  the head** in a crest (they are other features), and the reference has them. To judge, or drop.
- Not done yet: face keys so it fits the other heads, the `bone` key, the colour mask, the creator slot, and a
  lower-poly shell (6,468 vertices, tune `ROWS`/`NJ`).

## Nose horn, crest and mosaic plates (Hardscales (Escamaduras), 2026-12-12)

From three references in `docs/art/references/hardscales/`: `nose_horn_front.png`, `bone_plate_shield.png` and
`bone_plate_mosaic.png`. Tried first as copies in `work/crest_trial/` (`crest_trial.py`, `render_head.py`, `previews/`: kept as the
drawing board; `war_mosaic_trial.py` builds the mosaic, the horn and the crest exactly as `make_options.py` does,
on the Egomaniac copy, in seconds, for quick renders), approved by the user ("el cuerno está bien"), then moved into
`make_options.py` and **in the game and the creator**:

- The Destiny list is now: Standard (`acc_headcrest_1`), Great plate (2), Skull mask (3), **Crest** (4, called Shield until the user asked for
  "cresta sin más") and **Mosaic** (5, the last): `creator.headcrest_<n>`, EN + ES. The list needs the numbers contiguous from 1.
- **The war crest (Kroq-Gar) is gone** (user, 2026-12-12: "elimina la cresta de Kroq-Gar, que veo que no te sale lo que te pido", after two
  redesigns that did not match what they wanted). Its code (`WAR_*`, `war_thickness`, `war_crest`) is deleted and the crests after it
  moved up one number (great plate 3 -> 2, skull mask 4 -> 3, crest 5 -> 4, mosaic 6 -> 5; scars `acc_*scar_<n>_<c>` too). **Kept aside, not in the
  game** (the user asked): `imported_models/hardscales/backups/kroqgar_war_crest/` has its mesh (`kroqgar_war_crest.blend` / `.glb`, 2,054
  vertices, `bone` key, a `.gdignore`), a preview and `kroqgar_war_crest_code.py` (the builder plus the steps to put it back).
- **Crest** is built by `plan_plate()`: laid out in plan (each of the 57 columns runs from the front edge to its own rear edge, 71
  rows, so the outline is exact), with the rear standing off the skin as a canopy (the head falls away behind the skull; following
  the skin made a flap hanging down the nape). 8,094 vertices (`PLAN_ROWS`, `PLAN_NJ`), so the three lobes stay sharp; suture tile.
  `plate()` got a `cols` argument for it.
- **Mosaic** (`plate_mosaic()`): the first version was laid in plan like the crest, so it only covered a strip of the top (a ray from
  above misses the sides of the head: at the brow it fell into the eye socket and hung down as a sheet) and had 8,094 vertices. The
  version in use is the hand-laid one (**1,008 vertices**): columns by angle (`reach()`/`head_hit()`, down to `MOSAIC_EDGE`, a line above
  the eye), rows at fixed places on every scute (its corner, 1/4, 1/2, 3/4: `ROW_EDGES`, `COL_EDGES`, 4 x 4 quads each), then three rows
  up each spike (`SPIKES`) lying on from the base row; the rim sinks into the skin; plain ivory; spikes grow with Bone (0.6x to 1x).
  A third try (2026-12-12, scutes down to the nape, a separate crown of five spikes, `plate(..., diagonal=)`) looked too much like the
  war crest to the user and was **thrown away** at their request: its code is not kept.
- **Nose horn** = `acc_nosehorn_1` is the new horn (`thorn()` and a low blade, in `nose_horn()`), still the check box under Accessories,
  **in no plate**. The old small horn is gone. Checked on the bare head, plates 1 to 5 and the five faces.
- Scars: `acc_facescar_<n>_<c>` and `acc_crestscar_<n>_<c>` for c = 1..5 like for the other crests (`SHELLS` in `make_options.py`).
- Heads: the other four heads carry the pieces through the face formula as before (`head.py`; `COVER` pushes bone out where a brow shows
  through). Backups of the states before: `imported_models/hardscales/backups/mesh_hardscale_before_plates_2026-12-12/`,
  `.../mesh_hardscale_before_war_mosaic_2026-12-12/` and `.../mesh_hardscale_before_mosaic_nape_2026-12-12/` (each with a `.gdignore` and no
  file named `mesh_hardscale.glb`; the last one is the build that had the war crest and the mosaic now in use).
- The rule "no frill" (2026-12-06) was for the great plate; the crest only overhangs the nape a little.
- Not done: the Crest (shield) is still 8,094 vertices (not touched: the user has not asked for it to be lowered).

## Colours of the texture (Hardscales (Escamaduras), 2026-12-06)

Four lists recolour the 512 px texture without changing it. `make_palette.py` (Blender) writes
`imported_models/hardscales/mesh_hardscale/mesh_hardscale_mask.png` (the pieces' texture) and `..._mask_head<n>.png` (one per
head, listed under `masks` in the JSON by material name): a mask the size of the texture (R scales,
G belly and chest, B bone, A eyes) made by classifying each pixel by hue and saturation (the eyes
and the ivory block by their place in the strip, the suture tile of the bone plates by its place in
the atlas: all bone, joints included), and fills the mean brightness of each region in
`data/palettes/hardscales.json`. That JSON holds the colour of every choice and each region's
contrast; edit it to change a colour. `shaders/skin_palette.gdshader` paints a pixel with the
chosen colour times its own brightness over the region's mean, so the painted scales and relief
stay; the eyes also get low roughness and a little emission. `Session.palette_of` loads the JSON
and `Session.apply_look` wears the shader (as a surface override, over every surface using the
skin texture); the creator builds the lists from the JSON (`CharacterCreator._add_colors`).
Each mask's `.png.import` must keep `process/fix_alpha_border=false` and `detect_3d/compress_to=0`
(its alpha channel is the eye mask). Rerun `make_palette.py` after changing the texture.
**Background of the mask** (2026-12-06): only the texels the model's UVs really use get a region
(found by rasterising the UV triangles of every mesh that wears the texture, and the eyeballs, plus the strip's
blocks and the suture tile, grown 2 px so mip-mapping never reaches outside); everywhere else the mask is fully transparent
(0, 0, 0, 0), so the albedo's own dark-teal fill can never be taken for scales. `work/mask_preview.png`
shows the regions in flat colours on a magenta background, a colour no region has.

## Rebuilding the meshes (Blender 5.2)

The Hardscale scripts reduce the body to 18,000 triangles. The Earthshaker is built **in high
definition** (user, 2026-12-09): every triangle of the original, no reduction, and the body is the
original untouched, relief scales included; the low-poly version is a later step, only when the user
asks (`work/lowpoly/` keeps the old 6,500-triangle build and its scripts, which still smooth the relief away). Never give a backup `.glb` the game mesh's file name: the race
selection finds meshes by name.

**One file per head** (user, 2026-12-13): after `make_final.py`, `blender -b -P make_heads.py` writes
`imported_models/hardscales/heads/hardscale_head<1..5>_<egomaniac|intransigent|implacable|sadistic|cruel>.blend`: that head's body
(`muscle`, `muscle_low` keys) and every piece it can wear, already fitted to it (`bone` key, the face keys baked in), sorted
into collections (crests, horns, back, tail, scars, scales, eyes; only the body, eyes and Standard shown). For looking at and
editing by hand: the game does not read them and re-running overwrites them, so copy a file before editing it.

**New head** (approved and made official by the user, 2026-12-13; in the game, all five faces). Built on the Egomaniac
in three steps, then carried to the other heads:

1. `work/retopo_head.py <body object> <out.blend>` (on `body_review/egomaniac_base.blend`) mirrors the head (the +X
   half is the model, about x = 0.0012) and rebuilds triangles **only inside the circles the user drew**
   (`work/head_review/marks.json`); everything else keeps its own triangles and pixel hide. Option 1 (the default) is
   the user's choice. Nostrils are identical mirrored ovals, very dark teal inside; mouth corner and side of the lower
   jaw are smoothed. Four new lower front teeth (**22 teeth in all, not 18**) and the -X teeth mirror the +X ones.
   Fangs extended up into the upper jaw were tried and **rejected**: the upper teeth stay as they were.
2. `work/symmetrize_body.py <out.blend>` straightens the tail onto the middle and mirrors the +X half: body, hide,
   muscle keys, crests, spines, tail spikes and scales match on both sides. **Scars stay one-sided** and are re-laid on
   whatever moved under them. Nose horn, jaw horns and eyes are not touched.
3. `work/fit_crests.py <out.blend>` seats crests 1, 2, 3 and 5 on the new head: the bone ends in a clean 2 mm step, crests
   1 and 2 open around the head's own nostrils; **1** loses the tip over the teeth and the tongue over the nape; **2**
   loses the hooks beside the nostrils; **3** ends over its snout cap in one arch; **5** keeps its grooves. **4 is not
   touched.** Result, the source of the game's head 1: `work/body_review/egomaniac_crests.blend`.

`work/make_final.py` (after `make_game.py`) takes that file's body and pieces and carries skin, crests and scars
through the same face formula as `mouth_trial/head.py`, mirrored. Teeth, on every head (user, 2026-12-13):

- the approved dentition of each head, with -X the mirror of +X (the Intransigent's snapped fang stays one-sided);
- the four new lower teeth are **planted on that head by `retopo_head.py`'s rule**, not dragged over from head 1: just
  behind its own upper front teeth, as deep in its gum as its own lower front tooth, at 0.8 of that tooth. The script
  checks the rule gives back head 1's approved teeth. A pair moves apart if it would touch across the middle; on the
  **Sadistic**, whose lower jaw ends before the upper one, it sits about 5 mm further back and 1.5 to 3.5 mm deeper so
  the whole root stays in the gum.

Each head gets its own texture again, its scales mirrored too.

**Limit:** body, crests, scars, spines, tail spikes and scales come from `egomaniac_crests.blend`, not from
`make_options.py`. A change to one of those in the older scripts does **not** reach the game until that file is redone
(a new head-1 file from `mesh_hardscale_game.blend`, then steps 1 to 3).

**Hardscales** — base `work/necks/neck_egomaniac.blend` (made by `necks/neck.py`, from
`imported_models/hardscales/originals/Kaurka_body/Kaurka_body.glb`, untouched).

1. In `imported_models/hardscales/mesh_hardscale/work/`: `blender -b -P make_faces.py` (needs `teeth.py` next to
   it, and the real builds `necks/neck_<egomaniac|intransigent|implacable|sadistic|cruel>.blend`: to measure, and the
   Intransigent's jaw is snapped to its skin), then
   `blender -b -P make_options.py` (`PARTS=crests,features` builds only some parts; the default is
   `crests,features,back,tail,scars,scales,eyes`. A partial run leaves a partial `.glb`: always run the
   full build before copying it to the game).
2. `blender -b -P make_game.py` (needs the five copies in `mouth_trial/`). If `make_options.py` changed a head
   piece (or added one), run `BOOTSTRAP=1 blender -b -P make_game.py` first (it lets the copies lack the piece or hold an older one;
   the piece goes without its face keys for now), then `mouth_trial/run_heads.sh` (`head.py` for each of the four heads), then
   `make_game.py` again without `BOOTSTRAP` (see *Redone mouths*). Then
   `blender -b -P make_final.py` (see *New head*), `blender -b -P make_palette.py` (the colour masks), and copy
   `mesh_hardscale_final.glb` to `../mesh_hardscale.glb`.
3. `Godot --headless --path . --import`. The `.import` file has
   `meshes/ensure_tangents=false`, and `gltf/embedded_image_handling=3` (embedded,
   uncompressed) so a pixel texture stays crisp.

The earlier face mesh is kept, unused, as
`imported_models/hardscales/originals/mesh_hardscale_face/mesh_hardscale_face.glb` (renamed so the creator mesh is
the one picked).

**Earthshakers** — source `imported_models/earthshakers/mesh_earthshaker/mesh_earthshaker_original.glb`.

1. In `imported_models/earthshakers/mesh_earthshaker/work/`: `blender -b -P make_base.py` (the original body
   untouched, all 408,978 triangles, plus a vertex attribute `sculpted` marking where the original has relief
   scales, found from how sharply its normals turn, and a hidden copy `Earthshaker_smooth` without the relief
   that only guides the plate packs; about 5 minutes).
2. `blender -b mesh_earthshaker_base.blend -P make_creator.py` (sliders, generated scales that skip the
   `sculpted` areas, optional pieces; about 2 minutes).
3. `blender -b mesh_earthshaker_creator.blend -P make_plates.py` (the three plate packs
   `acc_plates_1..3`, each with the body's weight and definition keys; `PACKS=3` builds only some and
   `EXPORT=0` skips the `.glb`, to look at it with `render_shots.py`; about 1 minute). Writes
   `mesh_earthshaker_game.glb` (41 MB).
4. Copy `mesh_earthshaker_game.glb` to `../mesh_earthshaker.glb` and import as above. The first frame of the
   race selection stalls for several seconds while the mesh reaches the GPU.

The low-poly pipeline (`work/lowpoly/make_base.py`, `make_creator.py`) is unchanged and has no plate packs.
