# Standard modular level designer

## Purpose

The level designer is a standard game component, not merely a collection of Godot editor scripts. It allows levels to be assembled visually from finished, compatible, approved 3D chunks. The same catalog and serialization must work in the runtime procedural generator and the editor.

Keep editing separate from a survival run: no editing controls in live combat.

## Required workflow

- Select a theme and available approved chunks. Preview a thumbnail/model at the real game camera scale.
- Place, remove, move or rotate modules on standardized grid positions. Show a preview snapped to the footprint and socket compatibility before placement.
- Inspect edges, connection types, walkable areas, spawn sites and occlusion markers. Flag blocked paths and incompatible edges before allowing a level to be marked valid.
- Edit the layout by selecting and arranging actual pieces, including library alcoves, little reading nooks, long halls and large junctions. Allow decorative variants and curated landmarks.
- Provide clear selection, undo/redo and local save/load. Export an editable layout definition rather than duplicating model assets.
- Support previewing a procedural seed using the same generator. A designer can author chunk catalogs/rules, run generation, inspect problem locations and test a generated or hand-built layout.
- Launch a playtest with the actual game camera, collision, enemy paths and normal movement-only controls; return to the editor without destroying the saved layout.

## Suggested data contract

Level document: schema_version, level_id, theme_id, catalog_version/hash, mode (curated or procedural), seed if procedural, optional placed chunks (coord, chunk_id, rotation), approved overrides, spawn markers/references, wave definition ID and game camera preset. Use stable IDs and versioning. Never store native script code or arbitrary remote paths in a user map.

Chunk catalog consumes the same definitions used by TECHNICAL_ARCHITECTURE.md; ensure asset references resolve locally. Unknown IDs or mismatched catalog versions produce a readable import error. Never import unlicensed or untrusted scripts through a level file.

## Implementation divisions

- Catalog browser and preview
- Layout model and spatial occupancy
- Editor camera, touch/mouse selection and placement
- Socket graph and validators
- Command stack for reversible operations
- Versioned layout import/export
- Procedural generator preview
- Playtest bridge to RunController

Initial editor scope is single-cell authored chunks, supported rotations, matching sockets, visual placement, undo/redo and save/load/playtest. Multi-cell landmarks, streaming procedural preview at scale, Android editing UX and Linux UX follow stepwise. Final advanced controls require approval. The owner intends an excellent editor, not a throwaway debug tool; design its UI deliberately, with Android first and Linux second.

## Acceptance

1. Place three approved library sections and an alcove, rotate and relocate them, undo/redo, save, reload.
2. A valid placement produces no visible seam, navigation gap or overlapping collision.
3. An invalid placement is explicitly flagged (or rejected) before playtest.
4. Play the authored map and a seeded generated map through the same runtime.
5. Export and re-import without loss of IDs, rotations or coordinates. Opening a map never executes user-provided code.
6. Confirm on Android; improve keyboard/mouse workflow on Linux once authorized.

Public sharing, marketplace or online level downloads are not in the current scope.

## Rescue encounter markers

Author/place captive or stranded survivor markers, optional prerequisite locations, and extraction markers. Validate that both the target and extraction are reachable by ordinary gameplay movement, including generated chunk connections. Seeded preview must preserve encounter identity and avoid duplicate captives. See [Character collection, rescue and direct unlocks](CHARACTER_RESCUE_AND_UNLOCKS.md).

## Stage-specific style and chunk references

[The 80 labeled environment kits](environment-render-kits/README.md) contain five suggested CHK layout references per stage. Build each from separately approved reusable components and a consistent socket/footprint standard, then validate all legal opening masks, navigation, visibility, rescue markers and extraction routes. The engine chooses and composes compatible authored chunks on the fly, rather than streaming one enormous monolithic map. CHK concept images are not directly playable assets or replacement stage layouts.
