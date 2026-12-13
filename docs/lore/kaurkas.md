# The Kaurkas

Lore and design document for the playable race. **This text overrides the reference
images**: the pictures in each folder are there to convey the idea, but if they clash with
what is written here, the text wins. The section "Notes on the reference images" says what
to take and what to ignore from each one.

- Race: **the Kaurkas** (singular: **the Kaurka**). *Kaurka* is a proper noun: never translate it. Lizardmen who escape from underground
  to the surface.
- Game tone: dark and brutal, not family-friendly or PG-13. Visual style in
  `docs/art/art_style.md`.
- The player chooses between **three subraces**: Earthshakers (Tiemblatierras), Hardscales (Escamaduras)
  (Escamaduras) and Smiley Ones (Sonrientes).
- The texts of the race selection screen (keys `race.<id>.*` in `data/i18n/strings.json`, both
  languages) summarise this document: if the canon changes, they must be updated too.

| Subrace | Reference folder | Character-creator variations |
|---|---|---|
| Earthshakers (Tiemblatierras) | `docs/art/references/earthshakers/` | `docs/lore/earthshakers/variations.md` |
| Hardscales | `docs/art/references/hardscales/` | `docs/lore/hardscales/variations.md` |
| Smiley Ones (Sonrientes) | `docs/art/references/smiley_ones/` | `docs/lore/smiley_ones/variations.md` |

---

## Quick comparison

| | Earthshakers (Tiemblatierras) | Hardscales (Escamaduras) | Smiley Ones (Sonrientes) |
|---|---|---|---|
| **Height** | 2.0 – 2.3 m | 1.9 – 2.1 m | 1.5 – 1.8 m |
| **Bulk** | The bulkiest; weight in the lower body; from pot-bellied to defined depending on the individual | Less bulky than the Earthshaker, but with very powerful musculature | The thinnest and slightest |
| **Legs** | Normal knee, raised heel (elephant foot) | **Like human legs: normal knee, heel on the ground** | Very high ankle, raptor-like (what looks like a backward knee is the ankle) |
| **Feet** | Elephant-like: wide, raised heel, 3 toes with hoof-like nails | Clawed | Velociraptor-like, ostrich-shaped, with a spur |
| **Hands** | 4 fingers (3 + thumb), large, like Jax (LoL) | 5 fingers with elongated nails | 3 fingers, great precision |
| **Scales** | The thickest, and covering the most skin | All over the body; large on back and shoulders | To be defined |
| **Head crest** | **None** (a bone plate, which can grow into a bone crown) | **Subtle**, on top of the bone protection | **The most exaggerated and elongated** |
| **Back crest** | No (bone plates) | Yes, sturdy | Very long scales that usually break |
| **Face** | Serene; small duck- or bird-like teeth (omnivore) | Hunting reptile, with bone protection | A mouth that does not close: an anglerfish "grin" |
| **Temperament** | Calm | Predator | Nimble-handed, quick-minded |
| **Strength in game** | Strength and endurance | Speed and high damage | Ranged precision and dexterity |

Silhouette recognition (Risk of Rain 2 style): the **Earthshaker** is the hulk with pillar
legs and elephant feet; the **Hardscale**, the broad-chested warrior with human legs; the
**Smiley One**, the small one with a huge crest and raptor legs.

---

## Earthshakers (Tiemblatierras)

**Canon**
- The largest and most physically prominent of the Kaurkas: **2.0–2.3 m**, heavy and tough.
- Wide bones and thick skin. **Their scales are the thickest of the Kaurkas and cover more
  skin than on the other subraces.** **Bony protrusions.**
