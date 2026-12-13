# Player movement: current state

What the character (the Saurus) can do today, how it is put together and what can be tuned.
It is there to pick the work up in each session without reading the chat. If something
changes, update this document.

Project: Godot 4.7.2, Jolt physics. Third-person game in the vein of Dark Souls / Valheim,
with a Valheim-like pixelated low-poly look and a dark, brutal tone. Protagonists:
lizardmen (like the Warhammer Saurus) who escape from underground.

---

## 1. What the character can do

| Ability | What it looks like / how it works |
|---|---|
| **Walk / run / sprint** | Walk 2 m/s, run 4.5 m/s (default), sprint 7 m/s. Each pace has its own cadence, step length, body lean, bob and arm swing. |
| **Feet that adapt to the terrain** ("Elden Ring effect") | Each foot looks for the real ground with a ray and plants there: stone, step or ramp. If one foot stands lower, the hip drops so it reaches. The feet neither slide nor go through the ground. |
| **Lifting the leg over obstacles** | On each step, the leg rises just enough to clear whatever lies between the rear and the front foot (e.g. a stone). |
| **Little steps when stopping or turning** | Standing still, if a foot is badly placed after turning or braking, it takes a short step to reposition. |
| **Reaction to movement** | Leans forward when accelerating, back when braking and inwards on curves. The tail lifts when running and swings. Standing, it breathes and looks around. |
| **Going up steps** | Climbs steps of up to 0.45 m by itself, walking, also on narrow-tread stairs (0.25 m), where the round base of the capsule rests on the edge of the next step. Those of 0.5 m or more need **Space**. |
| **Going down stairs and drops glued to the ground** | Going down steps or edges of up to one step (0.45 m) plus the capsule radius, the body sticks to the step below instead of flying off, even running or sprinting. Larger drops are a real fall. |
| **Mantling** (low ledges) | Ledges 0.45 to 1.5 m above the feet: press **Space** in front and it climbs up using its hands. |
| **Jumping** | **Space** where there is no ledge to climb. In the air it tucks its legs and stretches them down when falling. On landing it absorbs the impact. |
| **Grabbing ledges and hanging** | Jumping against a high wall, it grabs the edge by itself (up to 2.6 m above the feet at the moment of the grab): hands on the ledge, feet against the wall. |
| **Getting up from hanging** | Hanging: **W** or **Space** to climb (pulls with the arms, raises a knee and stands up on top). **S** to let go. |
| **Valheim-style camera** | Free mouse orbit over the shoulder, wheel to zoom. The character turns towards where it moves. |

### Controls

| Key | Action |
|---|---|
| WASD / arrows | Move (relative to the camera) |
| Shift (hold) | Sprint |
| C | Toggle walking |
| Space | Jump / mantle / climb up from hanging |
| S (hanging) | Let go of the ledge |
| Mouse / wheel | Camera / zoom |
| Esc / click | Release / capture the mouse |
| Tab | Model menu and back to the main menu (pauses the game) |

---

## 2. Tunable parameters (what you can ask me to adjust)

### Foot grip ("suction-cup foot" / "chameleon foot")

How readily a foot grips a sloped surface **is tunable**. Right now it is limited so that
walking looks normal. Before, the foot stuck to the side of rocks "like a chameleon or a
frog with suction cups".

| Parameter (in `SaurusRig`, visible in the Inspector) | Value | What it does |
|---|---|---|
| `max_foothold_angle_deg` | 35° | Steepest surface a foot plants on. If it is steeper, it looks for a flatter spot nearby. |
| `max_foot_tilt_deg` | 25° | How far the foot can tilt to adapt to the ground. |

**Pending idea:** a climbing or chameleon lizard subrace whose feet stick to the nearest
obstacles when walking or climbing. To get it, raise both values towards 90° and make
`_foothold()` prefer the nearest surface instead of the flattest.

### Movement and climbing (in `Player`, visible in the Inspector)

| Parameter | Value | What it does |
|---|---|---|
| `walk_speed` / `run_speed` / `sprint_speed` | 2 / 4.5 / 7 m/s | Speeds |
| `acceleration` / `deceleration` | 8 / 10 | How fast it starts / brakes |
| `turn_speed` | 9 | How fast the body turns |
| `jump_velocity` | 5 | Jump height (~1.3 m) |
| `air_control` | 2 | Steering in the air |
| `max_step_height` | 0.45 m | Highest step it climbs by itself |
| `mantle_min` / `mantle_max` | 0.45 / 1.5 m | Ledge heights for mantling with Space |
| `hang_max` | 2.6 m | Highest ledge it can grab in the air |
| `hang_drop` | 2.1 m | How far the body hangs below the edge |
| `climb_time` / `mantle_time` | 1.3 / 0.8 s | Duration of climbing up from hanging / mantling |

