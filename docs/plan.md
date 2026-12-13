# Work plan

One conversation per phase, one thing at a time, try it in the game and commit when happy
with it.

## Phases

| Phase | Goal | Done when |
|---|---|---|
| 1. Basic movement | Walk, run, jump, steps and ramps, with the `Running` model | It plays with no visible faults |
| 2. Style and models | Decide polygons and textures | A sample model has been chosen |
| 3. Base model | A final body for one race, with skeleton | It moves well in the test level |
| 4. Animations and interaction | Fit them to that body | They match the environment |
| 5. Character creator | Variations | Options can be chosen in the selector |

- The test level stays basic: no particles or vegetation. The polished graphics go in the
  menus.
- First step of phase 1: remove the automatic leg adjustment and leave only the animation.
- Style (undecided proposal): compare the same character at about 1,500, 5,000 and 15,000
  triangles, with pixelated textures of 256–512 px.
- The character creator starts with the Earthshakers (Tiemblatierras).

## Character creator: approach

One base body per race with the variations on top. No model is generated per variation,
because every Meshy generation has a different mesh.

| Variation | How it is done |
|---|---|
| Weight and definition | Shape keys on the base body (Blender) |
| Head position and size | Bones (Godot) |
| Crests, horns, plates | Loose pieces attached to a bone |
| Scales | Textures, plus pieces for those that stick out |
| Different heads | The hardest because of the neck joint; last |

## Pending

- Remove the automatic leg adjustment (phase 1).
- Review the uncommitted git changes of `scenes/test_level.tscn`.
- Decide whether `graphify-out/` goes into git.