- A less electric, calmer nature.
- **Omnivores** (the only omnivorous subrace). They have teeth, but much smaller ones, like
  those of ducks or birds. (The first description said "herbivore features, long horse-like
  face"; that is discarded.)
- **No scale crest**: what they have on head, shoulders and back are **bone** plates and
  protrusions. At their fullest they can form a **bone crown** on the head, which is not a
  crest of scales.
- **Customisable build:** from pot-bellied to defined. In the lore it depends on each
  individual; in the game the player chooses it.
- 3-toed feet like an elephant's. 4-fingered hands: 3 fingers plus thumb, like Jax's hands (League of Legends).
- **Normal knees (they bend forwards) and raised ankle**: the heel does not touch the
  ground, the weight falls on the front of the foot, as in an elephant. (It used to say
  "backward knees"; that meant this raised ankle.)
- The weight sits mostly in the lower body. Prominent tail, but not as much as their arms
  or legs.

**Visual description**
- **Silhouette:** wide, rounded shoulders, but the bulk concentrates below: wide hips and
  huge pillar-like legs. The torso depends on each individual's build: with a belly it
  accentuates the pear shape, defined it is more compact, but the weight is always at the
  bottom. The head sits low and forward, with almost no visible neck, sunk between the
  shoulders.
- **Head and mouth** — exact reference: `earthshaker_mouth_arms.png` (nails it):
  - Low, wide, flattened skull, with a short, wide, blunt snout, not elongated at all.
  - A **bone plate** of large tiles covers the top of the head and the snout like a helmet,
    and forms a thick visor over the eyes. In the base version it is smooth; with more
    protrusions it grows into a bone crown (see "Bony protrusions").
  - Small, calm eyes under that visor; serene, almost drowsy expression.
  - Wide mouth with a long corner, the lip line slightly drooping.
  - **Small, short, spaced teeth**, peg-like, barely showing over the edge of the jaw, like
    the serrated edge of a duck's or a turtle's. They are **on the sides** of the mouth: no
    fangs and **no large front teeth ("beaver teeth")**, a typical mistake of image
    generators.
  - Heavy jaw and thick neck with a dewlap and folds that merge into the chest.
- **Arms** — reference: `earthshaker_mouth_arms.png`: long, reaching almost to the knee.
  Large round shoulders, very thick forearms, thicker than the upper arm, and huge hands.
  The arm/body proportion in that image is the right one.
- **Hands:** large and thick, 4 fingers (3 plus thumb), like Jax's (League of Legends),
  with pale blunt nails.
- **Legs and feet** — exact reference: `earthshaker_legs.png` (spot on):
  - **Thigh:** huge and rounded, wider than the lower leg, with hexagonal plates on the
    outer face.
  - **Knee:** normal, bends forwards. Rounded, bulging kneecap, with a fold of skin right
    below. The legs are always somewhat bent.
  - **Lower leg:** short and very thick, almost as wide as the knee, straight as a column.
    Covered in thick, small scales, no bone plates, darker and reddish in tone.
  - **Ankle:** high and thick, ringed by horizontal skin folds. The heel is raised and does
    not touch the ground.
  - **Elephant foot:** short, wide and rounded, wider than the leg. It rests on its front
    part, with **3 thick, spread toes** ending in **large, pale, blunt nails**, like
    hooves, poking out in front.
- **Bony protrusions** — reference: `earthshaker_bony_protrusions.webp` (for the **head and
  shoulders**): at their fullest, the bone plates grow into overlapping blades ending in
  points:
  - On the head, a **bone crown**: pointed bone plates fanning back from the forehead, and
    a bone point over the snout.
  - On the shoulders, natural pauldrons of overlapping bone blades.
  - Smaller bone points on elbows and forearms.
  - The amount is selectable by the player (see `docs/lore/earthshakers/variations.md`).
- **Scales and plates:** the thickest scales of the Kaurkas, covering more skin than on the
  other subraces. On top, armadillo-like hexagonal bone plates on back, shoulders, arms,
  thighs, head and tail. Chest, belly, lower legs and feet have smaller scales (paler on
  chest and belly), without bone plates.
- **Tail:** thick at the base and tapering to the tip, medium length, dragging close to the
  ground. Hexagonal plates on top and smaller scales underneath. It is prominent, but less
  bulky than arms and legs.
- **Build:** customisable, from **pot-bellied** (large soft belly, as in
  `earthshaker_mouth_arms.png`) to **defined** (marked abdomen and chest, as in
  `earthshaker_bony_protrusions.webp`). In the lore it depends on each individual.
- **Colour** *(proposal)*: warm earth tones (ochre, burnt orange, clay), darker plates and
  cream belly.

**Movement** *(proposal)*: slow and heavy. Short, firm, wide steps, a lot of hip sway,
stable head. Starts, stops and turns slowly, and barely jumps. In the rig: raise `CROUCH`
and `BOB`, lower the cadence and widen `STANCE_HALF_WIDTH`.

---

## Hardscales (Escamaduras)

**Main reference:** the **Warhammer Saurus (Seraphon)**, with one difference: the knees are
human.

**Canon**
- The apex predator. **1.9–2.1 m**, less bulky than the Earthshakers and far more geared to
  hunting.
- Their body is a weapon: **5-fingered hands with elongated nails.**
- Scales all over the body. A scale crest along the back up to the head.
- **Bone protection on the head, with the crest on top.** The head crest is **subtle**.
- **Very powerful musculature**: less bulky than an Earthshaker (less mass, bone and
  belly), but with marked, compact muscle. They are even stronger than they look.
- Faster and more agile than the Earthshakers but not as strong. They deal much more
  damage.
- **Legs like human legs: normal knees and heel on the ground.** This sets them apart from
  Earthshakers and Smiley Ones, whose heel is raised.
- **They lean slightly forward when walking**, with a predator's air (werewolf,
  chimpanzee). **Careful: slightly, not badly hunched.**

