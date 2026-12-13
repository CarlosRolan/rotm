# ROTM

Godot 4.7.2 third-person action RPG prototype. Playable race: the Kaurkas (lizardmen),
with a Valheim-style low-poly pixel-texture look and a dark, brutal tone.
The user writes in Spanish; reply in Spanish.
**Write every file in English** (content and file names), even when the request is in Spanish.

## Where to look

- **Art direction** (graphics, colour, lighting, environments, gore): `docs/art/art_style.md`,
  with style reference images in `docs/art/references/`. Read it before any visual change.
  Core rule: retro look (low poly, pixelated textures, Valheim / Risk of Rain 2,
  Torchlight 2 colours), modern feel (fluid animation, terrain-aware interaction).
- **Lore and creature design** (races, subraces, anatomy, behaviour):
  `docs/lore/kaurkas.md`. Read it before any character design, model, animation or
  art-direction change. The written text overrides the reference images.
- **Reference images**, one folder per subrace. Look at them, together with the lore
  doc, whenever a design or animation change concerns that subrace:
  - Earthshakers (Tiemblatierras): `docs/art/references/earthshakers/`
  - Hardscales (Escamaduras): `docs/art/references/hardscales/`
  - Smiley Ones (Sonrientes): `docs/art/references/smiley_ones/`
- **Character-creator variations** the player can pick for each subrace (body type, bony
  protrusions, etc.): `variations.md` inside each subrace folder above. Update it when the
  user decides a new selectable trait.
- **Character creator as built** (every option per subrace, mesh naming, how to rebuild,
  pending work): `docs/character_creator.md`. Update it whenever an option changes.
- **Player movement**, environment interaction and tunable parameters:
  `docs/player_movement.md`. Read it before working on the player, and update it when
  movement capabilities change.
- **Menus** (title screen -> race selection -> test level), race data in `data/races/`,
  the race backdrops and which model each race uses: `docs/menus.md`. Read it before
  touching menus, races or their backgrounds. The race texts must follow the lore doc.

- **Texts and languages**: the game's text is English by default, with Spanish selectable in
  Settings. Every player-facing string lives in `data/i18n/strings.json` (both languages),
  read with `I18n.t("key")`; never hardcode it in scripts. Details in `docs/menus.md`.

Keep these docs current: when the user settles a design question or adds a capability,
update the matching doc in the same session.

## Meshes

- `imported_models/` (not in git) is sorted by race:

  ```text
  imported_models/
    hardscales/
      mesh_hardscale/      the game's mesh (mesh_hardscale.glb) and colour masks; work/ = Blender build
      originals/           the meshes the user delivered (Kaurka_body, mesh_hardscale_face); the build reads them
      backups/             saved earlier versions, not used by the game
    earthshakers/
      mesh_earthshaker/    the game's mesh, its original and work/
    test_models/           Running (default test character), Crystal_Sentinel, saurian-test-dummy-proxy
  ```

  A race's game mesh is `imported_models/<race>/mesh_<subrace>/mesh_<subrace>.glb`
  (`mesh_hardscale`, `mesh_earthshaker`, `mesh_smiley_one`). Keep the file names: the race
  selection finds each race's mesh by file name anywhere under `imported_models/` (see
  `docs/menus.md`), and plays it in the test level once it is rigged. Only that file may be
  called `mesh_<subrace>.glb`.
- The test level's character is picked from an in-game menu (Tab), which lists every rigged
  `.glb` under `imported_models/` (`scripts/model_catalog.gd`). The default is
  `test_models/Running/` (the general-purpose test character); `Crystal_Sentinel/` and
  `saurian-test-dummy-proxy/` are older test models. Character models
  are shown untextured (their own material, no pixel skin), as the user asked.
- From now on the user delivers meshes **already rigged** (with a skeleton). When a new one
  arrives, check its bone names against `scripts/saurus_pose.gd` (expects Mixamo-style
  `mixamorig_*` names), its animations, scale, orientation and vertex count before wiring it in.
  Repose or edit using that skeleton, never a hand-made one.
- Mesh edits are done in Blender (`C:\Program Files\Blender Foundation\Blender 5.2\blender.exe`);
  never overwrite an original mesh.
- **Work from the original mesh. Reduce polygons only when the user asks or the task requires
  it.** Don't redo a delivered result at another definition unless asked.

## Tools

- Godot executable: `C:\Users\Rolan\godot\Godot_v4.7.2-stable_win64_console.exe`.
- Gait regression test: `--headless --path . -s res://tools/gait_test.gd`.
- Screenshot of any scene (menus): `--path . -s res://tools/scene_shot.gd -- <scene> <out.png> [frames] [--scene-args]`.

## graphify

This project has a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships.

Rules:
- When graphify-out/graph.json exists, run `graphify query "<question>"` before your first grep, search or source-file read for a codebase question, and put this rule in every subagent prompt that explores code. Read raw files only for lines the graph or an earlier read already located. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. When the answer is under a Markdown heading, `graphify section "<heading>"` prints that section's text, so the .md need not be opened. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `graphify update .` to keep the graph current (AST-only, no API cost).
- A committed graphify-out/graph.json is rewritten whole on every build, so a large diff to it in a pull request is expected. Do not flag it as churn or suggest skipping the graph rebuild or its hooks.
