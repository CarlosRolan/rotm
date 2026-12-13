# Hardscales (Escamaduras): character-creator variations

Traits the player can pick for a Hardscale (Escamadura). Every variant must still read as a Hardscale: a
muscular warrior with human legs (heel on the ground), built on the Warhammer Fantasy Saurus.
Base design in `docs/lore/kaurkas.md`; ranges and in-game names in
`docs/character_creator.md`.

## Confirmed (user, 2026-12-04; built the same day)

- ~~Animality, Build and Shoulders~~: replaced on 2026-12-06 by a single **Muscle** slider
  (below). The lore of instinct over reason stays in `docs/lore/kaurkas.md`.
- **Scales**: dragon / Warhammer Fantasy saurus type, as on the tabletop miniatures. The
  amount changes far more subtly than on an Earthshaker (Tiemblatierra). Never on chest or belly.
- **Bone crest and protrusions**: one slider, from subtle to full.
- **Crest types**: the standard crest (the saurus plate), Gor-Rok (the white lizard) style, a Cubone-like skull,
  a smooth Crest, a Mosaic of scutes, or no bone crest at all. All fit the five faces. (The Kroq-Gar
  war crest was one of them until 2026-12-12, when the user had it removed.)
- **Back and tail**: selectable bony protrusions, as in the photos.
- **Memories**: scars on the bone crest or on the face.
- **Height never changes.**

## Trial (user, 2026-12-09 and 2026-12-10)

- **Sixth head** (2026-12-10): the morphology of the head in `hardscale4.png`, **broad, with a long muzzle**. Built
  on a copy (working name `tyrant`); not a creator option until the user approves it.
- **Full Cubone mask** from `hardscale4.png`, every detail, now on the sixth head (the first try, on a copy of the
  Egomaniac, was deleted 2026-12-10): the skull helmet with a big tilted orbit, a heavy brow, a temporal opening,
  a dish between eye and nostril, nostrils, a horn at each rear top corner, three cheek spikes and three teal fins
  on the crown. It overrides, for this trial only, the "no spikes at the back of the skull / on the jaw" rules
  above; those pieces are separate objects so they can be dropped. The user will keep improving it from this head.
  Details in `docs/character_creator.md` ("Sixth head and Cubone mask trial").

## Confirmed (user, 2026-12-12)

- **Nose horn and two more bone plates**: from `nose_horn_front.png`, `bone_plate_shield.png` and `bone_plate_mosaic.png`.
  The nose horn is redone after the first picture (a thick cone, not a small spike) and stays a **selectable extra
  attribute** (the Nose horn check box), **built into no plate** and fitting any plate and any face. The two plates, a smooth
  **Crest** (first called Shield) with a three-lobed crown and a **Mosaic** of scutes with a fan of five spikes, are **selectable bone plates** (Destiny
  list) apart from the standard crest and the Gor-Rok crest. All three are in the creator and the game since
  2026-12-12; see `docs/character_creator.md` ("Nose horn, crest and mosaic plates").
- **Same day, after testing it** (user, 2026-12-12): the **Mosaic must be filled** (cover the whole top of the head like the
  picture, not a strip) and with **far fewer triangles**; the second to last list entry is called plainly **Crest / Cresta** (it was
  "Shield / Escudo") and the last **Mosaic / Mosaico**. (They also asked for the war crest to be redone as the standard crest but bigger,
  with lateral horns; see the last point.)
- **Mosaic, again** (user, 2026-12-12): fewer vertices was **not** the goal, but clean notches (no odd triangles) and an optimised mesh,
  with the fill running from the nape to the crest. My third version (scutes down to the nape and a separate crown of spikes) **looked
  like the Kroq-Gar crest, which was not wanted**: the user asked to **go back to the previous mosaic** (rows of scutes over the head
  with the fan of five spikes built in), which is what is in the game now.
- **Kroq-Gar war crest removed** (user, 2026-12-12: "elimina la cresta de Kroq-Gar, que veo que no te sale lo que te pido"): the Destiny
  list is Standard, Great plate, Skull mask, Crest, Mosaic. (The first one was called Plate /
  Placa until 2026-12-13, when the user renamed it **Standard / Estándar**.) The Kroq-Gar sketch notes below are kept as history only. They asked to **keep
  its mesh aside, out of the game**: `imported_models/hardscales/backups/kroqgar_war_crest/`.