**Visual description**
- **Silhouette:** muscular warrior with a broad chest and narrow waist, like the Warhammer
  Saurus: powerful shoulders and arms, strong human legs, head somewhat forward. The
  posture is alert and hunting, not hunchbacked.
- **Head:** hunting reptile with a strong jaw and carnivore teeth. Bone plate over the
  skull, with a discreet scale crest on top.
- **Body:** large scales on back and shoulders, smaller and paler on chest and belly.
- **Back crest:** a row of scales from the tail to the nape, shorter and sturdier than the
  Smiley Ones'.
- **Colour** *(proposal)*: blue-green like the Warhammer Saurus, or violet grey with a pale
  belly.

**Movement** *(proposal)*: tense and fast. Accelerates and turns sharply, head stable, like
a hunter that never loses sight of its prey. It is what best fits the current rig:
humanoid skeleton with normal knees.

**Current prototype:** the Meshy dummy we use (Mixamo skeleton, human knees) is a
Hardscale.

**Instinct and reason** (user, 2026-12-04): only Hardscales live this duality, how far they
let instinct rule over reason. The other subraces have a defined, recognisable culture and
personality. The *Animality* slider (posture) was dropped from the creator on 2026-12-06:
the Hardscale build is now a single *Muscle* slider.

**Head crest in the creator** (user, 2026-12-04): the player chooses none, war crest, great
plate or skull mask, each from subtle to full.

**Default head** (user, 2026-12-05; replaces "bone protection" above as the base look): **a
Warhammer Fantasy saurus head without the bone plate**: wide skull and standing brows.
**Never snake- or viper-like.** The bone plate is a creator option. **Intelligence and
brutality at once** (same day): a moderate lower jaw that reaches as far forward as the upper
one (never chinless), with a gentle jaw angle (never a square "chad" chin or a brutish face).

**Mouth** (user, 2026-12-07): **no lips.** Like the Warhammer Fantasy saurus, the mouth is a
crocodile's or a T. rex's: a bare jaw line with the teeth showing, not a mouth closed behind
fleshy lips. The jaw edge is **rounded**, not a sharp corner, and a **little of the gum red shows
past it** onto the skin: subtle and uneven, never a painted mouth.

**Neck** (user, 2026-12-05): short as on a saurus, with the trapezius rising high behind the
head and running without a break into the shoulders and upper back. It must not look like a
tube coming out of the back, nor oversized in profile.

---

## Smiley Ones (Sonrientes)

**Canon**
- The smallest and slightest: **1.5–1.8 m**, thinner than a Hardscale. Healthy, agile body.
- Extremely nimble-handed and quick-minded.
- **Very high ankle** (what looks like a backward knee is the ankle). Strongly digitigrade
  reptile legs (they stand on their toes), velociraptor-like. **They are not bird legs as
  such**: they are scaly and reptilian. Feet shaped somewhat like an ostrich's, **with a
  spur**.
