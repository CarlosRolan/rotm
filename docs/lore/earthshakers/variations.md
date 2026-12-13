# Earthshakers (Tiemblatierras): character-creator variations

Traits the player can choose when creating an Earthshaker. Every variant must still be
recognisable as an Earthshaker: a hulk with pillar legs, a low head with a bone plate and
elephant feet. Base design in `docs/lore/kaurkas.md`.

## Confirmed

| Variation | Range | Reference |
|---|---|---|
| **Build** (in the lore it varies with the individual) | From **pot-bellied** (large soft belly) to **defined** (marked chest and abdomen) | Pot-bellied: `earthshaker_mouth_arms.png`. Defined: `earthshaker_bony_protrusions.webp` |
| **Bony protrusions** (amount and size) | From smooth flat hexagonal plates to overlapping blades ending in points: bone crown on the head, bone pauldrons on the shoulders and bone points on elbows and forearms | Minimum: `earthshaker_mouth_arms.png`. Maximum: `earthshaker_bony_protrusions.webp` |

They can be combined freely: for example, pot-bellied with many protrusions, or defined
with smooth plates.

## Proposals (to be confirmed)

| Variation | Proposed range |
|---|---|
| Height | 2.0 – 2.3 m (the canon range) |
| Skin and plate colour | Warm earth tones: ochre, burnt orange, clay, stone grey |
| Areas with protrusions | Choose per area: head, shoulders, arms, back, tail |
| Tail length and thickness | Within "prominent, but smaller than arms and legs" |

## Technical notes

- Build and protrusions fit well as **blend shapes** (model deformers) for the belly and the
  size of the plates, plus **optional pieces** for the bone crown and the large pauldrons.
- Large protrusions change the silhouette: bear it in mind for head and shoulder
  collisions, and for dismemberment (see `docs/art/art_style.md`).

## Built on 2026-12-02 (first pass, pending approval)

Weight, definition and scales sliders, plus optional pieces: tusks (short fangs / long
tusks), crest (bone crown / low blades), knuckles (knobs / spikes) and back (plates /
spikes). Scales are real geometry (hex plates), not yet the texture and normal map below.
The low blade crest goes against the canon "no crest"; keep it only if the user confirms.

Feedback on 2026-12-02, applied: scales must look organic, protrude more on the back and
stay subtle on the belly and inner sides; the last third adds bony protrusions on
shoulders, elbows and head; the back "plates" are stegosaurus plates, clearly unlike spikes.

Selectable scale type (user, 2026-12-02): **armadillo** (stacked scale armour, approved) or
**turtle shell** (hexagonal plates).

## High definition and plate packs (2026-12-09)

- **The game uses the high-definition mesh** (user, 2026-12-09): the creator is built on the
  full original (408,978 triangles), not on the 6,500-triangle base. The low-poly conversion comes
  later, only when the user asks; its scripts and builds are kept in
  `imported_models/earthshakers/mesh_earthshaker/work/lowpoly/`.
- **The original's relief scales stay** (user, 2026-12-09, correcting the first build that smoothed
  them away): shoulders, arms, nape and outer thighs keep their sculpted scales at any slider value.
  The armadillo and the shell scale types only **fill the gaps** around them, progressively and
  organically: the Scales slider brings them out tough hide first (lower back, flanks, top of the
  tail), soft belly, chest and inner sides last, so the middle of the bar is where an armadillo has
  scales and the maximum covers almost everything. The plate packs below are a separate thing.
- **Plate packs** (user, 2026-12-09): three complete sets of plates, each an on/off choice in
  the "Plate pack / Pack de placas" list. A pack is **not progressive** and not tied to the
  Scales slider or its type: it is all on or all off, and it follows the Weight and Definition
  sliders. Reference: `docs/art/references/earthshakers/earthshaker_plates.jpg` (back of the tabletop
  miniature: overlapping feather plates over nape, shoulders and back, bone-coloured spikes and
  tail studs) and `earthshaker_bony_protrusions.webp` (cobblestone scales on forearms and thighs).
  1. **Armadillo** (stacked scale armour): rows of banded plates, each overlapping the next,
     over the back, upper arms, thighs, tail and the top of the head.
  2. **Shell** (turtle): big domed hexagonal scutes with seams between them, like a carapace,
     over the same areas.
  3. **Mantle** (closest to the photo): a mantle of big feather plates over nape, shoulders
     and back, small feathers on the head, a row of bone-coloured studs down the tail and
     bone-coloured spikes on the spine and elbows (a second material, "bone"). The photo's
     cobblestone scales on forearms and thighs are the body's own relief.

## Requested on 2026-12-02, not done yet

- A less exaggerated belly, with weight gained more evenly: thighs, arms, neck and tail.
- At the minimum of the weight slider, a bit thinner than the current mesh (which should not
  be the leanest point), like a saggy-skinned turtle.
- Definition should also affect the arms (open question: textures or modelling).

Every current option and range is listed in `docs/character_creator.md`.

## Character creator: sliders and technical approach

Decisions settled in the session of 2026-12-01. They refine the tables above; where they
overlap, this section is the newer decision.

### Sliders

The Earthshaker creator exposes three sliders plus at least one alternative face:

- **Weight**: from big soft belly to lean.
- **Definition**: from soft to marked chest and abdomen.
- **Scales**: how much skin the scales cover.
- **Face**: at least one alternative face besides the default.

Scales slider:

- **Fewer scales**: wide, smooth leathery belly and chest, turtle-like.
- **More scales**: scales cover more skin, chest included. At the highest values, subtle
  bony protrusions appear on the shoulders and elbows.
- The relief is **gradual**: no relief at the minimum, subtle at the maximum. It must not
  deform the mesh or add a thick layer on top of it.

### Technical approach (proposal)

- **Base body is smooth**, with no scales in the geometry (the current sculpted-scale mesh
  is only a silhouette reference).
- **Weight and definition**: shape keys in Blender.
- **Scales**: a texture plus a mask that spreads according to the slider; relief through a
  normal map whose intensity grows gradually; a subtle shape key only for the bony
  protrusions. Blender prepares the data, Godot drives it. The mesh needs UVs.
- **Second face**: shape keys on the same head in Blender, not another Meshy head.
- **Order**: generate, remesh to about 5,000-8,000 triangles, humanoid auto-rig, then UVs
  if missing, then shape keys.
- **Files**: do not overwrite the current mesh. Rename it to
  `imported_models/earthshakers/mesh_earthshaker/mesh_earthshaker_original.glb`; the new one will be
  `imported_models/earthshakers/mesh_earthshaker/mesh_earthshaker.glb`.
- **Keeping the current silhouette**: take screenshots of the current mesh, remove the
  scales with an image AI without changing silhouette or pose, then image-to-3D in Meshy.
- **Risk**: elephant feet with a raised heel may fail in the auto-rig and in the current
  movement code.

### Starting Meshy prompt

> Low poly lizardman brute, full body, A-pose, medium heavy build. Smooth leathery skin, no
> scales, no spikes. Wide flat head, short blunt snout, smooth bone plate forming a thick
> brow, small calm eyes, wide mouth with tiny peg teeth only on the sides, thick neck. Long
> arms reaching near the knees, huge forearms, hands with three fingers and one thumb,
> blunt nails. Wide hips, massive legs, knees bending forward, raised heels, round elephant
> feet with three hoof-like toes. Thick tapered tail held away from the legs. No clothes, no
> weapons, no base.