### How it walks (constants at the top of `scripts/saurus_rig.gd`)

Each table has three values, for **walking, running and sprinting**; in between they are
blended by speed.

| Constant | Values | What it changes |
|---|---|---|
| `STEP_LENGTH` | 0.55 / 0.95 / 1.3 m | Length of each step (shorter = faster cadence) |
| `SWING_FRACTION` | 0.42 / 0.6 / 0.66 | Part of the cycle each foot spends in the air (above 0.5 there is a flight phase) |
| `FOOT_LIFT` | 0.1 / 0.18 / 0.24 m | How high the foot lifts |
| `CROUCH` | −0.08 / −0.12 / −0.16 m | How far the hip drops (bent knees) |
| `BOB` | 0.03 / 0.06 / 0.07 m | Body bob on each footfall |
| `LEAN` | 0.14 / 0.26 / 0.4 rad | Forward lean |
| `ARM_SWING` / `ELBOW_BEND` | — | Arm swing / elbow bend |
| `STANCE_HALF_WIDTH` | 0.16 m | Distance between the feet |
| `MAX_FOOT_REACH` | 0.9 m | If a planted foot gets further away, it takes an emergency step |
| `MAX_FOOT_RISE` | 0.6 m | A foothold higher than this counts as a wall, not a step |
| `RUN_CLIP_BLEND` | 2.8 / 3.8 m/s | Speeds between which the model's run animation comes in |

"In the air" control (in `scripts/player.gd`): `COYOTE_TIME` (0.25 s) and
`GROUND_TOLERANCE` (0.7 m). While there is ground nearby, it does not count as air. This
keeps the legs from "getting stuck" when bouncing over rocks.

---

## 3. How it is put together

```
scenes/test_level.tscn   test level (main scene)
  Player (CharacterBody3D)              scripts/player.gd
    Collision (capsule 0.45 x 2.2 m)
    SaurusRig (Node3D)                  scripts/saurus_rig.gd
      [GLB model] / Skeleton3D
        SaurusPose (SkeletonModifier3D) scripts/saurus_pose.gd
    CameraYaw / CameraPitch / SpringArm / Camera
```

- **`player.gd` decides where the body goes.** States: `GROUND`, `AIR`, `HANG` and `CLIMB`
  (mantling or climbing up). It handles automatic step climbing (`_try_step_up`), ledge
  detection (`_find_ledge`) and the climbing sequence (`_climb_pose`).
- **`saurus_rig.gd` decides how the limbs move.**
  - Plans the steps in the world: each foot has a window in the gait cycle and the phase
    rules, so no foot can be left behind.
  - Finds footholds with rays (`_foothold`), computes the step's arc to clear obstacles
    (`_clearance`) and sets the hip height and the pose variables: lean, turn, arms, tail,
    head.
- **`saurus_pose.gd` applies the pose to the skeleton every frame.** It uses two-bone IK
  for legs and arms (`_solve_two_bone`), aligns the feet with the ground and moves spine,
  head and tail. The skeleton is Mixamo type.
- **`pixel_tex.gd` generates the pixelated textures** (no smoothing, triplanar projection).
  They are used on the scenery; characters carry no texture.
- **`model_catalog.gd` lists the available models** and **`model_menu.gd` is the menu**
  (Tab) to change model mid-game.

### The models

- **How the model is chosen:**
  - **From the race selection** (title screen → Start): that of the chosen race. See
    `docs/menus.md`.
  - **From Debug:** the last one picked in the Tab menu.
  - **Tab menu:** opens only with Tab. It pauses the game, remembers the last choice
    between sessions (`user://test_model.cfg`) and has a button to go back to the main
    menu.
- **Automatic detection:** any `.glb` inside `imported_models/` with a skeleton of Mixamo
  bones (`mixamorig_Hips`, legs and feet) appears. Meshes without a rig do not. To add a
  model, just put it in that folder.
- **Automatic fitting on load** (`SaurusRig.load_model`):
  - Centres the model on the hip, turns it to face forwards and scales it ×1.1.
  - Measures each model's ankle height.
  - Lowers the arms according to the rest pose: the dummy is in A pose and the Sentinel in
    T pose.
  - Puts no texture on it: each model shows with its own material (untextured Meshy ones
    come out flat grey).
  - The tail is optional.
- **Default: `Running`**, the general-purpose test character.
  - Mixamo skeleton, T pose, about 1,452 vertices (very low poly), ~1.8 m in game.
  - With its own texture, which is kept.
  - Brings the `Running` animation, used when running (see below).
- **`Crystal_Sentinel`**: the previous default (Meshy, about 89,000 vertices, T pose, no
  textures or UVs, tail without bones of its own). Also brings `Running`.
- **`saurian-test-dummy-proxy`**: the earlier dummy (A pose, with tail, about 85,000
  vertices). Brings only `Jump_Run`.