- Elongated arms. **3-fingered hands.**
- They perfect the use of tools more than their distant cousins: much greater precision
  with thrown weapons and bows.
- **Head crest: the most exaggerated and elongated** of the Kaurkas, narrower than the
  Hardscales'.
- **Back crest:** scales so long that they usually break. They have them chipped, split or
  of uneven length, which gives them a ruined, corpse-like look. **It is the only "damaged"
  thing about their appearance**; the rest of the body is healthy.
- **Most distinctive trait: the mouth.** Their molars are so long that they cannot fully
  close it, which makes their bite very sharp and powerful for their size. Hence the name:
  a permanent macabre expression, like that of deep-sea fish.

**Visual description**
- **Silhouette:** small, with the huge head crest, the row of broken scales on the back,
  long arms and raptor legs.
- **Hands:** 3 long, skilful fingers, without fighting claws. Hands for using weapons, not
  for being weapons.
- **Tail:** long and conical, for balance when running and jumping.
- **Colour** *(proposal)*: olive, brown and muted orange (palette of `smiley_one_4.png`).

**Movement** *(proposal)*: very fast, high cadence, nervous head gestures. The best at
jumping and climbing. It will need a digitigrade leg IK (thigh, shin and metatarsus),
different from the current humanoid rig.

---

## Notes on the reference images

What to take and what to ignore from each image. The text above rules.

**Earthshakers** (`docs/art/references/earthshakers/`)
- `earthshaker_mouth_arms.png`: **the reference for head, mouth and teeth** (nails it) and
  for the **proportion of the arms** to the body. Shows the pot-bellied variant.
- `earthshaker_legs.png`: **the reference for legs and feet** (spot on).
- `earthshaker_bony_protrusions.webp`: **the reference for the bony protrusions at their
  fullest**, above all on **head and shoulders**, and for the defined variant (marked
  abdomen). It is a Warhammer miniature: **ignore** the weapon, the ornaments, the colour
  and the legs.
- `earthshaker.png`: the body is fairly good (mass, hexagonal plates, 3-toed feet and
  tail), but **ignore the head**: the mouth and teeth are not correct.

**Hardscales** (`docs/art/references/hardscales/`)
- `hardscale.png`: **yes** to the marked, powerful musculature, the back crest, the bone
  protection of the head and the claws. **No** to the raptor-like legs with a raised ankle
  (they must be human) or to the very hunched posture. Hands: they must have 5 fingers.
- Main external reference: Warhammer Saurus (the miniatures from the start of the project).
- `hardscale_front_broad.png`, `hardscale_front_slender.png`,
  `hardscale_front_slender2.png`: range of shoulder width and build for the creator.
- `hardscale4.png`: skull head and block plates. `hardscale_low_poly.png`, `hardscale2.png`:
  bone head plate, nape and tail scutes.

**Smiley Ones** (`docs/art/references/smiley_ones/`)
- In general, these images show creatures that are **too big and muscular**, with **huge
  claws** and a typical predator's **front fangs**. That is not a Smiley One: it is small,
  has skilful 3-fingered hands and its trait is the molars that will not let it close its
  mouth.
- `smiley_one_4.png`: **yes** to the idea of "jaws that do not close / permanent grin", to
  the colour palette and to the spurred foot.
- `smiley_one_1.png`: **yes** to the climbing and jumping silhouettes (agility).
- `smiley_one_profile.png`: **yes** to the raptor legs with the very high ankle and to the
  conical tail.
- `smiley_one_front.png`, `smiley_one_0.png`: **no** to the bulk or the claws.

---

## Open questions

1. **Smiley Ones' head crest:** do its scales break too, or only those on the back?
2. Final **colours and markings** of each subrace.
3. **Can all subraces** mantle, hang from ledges and climb, or is that exclusive to some?
4. **The sticky-footed subrace**, chameleon- or gecko-like (saved idea): fourth subrace,
   variant or enemy? See `docs/player_movement.md`, section 2.
5. **Story:** why they escape from underground, what they are fleeing and what they find on
   the surface.
