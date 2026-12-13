# Art style

Art direction of the project. It applies to characters, environments, lighting, textures,
effects and interface. If a visual decision contradicts this document, either the document
or the decision gets fixed, but the contradiction does not stay.

Reference images: `docs/art/references/` (style), with one folder per race
(`earthshakers/`, `hardscales/`, `smiley_ones/`) for each subrace's design.
Design of each race: `docs/lore/kaurkas.md`.

---

## The idea in one sentence

**Retro look, modern feel.** It has to look like Valheim (low poly, pixelated textures) but
play like a current game: fluid animations, feet that adapt to the terrain, believable
physical interactions. Nobody should think the animations or the interaction with the
environment are 10 years old.

## References

| Game | What we take from it |
|---|---|
| **Valheim** | The main reference: the *game feel*, low poly with pixelated textures and atmospheric lighting |
| **Risk of Rain 2** | Clean, readable shapes, stylised low poly, creatures recognisable by their silhouette |
| **Torchlight 2** | The colour range: saturated, vivid colours, contrast of coloured lights |

Specific Valheim areas that set the colour tone:
- **Swamp:** green and purple lights, fog, damp and poisonous mood.
- **Black Forest crypts** (the skeleton tombs): gloom with coloured lights and ancient
  stone.
- **Meadows:** warm, luminous greens, a cosy feel.

---

## Pillars

### 1. Retro in the look
- **Low poly / medium polygon count**, like Valheim: clear silhouettes, no microscopic
  detail.
- **Pixelated textures:** small hand-painted textures, with uneven colour and painted
  shadows, and no smoothing when enlarged (*nearest*). See the Valheim goblin as a
  character reference.
- **Full screen resolution:** the surfaces are pixelated, not the whole image. It is not
  low-resolution "3D pixel art".

### 2. Modern in the feel
- **Animations are the project's priority.** Fluid, with weight, with anticipation and
  reaction.
- **Current-day environment interaction:** foot IK on the terrain, a body that reacts to
  accelerating, braking and turning, mantling and grabbing ledges (already implemented, see
  `docs/player_movement.md`).
- **Modern lighting and atmosphere** when we get there: shadows, coloured lights,
  volumetric fog, particles, like Valheim.

### 3. Vivid colour, not darkness
- Although most of the game happens **underground**, the game **is not dark**, at least not
  most of the time.
- **Jurassic colours:** jungle greens, earth, stone.
- **Purple and green lights are very important** (bioluminescence, crystals, fungi,
  poisonous water), as in Valheim's swamp and crypts.
- Contrast between cosy, luminous areas, meadow-like, and unsettling areas of purple and
  green light.

### 4. Brutal in tone
- Adult narrative and violence: **nothing like PEGI 13**.
- **Planned for the future:** dismemberment, decapitation and gore in combat. This shapes
  how models are prepared (see "Technical implications").
- The brutality is in what happens, not in turning the world grey and muted. Vivid colours
  and raw violence can coexist (Risk of Rain 2, Torchlight 2).

---

## Environments

- **Underground, above all:** caverns, and **great caverns with enormous ceilings that
  shelter jungles**.
- The cavern ceiling can work as a "sky": lighting from crystals, bioluminescence, openings
  to the surface.
- The surface exists: the Kaurkas escape from underground towards it. The
  underground/surface contrast is part of the story.

---

## Technical implications

**Current state of the prototype:**
- Procedural pixelated textures (`scripts/pixel_tex.gd`), always with *nearest* filtering
  with mipmaps.
- Texel density: **20 pixels per metre** in the world and **32 px/m** on characters.
  Characters have somewhat more detail than the world, as in Valheim.
- Triplanar projection (no UVs required). MSAA 2× for clean edges.
- Test scene: provisional lighting (sun + sky, Filmic tonemap), no fog, coloured lights or
  particles.
- **Race selection backdrops** (`docs/menus.md`): first use of the planned atmosphere.
  - Depth and volumetric fog, with a shaft of light in the cavern.
  - Coloured lights: braziers, purple crystals, fungi and green and purple bulbs.
  - Soft bloom and particles: embers, dust, spores, fireflies and mosquitoes.
  - Vegetation swaying in the wind.

**For future models:**
- Low-medium polygon count; with small painted textures, in the order of 128–512 px per
  character.
- **Prepare dismemberment from the start:** split the model into parts (head, arms, legs,
  tail) or mark cut zones, with stump "caps" and a flesh- or bone-coloured inside. It is
  much easier to do while modelling than to add later.
- Skeleton compatible with the current IK (Mixamo type).

**For future lighting:**
- Coloured lights (purple, green, amber) as the protagonists in caverns.
- Volumetric fog and floating particles.
- Soft bloom for bioluminescence.

---

## What to avoid

- A **dark, muddy** game of muted colours just because it is underground.
- A **childish or "family"** look that contradicts the brutality.
- **Stiff or dated animations:** sliding feet, abrupt transitions, lack of weight.
- Low-resolution pixel art of the whole screen: the textures are what is pixelated.
- Too much detail or realism in models and textures.

---

## Open questions

1. **Interface:** Valheim style (minimalist, runic) or something of the Kaurkas' own?
2. **Camera:** keep the Valheim-like free camera, or bring it closer in combat, Souls-like?
3. **Gore:** how much detail? Realistic blood colour, or a different one for the Kaurkas?
4. **Surface:** what does the world above look like compared with the caverns?
