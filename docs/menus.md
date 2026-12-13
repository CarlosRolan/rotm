# Menus: title screen and race selection

How you get into the game, how the race selection screen works and where each thing is. The
race lore is in `docs/lore/kaurkas.md` and the art direction in `docs/art/art_style.md`.

## Flow

```text
Title screen (start_menu)
  ├─ Start ─► Race selection ─► Enter ─► Test level with that race's model
  ├─ Debug ─────────────────────────────► Test level with the usual model
  ├─ Settings ─► Settings (language)
  └─ Quit
```

- **The title screen is the project's main scene.** Pressing Play in Godot opens it.
- **Debug** goes in with the last model picked in the test level's Tab menu, or `Running`
  by default.
- **In the test level, Tab** opens the model menu, which has a **Main menu** button to go
  back to the title screen.
- Opening the test level directly (F6 in the editor) behaves like Debug.

## Race selection screen

- **Left:** the three subraces: Earthshakers (Tiemblatierras), Hardscales (Escamaduras) and Smiley Ones (Sonrientes).
- **Centre:** the model viewer, over a backdrop of each race's own.
- **Right:** name, epithet, lore description, height and what the race excels at. Races
  with a character creator have two tabs, **Lore** and **Customize**.
- **Bottom:**
  - the model's animations, or "default pose" if it has none;
  - **Back** (or Esc) to go to the title screen;
  - **Enter** to go to the test level.

### Viewer

- **Dragging with the mouse** turns the model **360°** and tilts the camera up to **15°**.
  Downwards it stops earlier (0.35 m above the floor), so it does not go through it.
- **Size:** the model is scaled to its race's height: Earthshakers 2.15 m, Hardscales 2.0 m
  and Smiley Ones 1.65 m.
- **Framing:** the camera adjusts to that height.
- **Animations:**
  - If the `.glb` has animations, the first one plays in a loop and there is a button for
    each.
  - If it has none, the model stays in its default pose.
- **Changing race:** with a short fade to black.

### Which model each race uses

Each race looks for its own mesh by name in any folder of `imported_models/`:

| Race | Own mesh | Provisional model |
|---|---|---|
| Earthshakers | `mesh_earthshaker.glb` | Crystal Sentinel |
| Hardscales | `mesh_hardscale.glb` | saurian-test-dummy-proxy (the lore treats it as the Hardscale prototype) |
| Smiley Ones | `mesh_smiley_one.glb` (does not exist yet) | Crystal Sentinel |

- **Viewer:** shows the race's own mesh if it exists, even without a skeleton. If it does
  not exist, it shows the provisional model.
- **Test level:** uses the own mesh **only if it has a Mixamo skeleton**, because the
  locomotion needs it. Otherwise it uses the provisional model.
- **Notices:** when the model is not the final one, the selection says so in orange, and so
  does the test level on entering.
- **When the rigged meshes arrive:** just drop `mesh_<subrace>.glb` into
  `imported_models/<race>/mesh_<subrace>/` and the race uses it with no code changes.
- **Changing the provisional models:** in `fallback_model` of each `data/races/*.tres`.

### Character creator

The **Customize** tab exists for races with `creator_sliders` in their `.tres`: today
Hardscales and Earthshakers. It scrolls if a race has more options than fit, and hides the
epithet and stats to make room.

Every option, its range, the mesh naming, the code, the rebuild steps and the pending work
are in `docs/character_creator.md`.

### Backdrops

All are made in Godot with low-poly geometry, pixelated textures (`PixelTex`), coloured
lights, fog and particles.

- **Hardscales:** war camp in a red rock canyon at sunset, on the surface.
  - Stone dais, palisade of sharpened stakes with beast skulls at the gate and a hide-roofed
    hut flanked by tusks.
  - Ribcage of a large prey, braziers with fire and embers, and red banners waving.
  - Dust in the air and mesas fading into the haze.
- **Earthshakers:** tauren-like village, but inside a great cavern instead of on a prairie.
  - Painted hide tents, carved winged totems and a bonfire.
  - Meadow of swaying grass.
  - Purple crystals and glowing green fungi.
  - Stalactites and a shaft of light coming through a crack in the ceiling.
- **Smiley Ones:** swamp at nightfall.
  - Great willow with hundreds of swaying hanging branches.
  - Dark reflective pools, water lilies, duckweed, reeds and cattails.
  - Dead trees in the green fog and glowing purple bulbs.
  - Fireflies and clouds of mosquitoes over the water.

## Language

- **English by default.** Settings (title screen) switches to Spanish; the choice is saved
  in `user://settings.cfg` and changing it reloads the screen.
- **Every player-facing text** is in `data/i18n/strings.json`, a single file with
  `{"en": {key: text}, "es": {...}}`. No hand-written text in the scripts: it is requested
  with `I18n.t("key", [arguments])` (autoload `scripts/i18n.gd`). If a key is missing in a
  language, the English one is used.
- **Race texts:** keys `race.<id>.name|singular|epithet|lore|height|strength`, read with
  `race.text("name")`. They are no longer in the `.tres`.
- **New language:** add its block to the JSON (with `language.name`); the selector shows it
  by itself.

## File structure

```text
scenes/menus/
  start_menu.tscn                         title screen
  settings.tscn                           settings (language)
  race_select/
    race_select.tscn                      race selection
    backgrounds/
      hardscales_bg.tscn
      earthshakers_bg.tscn
      smiley_ones_bg.tscn
scripts/menus/
  start_menu.gd
  settings.gd
  menu_theme.gd                           shared menu style (panels, buttons, texts)
  scene_paths.gd                          paths of the scenes in the flow
  race_select/
    race_select.gd                        screen, camera, interface and fade
    model_preview.gd                      viewer: scale, turning and animations
    backgrounds/
      race_background.gd                  base of the backdrops: materials, fire, lights, particles
      hardscales_bg.gd / earthshakers_bg.gd / smiley_ones_bg.gd
scripts/races/
  race_data.gd                            RaceData resource (a race's data)
  race_catalog.gd                         list of races and which model each uses
scripts/world/low_poly.gd                 low-poly geometry generator (rocks, tubes, terrain...)
scripts/i18n.gd                           I18n autoload: texts per language from data/i18n/strings.json
scripts/session.gd                        Session autoload: the chosen race across scene changes
shaders/foliage_sway.gdshader             swaying vegetation (willow, reeds, grass)
data/races/                               one .tres sheet per race (data; the texts are in i18n)
data/i18n/strings.json                    all texts, in English and Spanish
```

### Changing texts or adding a race

- **Texts:** name, epithet, lore, height and strength are in `data/i18n/strings.json` (in
  both languages). They must follow the canon of `docs/lore/kaurkas.md`.
- **New race:**
  1. Create its `.tres` and its `race.<id>.*` texts in the JSON.
  2. Create its backdrop: a script that inherits from `RaceBackground` and its scene.
  3. Add the path to `RaceCatalog.RACES`.

## Test tools

- **Screenshot of any scene:**
  `Godot_console.exe --path . -s res://tools/scene_shot.gd -- <scene.tscn> <out.png> [frames]`.
- **Race selection options**, added after it:
  - `--race=<id>`: initial race.
  - `--shot-yaw=<degrees>` and `--shot-pitch=<degrees>`: initial view.
  - `--anim=<name|pose>`: initial animation.
  - `--no-ui`: hide the panels to see the whole backdrop.