## Confirmed (user, 2026-12-13)

- The first crest is named **Standard / Estándar** (it was "Plate / Placa").
- **Gor-Rok crest** (Great plate), from sketches on the Blender view, for every head: fill normally between the nape and the crest,
  without going past the crest's outline (no hollow, no hanging flap); rise upwards like the standard crest; small, subtle
  **nostrils** that do not pierce the bone. A preview is in
  `imported_models/hardscales/mesh_hardscale/work/crest_trial/previews/gorrok_before_after.png`; **not in the game until the user
  approves it** (the version before is `backups/make_options_before_gorrok_2026-12-13.py`).
- **Same day, marks drawn on that preview** (in the preview, not yet approved either): no bone **below a line that rises
  from behind the temple horn to the nape** (skin shows there); the **forehead stands up high above the eyes**; no ledge
  between the snout and the forehead. The last two are a reading of drawings without text, to be confirmed. Renders with
  the marks on top: `work/crest_trial/previews/gorrok_marks.png`; the version before the marks is
  `backups/make_options_before_gorrok_v2_2026-12-13.py`.

## Confirmed (user, 2026-12-05)

- **Default head:** a Warhammer Fantasy saurus **without the bone plate** (wide skull,
  standing brows). Not snake- or viper-like. Bone is only the creator option; the basic
  one is the standard crest.
- **Default head, second pass:** smaller than the first one; the lower jaw level with the
  upper (a receding one looks chinless and ridiculous); smaller jaw bones with a gentler
  angle, so the hollow between chin and neck is shallower; it must inspire intelligence and
  brutality at once, not a brute or a "chad" chin. Three versions were built and the user
  liked all three.
- **Faces** (2026-12-06): a Hardscale picks one of five heads (the fifth, **Cruel**, is below), apart from
  crests and bone plates: **Sadistic** (the first bare head, heavy jaw), **Egomaniac**,
  **Intransigent** and **Implacable** (the three smaller heads above, in that order of appearance: fine
  snout and soft brow; lower jaw slightly ahead and heavy brow; compact with a short muzzle).
  All are saved as separate pieces. **Egomaniac is the default** (user, 2026-12-06).
- **Cruel head** (user, 2026-12-06): the fifth face and the **most serpentine** of all (long
  flat snout; vertical slit pupils in its first version). Implacable size. Must be made *from the
  Implacable's head*, not copied from the first "Cruel" head, which had errors.
  Its muzzle must keep a **real volume** (user, 2026-12-06: the first version was a flattened
  bar): still the longest, most pointed snout, but rounded, with a visible top, sides and
  jaw, seen from the front, the side and above.
- **Crests** (user, 2026-12-06): the war crest (Kroq-Gar) and the great plate (Gor-Rok) must
  look like the original Warhammer Fantasy lizardmen, not like a lion's mane or a triceratops:
  no frill, no nose horn. Kroq-Gar (pencil sketch): a jagged crown, a fan of broad flat spikes
  at the back of the skull with a ridge of smaller ones along the top. Gor-Rok (white lizard,
  two images): a big rounded dome of overlapping scales over the head, thick horns at the
  sides, two small cones on the brow, spiked collar and back.
  **No crest adds a spike on the jaw or at the back of the head** (user, 2026-12-06): spikes
  on the jaw, cheeks, nape or the rear of the skull would be a separate feature, later. The
  Kroq-Gar fan therefore stands on the crown, pointing up, and the Gor-Rok horns stay at the
  temples.
- **Five heads, one body** (user, 2026-12-06): five heads for a single body, whose only build
  control is the Muscle bar; the eyes are the other feature.
- **Muscle** (user, 2026-12-06): the chest and the legs must change clearly too, and shrinking
  must never leave unorganic corners in the anatomy.
- **Colours** (user, 2026-12-06), three regions plus the eyes, each with its own list:
  1. scales: the current teal · Warhammer's default lizardman blue ("Spell blue") · white · army green;
  2. belly and chest, the inner skin without scales: the current pale · dark purple · lime green;
  3. bone (protrusions, toe nails and claws): the current dull bone · black · greenish;
  4. eyes: the current orange · rot green · black red; plus a shine on the eyes in every colour.
