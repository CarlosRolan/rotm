# Graph Report - rotm  (2026-12-13)

## Corpus Check
- 14 files · ~20,494 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 89 file(s) not represented in the graph (top: .uid 33, .gd 29, (none) 9)
- WARNING: 89 of 139 files seen (64%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 102 nodes · 91 edges · 11 communities
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `4fce8b68`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Player movement: current state
- Menus: title screen and race selection
- Art style
- The Kaurkas
- Meshy Godot Plugin
- ROTM
- Earthshakers: character-creator variations
- Work plan
- Hardscales (Escamaduras): character-creator variations
- Smiley Ones: character-creator variations
- Character creator

## God Nodes (most connected - your core abstractions)
1. `Character creator` - 12 edges
2. `Hardscales (Escamaduras): character-creator variations` - 8 edges
3. `Art style` - 8 edges
4. `Earthshakers (Tiemblatierras): character-creator variations` - 8 edges
5. `Player movement: current state` - 7 edges
6. `The Kaurkas` - 7 edges
7. `Menus: title screen and race selection` - 6 edges
8. `Race selection screen` - 5 edges
9. `Pillars` - 5 edges
10. `Meshy Godot Plugin` - 5 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Communities (11 total, 0 thin omitted)

### Community 0 - "Player movement: current state"
Cohesion: 0.14
Nodes (13): 1. What the character can do, 2. Tunable parameters (what you can ask me to adjust), 3. How it is put together, 4. Test level, 5. Test tools, 6. Known limitations and next steps, Controls, Foot grip ("suction-cup foot" / "chameleon foot") (+5 more)

### Community 1 - "Menus: title screen and race selection"
Cohesion: 0.17
Nodes (11): Backdrops, Changing texts or adding a race, Character creator, File structure, Flow, Language, Menus: title screen and race selection, Race selection screen (+3 more)

### Community 2 - "Art style"
Cohesion: 0.15
Nodes (12): 1. Retro in the look, 2. Modern in the feel, 3. Vivid colour, not darkness, 4. Brutal in tone, Art style, Environments, Open questions, Pillars (+4 more)

### Community 3 - "The Kaurkas"
Cohesion: 0.25
Nodes (7): Earthshakers (Tiemblatierras), Hardscales (Escamaduras), Notes on the reference images, Open questions, Quick comparison, Smiley Ones (Sonrientes), The Kaurkas

### Community 4 - "Meshy Godot Plugin"
Cohesion: 0.33
Nodes (5): Features, Installation, Meshy Godot Plugin, Support, Usage

### Community 5 - "ROTM"
Cohesion: 0.33
Nodes (5): graphify, Meshes, ROTM, Tools, Where to look

### Community 6 - "Earthshakers: character-creator variations"
Cohesion: 0.17
Nodes (11): Built on 2026-12-02 (first pass, pending approval), Character creator: sliders and technical approach, Confirmed, Earthshakers (Tiemblatierras): character-creator variations, High definition and plate packs (2026-12-09), Proposals (to be confirmed), Requested on 2026-12-02, not done yet, Sliders (+3 more)

### Community 7 - "Work plan"
Cohesion: 0.40
Nodes (4): Character creator: approach, Pending, Phases, Work plan

### Community 8 - "Hardscales (Escamaduras): character-creator variations"
Cohesion: 0.22
Nodes (8): Confirmed (user, 2026-12-04; built the same day), Confirmed (user, 2026-12-05), Confirmed (user, 2026-12-12), Confirmed (user, 2026-12-13), Hardscales (Escamaduras): character-creator variations, Proposals (not confirmed), References, Trial (user, 2026-12-09 and 2026-12-10)

### Community 9 - "Smiley Ones: character-creator variations"
Cohesion: 0.50
Nodes (3): Confirmed, Proposals (to be confirmed), Smiley Ones (Sonrientes): character-creator variations

### Community 10 - "Character creator"
Cohesion: 0.15
Nodes (12): Character creator, Colours of the texture (Hardscales (Escamaduras), 2026-12-06), Earthshakers (Tiemblatierras) — first pass 2026-12-02, Hardscales (Escamaduras) — built 2026-12-04, How it works, Nose horn, crest and mosaic plates (Hardscales (Escamaduras), 2026-12-12), Pending (requested, not done), Rebuilding the meshes (Blender 5.2) (+4 more)

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Should `Player movement: current state` be split into smaller, more focused modules?**
  _Cohesion score 0.14285714285714285 - nodes in this community are weakly interconnected._