- **Command line:** `-- --model=<glb name>` forces a model; it also works with the
  screenshots and the gait test.
- **Animations:** idle, walk, jump and climb are procedural. For attacking, dying, etc.,
  export from Meshy with those animations.

### Running with the model's animation + corrected feet

If the model has an animation whose name starts with "run" (the Sentinel has `Running`), it
is used when running, with the feet corrected on the terrain (Elden Ring style):

- **Blend by speed:** procedural below 2.8 m/s and the animation above 3.8 m/s; in between
  they are blended (`RUN_CLIP_BLEND` in `saurus_rig.gd`). In the air, hanging or climbing
  it goes back to procedural.
- **No sliding:** on loading the model, the speed at which the planted foot moves back in
  the animation is measured (Sentinel: 5.7 m/s) and the animation plays faster or slower
  according to the real speed.
- **Synced with the procedural gait:** the moment the left foot takes off is measured, so
  the blend never crosses the legs.
- **Foot correction:** under each animated foot a ray is cast to the ground. The foot moves
  up or down by that difference with IK, keeping the animation's knee bend, and tilts with
  the slope when it is near the ground. The hip drops as needed for the lowest foot to
  reach.
- Code: `_update_run_clip` in `saurus_rig.gd` (blend and rays) and `_apply_clip` /
  `_prepare_clip` in `saurus_pose.gd` (pose, IK and measurement).
- **The models are in `.gitignore`**: the project does not work on another computer without
  them.

---

## 4. Test level

Spawn in the centre, facing north (−Z). Each area has a sign.

| Area | Where | For testing |
|---|---|---|
| Ramps 10°, 20°, 30°, 40°, 50° | East | Walking and running on slopes (the 50° one cannot be climbed: the limit is 46°) |
| 10 uniform-step stairs: 0.10 / 0.15 / 0.20 / 0.25 / 0.30 / 0.35 / 0.40 / 0.45 / 0.50 / 0.60 m | North-east (x 36–67, z −3) | Going up and down each step height. All are about 1.8 m tall, with a 0.45 m tread: they go up, have a landing and go down the other side. The 0.50 and 0.60 m ones are over the automatic climbing limit and need **Space** |
| Irregular stair, progressive stair (0.05 to 0.55 m, 5 cm more per step), narrow-tread (0.25 m) and deep-tread (1.2 m) stairs | Behind the previous ones (z −27) | Steps of mixed heights, finding the climbing limit, feet on small and large treads |
| Spiral stair (0.20 m, one full turn, 4.2 m) | East of the previous ones | Climbing while turning |
| Loose kerbs from 0.05 to 0.60 m (in 5 cm increments) | East, south of the stairs (x 46–72, z 4) | A single step up and down, each height on its own |
| Stone causeways: low, medium and high | West | Feet on stones at different heights |
| Field of 170 rocks | North, past the gate | Walking and running on very irregular terrain |
| Walls of 0.6 / 1.0 / 1.4 / 2.0 / 2.6 / 3.2 m | South, past the ruins | Mantling, grabbing and climbing |
| Tunnel, ruins, hills | Various | Scale and camera |

---

## 5. Test tools

- **Automatic gait test:**
  `Godot_console.exe --headless --path . -s res://tools/gait_test.gd`
  - Drives the character through sprints, 180° turns, zigzags, stops, rocks, causeway,
    ramps and stairs (0.15 / 0.30 / 0.45 / 0.50 m, irregular and narrow tread), and prints
    metrics per section.
  - Healthy values: foot–hip distance < 0.9 m, 0 feet out of reach, footholds ≤ 35°, foot
    tilt ≤ 25° and `air 0` (never entering the air state) outside jumps.
  - `top` is the highest height reached: on stairs it says whether it got to the top
    (1.8 m, 2.25 m the irregular one and 1.6 m the narrow-tread one). The 0.50 m one must
    stay at 0, because it needs **Space**.
- **Automatic screenshots:** start the game with `-- --screenshot=file.png` and options to
  place the camera, make it walk, jump on certain frames or take bursts. The full list is
  at the top of `scripts/test_level.gd`.
- **Contact sheet:** `tools/contact_sheet.gd` joins a burst of screenshots into a single
  image.

---

## 6. Known limitations and next steps

- **The texture "slides" a little** over arms and legs when moving, because the model has
  no UVs and triplanar projection is used.
- **While hanging the camera can end up behind the wall.**
- **No sideways movement while hanging** (shimmy) or rolling falls.
- **Pending:** attacks, dodge, death, etc. They need real animations or procedural ones.
  Animation clips can be mixed with the foot IK by removing `reset_bone_poses()` in
  `saurus_pose.gd`.
- **Saved ideas:** the sticky-footed subrace (see section 2).