- **Skull mask** (user, 2026-12-06): not a mask but part of the Kaurka's own body, as if the
  skull came out through the skin to protect the head (the pixel-art reference with a bone
  skull over the upper head). **It has no teeth of its own**: the mouth's teeth stay the real
  ones. Eye sockets with the eyes showing, nostrils. **No spikes at the end (back) of the skull.**
- **Eyes** (user, 2026-12-06), a creator option: **plain** (no pupils, as the default) or
  **slit** (vertical slit pupils, as on the old Cruel head); colour as listed under Colours.
- **Muscle** (user, 2026-12-06): the only build control. The current Kaurka body is the
  middle of the slider; at the minimum it has fewer muscles, at the maximum more. Always
  defined, never as fat as an Earthshaker. No more shoulder width, climber ↔ bodybuilder or
  forward/back posture controls.
- **Teeth** (user, 2026-12-06), in this order of work:
  1. *Fix first, for every head*: teeth undeformed and **perpendicular to the jaw** (the lower-jaw
     changes had left some diagonal). Done 2026-12-06: `work/teeth.py` (see character_creator.md).
  2. One dentition per head, all built from the **Egomaniac, the reference** for every Hardscale
     face or mesh (it has to be very good): **Egomaniac** the race's standard, differentiated
     fangs, all aligned; **Cruel** finer and longer teeth, above all the upper ones, a vampire air;
     **Sadistic** wide, big, the most predatory, like a T. rex, plus a pair like shark teeth instead
     of molars; **Implacable** smaller overall but with more difference between incisors and the
     fangs that tear flesh; **Intransigent** almost the Sadistic's, with one broken fang.
     Done 2026-12-06 (table in character_creator.md). The user's check after step 1: the
     Intransigent's lower-jaw polygons were wrong and its front teeth clipped through the mouth;
     fixed by snapping its jaw to the real build's skin and clamping the front teeth.
  3. *Mouth* (user, 2026-12-07): a try at a rebuilt mouth (two clean jaws that open, with lips and
     gum shelves, on copies of the Egomaniac and Intransigent) was **rejected and deleted**. The
     Hardscale has **no lips**: its mouth is a crocodile's or a T. rex's, like the Warhammer
     Fantasy saurus (a bare jaw line with the teeth showing), and the try looked too closed in its
     rest pose.
     Second try the same day, at the user's request, **keeping the polygon structure** (existing
     vertices moved, teeth moved whole into their jaw): judged acceptable. Then asked for: a
     **rounded jaw edge** (a bevel) instead of a corner, and **a little gum red past the edge**,
     subtle, not a clown's mouth; and, once that looked good, **nothing joining the two jaws
     inside the mouth** (the pillars of skin deleted). The **Egomaniac was approved** that day and is
     in the game; the same is being done head by head, each first on a copy, with its own dentition.
  4. *Symmetry* (user, 2026-12-07): the dentition is **symmetrical**, each tooth matching its twin
     (the Intransigent's one broken fang is the only intended exception). Fixed on the redone Egomaniac;
     `work/teeth.py` still shortens each front tooth on its own side, so the other heads have not
     got it yet. No tooth may look like hanging in the air.
  5. *Lower front teeth and full symmetry* (user, 2026-12-13): every head gets four small teeth at the
     front of the lower jaw (22 in all), and head, body, crests, spines, tail spikes and scales are
     mirror-symmetrical. Scars stay one-sided, and so does the Intransigent's broken fang. In the game.
- **Bone plates** (user, 2026-12-06): every crest or plate type gets the **texture of the standard
  crest** (the bony joining lines of a skull). The standard crest's front horn must end **on top of
  the snout** (today the snout sticks out past the plate).
  Done 2026-12-06: the four plate types share one suture texture, and the standard crest now covers
  the snout to its very tip, without the horn (see character_creator.md).
- **Head features, as check boxes** (user, 2026-12-06): the **nose horn** becomes a feature of its
  own, independent of the bone plate (it can be chosen without one), and the **jaw horns or
  spikes** the crests must not carry (see Crests) join it. All of them in one list of check
  boxes: all at once, none, or any custom set.
  Built 2026-12-06 as independent pieces: **Nose horn** and **Jaw horns** (a big horn and a small
  one at each jaw angle, at the end of the mouth). The user's cut (2026-12-06): those two at each
  jaw angle are the **only** facial jaw spikes; the rows of cheek and jaw spikes first built were
  removed. They fit all five faces and all crests; where each sits is in character_creator.md.
  In the creator since 2026-12-07, with the scars as check boxes and the section names below.
- **Scars as check boxes too**, not a single choice: all, none or any set.
- **Creator sections** (user, 2026-12-06), Spanish names in quotes: scars under "Recuerdos" /
  Memories; horns and spikes (the head features) under "Accesorios" / Accessories; the face
  buttons under "Personalidad" / Personality; the colour lists under "Desove" / Spawning; the
  Muscle slider is "Alimentación" (or "Dieta") / Diet; the crest type is "Destino" / Destiny.
  Work order: teeth, then teeth variations, then the plate texture, then the nose horn and the
  head-features list, and only after the user approves those, the creator itself.
- **Every option must fit every face** (user, 2026-12-06), the Cubone-like skull mask of
  `hardscale4.png` included: crests, scars and the like.
- **Between the sternocleidomastoids and the shoulders** there is a valley, subtle and
  organic: no deep grooves, and the neck muscles still read.
- **Eyes without pupils** by default (slit pupils are the other option, above).
- **Texture on or off** is a choice in the creator.
- **Bone plate reaching the snout** (as on `ref_saurus_miniature_snout_plate.jpg`): done
  2026-12-06 in the standard crest itself (see Bone plates above).
- **Tail straight** in the character's T-pose.
- **Pixel texture** in the colours of the references: teal back, pale grey-green belly and
  inner limbs, ivory bone and claws.
- **Neck and posture:** head aligned with the body, short neck, not thrust forward. Thick and
  muscular with broad trapezius seen from behind, but not a bull neck. A slim neck is wrong:
  it reads as a snake head stuck on a human body.
- **Neck into the back:** the trapezius starts high, behind the head, and merges into the
  shoulders and upper-back muscles: no gap, no neck sunk into the back. In profile the neck
  must not look oversized next to the body. Deltoids keep their round shape beside it. No
  other musculature changes (our saurus is more muscular than the references on purpose).
- **Neck anatomy as in the face mesh** (`mesh_hardscale_face`): clearly visible
  sternocleidomastoids making a V down to the sternum, with hollows beside them. Slightly
  slimmer than the first neck D (same length and proportions): it must not look like a block.
- **Collarbones as in the face mesh:** curving up from the sternum to the shoulders. Never a
  dead straight level bar, not even with the arms raised (T-pose).
- **Teeth stay identifiable** through any change to head, neck or shoulders: distinct, well
  placed and well defined. The final mesh will be much lower poly, so fewer and simpler teeth
  are fine.
- **Texture follows the relief:** where scales are modelled, the painted scales line up with
  them.

## References

| Image | What to take |
|---|---|
| `hardscale_front_broad.png` | Broad shoulders, bodybuilder build |
| `hardscale_front_slender.png`, `hardscale_front_slender2.png` | Narrower, leaner builds |
| `hardscale4.png` | Skull head; block plates on nape and shoulders |
| `hardscale_low_poly.png`, `hardscale2.png` | Bone head plate, nape and tail scutes, large shoulder scales |
| `ref_saurus_*` (nine Warhammer Fantasy saurus, all with the plate) | Head, neck position and neck anatomy. Imagine the head without the plate for the default |
| `ref_saurus_miniature_snout_plate.jpg` | The plate that reaches the snout |
| `ref_kroqgar_sketch_crest.jpg` | Kroq-Gar's crest: a jagged crown of flat spikes at the back of the skull |
| `ref_gorrok_scale_dome.jpg`, `ref_gorrok_white_club.webp` | Gor-Rok's head: a rounded dome of overlapping scales, thick side horns, small brow cones |

## Proposals (not confirmed)

| Variation | Proposed range |
|---|---|
| Claws | Nail length |
| Colour and scale pattern | Blue-green, grey-violet and others; belly pattern |
