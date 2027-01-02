# Art sourcing, rendering and production order

This project needs numerous original characters and environmental assets. Do not attempt to generate or import everything before the small gameplay foundation works. The owner's approved artwork controls the production appearance. Each render/source decision requires approval under AGENTS.md.

1. **Reference baseline / no game art production yet:** movement-only prototype; camera distance and player scale. Android device proof.
2. **First concept/asset batch:** one approved hero, one raster swarm, one automatic weapon, a few required UI icons. One approved gothic library hall with matching alcove/nook and connector pieces. Material tests for dark wood, marble/stone, books, aged metal, stains. Validate camera hides small flaws while silhouettes stay clear.
3. **Library module kit:** build the complete connector mask family and enough themed variations to demonstrate endless composition. Include stairs/columns/walls/arches/window frames and furniture where they support the design. Use ENVIRONMENT_COMPONENTS.md and TEXTURE_LIBRARY.md.
4. **Procedural world + editor proof:** combine actual premade chunks with repeatable generation and built-in placement/validation tool. Measure seams, frame times and readability.
5. **Tarot and interface:** actual deck already supplied; inventory exact 78 faces and back, use original art. Rig/animate skeletal hand ritual; grant real bonuses. Approve icons from ICON_CATALOG.md.
6. **Audio system:** approved original gothic music, ambient loops, action feedback, item reveal, character voices and sparse narration. Do not narrate reports every few seconds. Compose or source only original/appropriately licensed music. Distinct cue profiles for menu, exploration/combat, rising pressure, boss and results; ensure voice/chat intelligibility and independent levels.
7. **Roster scale:** owner requested 450 individual unlockable character concepts: 50 in the base game, five DLCs of 50 and two DLCs of 75. Work from [CHARACTER_ROSTER_BIBLE.md](CHARACTER_ROSTER_BIBLE.md), select a small initial approved gameplay-representative batch, and render these in coherent batches grouped by visual family. Validate model and concept likeness, small-scale silhouette, weapon, animation, portrait and voice before expanding. No uniform recolors advertised as unique designs.
8. **Additional monsters and themes:** follow the [compact bestiary](MASTER_BESTIARY.md): review existing images, approve one reference per shared enemy design, and render only an actual approved gap. Prioritize the 27 base designs; each DLC adds just four or five, and 80 stage climaxes share these assets. Develop automatic powers, magic items and environment kits from approved concepts. Maintain component standards and license records.
9. **Linux:** after Android gameplay and content validation, use same data/art with tested desktop directional input and responsive layouts; no different gameplay design.

## Mobile enemy asset budget

The current bestiary design cap is 60 total candidates, of which only 27 belong to the base. Do not include concept sheets, unused alternates, high-resolution source artwork, or optional DLC models/textures in the base export. Use shared rigs/animations, atlases, compressed textures and material/effect variants; keep runtime asset references separate from stage encounter definitions. Review platform import/export dependency closure for each optional pack. Measure actual download and installation size, Android memory and dense-wave frame time before approval; no arbitrary byte estimate or guaranteed savings.

## Sourcing standard

Source candidates include properly licensed models, materials and textures from Epic Games/Fab or other sources that support Godot and commercial use. Each source must be reviewed for actual license, allowed engine, redistribution and attribution; do not treat free as synonymous with open. Do not import third-party source files into the public repo unless redistribution is permitted. Show owner specific candidate previews and links; no substitute graphics. Document model compatibility with camera scale, rig/animations, texture size, art style and performance. Model licenses must survive into release notices as applicable.

## Asset readiness register

Track stable ID, family, design/owner reference, proposed source or rendering brief, creator/source, license, approval state, master file and digest, runtime path, LOD/collision/texture budget, actual device test status and credit. One row per actual asset. Use the source catalog/texture/icon docs as needed backlog. No asset counts are claimed complete until they are inventoried and verified.


See [80 level concepts](LEVEL_CATALOG.md), [VFX and audio catalog](VFX_AND_AUDIO.md), and [bosses, missions and companions](BOSSES_MISSIONS_COMPANIONS.md). Render the original 50-character groups and the separate 25-character dragon/drow supplemental batches; approve concepts before rendering.

## Character geometry and shading · December 30, 2026

Player characters receive the highest per-model polygon budgets. Preserve silhouettes, joint deformation and prominent costume shapes in geometry. Bake fine relief such as embroidery, engraved armor and leather grain into tangent-space normal maps. Check readability and shimmer at gameplay distance in both orientations. Set numerical budgets after measuring representative scenes on Galaxy A26.

## Environment art queue

Use the [labeled, level-specific render kits](environment-render-kits/README.md), not unordered sheets of generic objects. Select a style reference and a representative floor/door/pillar/prop first, then render individual matching objects with their exact kit/asset IDs. Model appropriate licensed free base geometry with owner-approved customization, build signature props from scratch where needed, and optionally refine illustration-to-3D conversions in ZBrush, Mudbox or 3ds Max before retopology, UVs, baking and Godot import. Check licenses and approve each production sample. No service purchase or bulk generation authorized.
