# Modular environment model catalog

**Production specification. No models created or imported.** Infernal Gothic uses premade 3D chunks, not generic empty procedural geometry. This catalog defines the components that become reusable scene kits. Owners approve source models and final art. Android first, Linux second; judge detail from the pulled-back combat camera.

Priority: P0 foundational library kit; P1 next gothic/crypt expansion; P2 other environmental themes. A model may be reused across kits with compatible materials; do not create separate copies just to change color.

## Architectural shell and traversal

| Family | Required modules / variations | Use / priority |
|---|---|---|
| Floor and foundation | Full square, rectangular span, quarter/half tile, edge, inset border, corner, raised slab, recessed slab, threshold, broken slab, circular/octagonal inlay | P0. Standardize dimensions and alignment; texture variants independent from mesh. |
| Walls | Straight short/long, solid, half-height, thin partition, interior/exterior corner, T and cross junction, end cap, doorway cutout, window cutout, ruined/broken, buttress attachment | P0. No unintentional gaps or collision seams. |
| Doors and frames | Single leaf, double door, arched stone frame, round/pointed Gothic doorway, ornate wooden door, iron grille, barred gate, portcullis, collapsed/broken door | P0 frames; P1 variety. Door states require explicit gameplay rules, not mandatory interact buttons. |
| Columns and pillars | Plain square, round, fluted, clustered Gothic, stone pier, half-column, pilaster, broken stump, capital/base separate | P0. Occlusion group so player cannot vanish behind columns. |
| Arches and vaults | Pointed Gothic, rounded Romanesque, double span, freestanding arch, arch with wall, rib vault, groin vault, ruined arch; straight and corner pieces | P0 pointed arches; P1 others. Roof/overhead mesh visibility controlled separately. |
| Stairs / elevation | Straight flight, short step, broad ceremonial staircase, corner landing, half flight, ruined stairs, ramp, platform, handrail | P1. Validate walkability on main gameplay plane; no new jump or climb input. |
| Ladders | Wood, iron, wall-mounted, portable, broken, ladder opening frame | P1 decorative initially; traversal behavior only if approved. |
| Windows | Tall pointed stained glass, rose/circular, narrow slit, iron lattice, rectangular mullion, broken stained glass, shutter, boarded window, window recess | P0 Gothic and library. Lighting and glass effect must be readable. |
| Rails and edges | Iron fence, balustrade, rail straight/corner/end, balcony edge, parapet, bridge side, low wall and ornamental posts | P1. Use matching connectors and collision. |
| Paths and transitions | Curved/straight path, crossroad, steps-to-floor, threshold strips, bridge deck, stone walkway, wooden planks, sewer grate | P0 floor continuity; P1 outdoor. |

## Library and interior furniture

| Family | Components / states | Priority |
|---|---|---|
| Bookcases | Tall wall shelf; low shelf; freestanding double-sided shelf; straight, corner, end pieces; empty, full, damaged variants; shelf units and carved side panel | P0 |
| Books and scrolls | Closed/open books, vertical book groups, uneven stacks, loose pages, scroll bundles, lectern manuscripts, toppled group | P0; batch small props |
| Tables/desk | Long reading table, round table, writing desk, lectern, library counter, side table, cabinet, drawer unit | P0 |
| Seating | Straight bench, high-back chair, stool, damaged chair, chapel pew, upholstered chair | P0 bench and chair; P1 |
| Fixtures | Chandelier, candle stand, wall sconce, lantern, brazier, fireplace, hearth, iron grate, candle clusters | P0. One light source where appropriate; avoid light per candle. |
| Storage | Chest, cabinet, shelves, crate, barrel, basket, rack, display cabinet, trunk | P0/P1 |
| Fabrics | Carpet strips and corners, ornate rug, banner, drape, curtain, hanging tapestry, worn torn variant | P1; keep gameplay silhouettes clear |
| Small décor | Inkwell, quill, bottle, beaker, goblet, candlestick, vase, decanter, tray, clock, skull paperweight | P1; no dense microgeometry |

## Gothic, cemetery and ritual ornament

| Family | Components / states |
|---|---|
| Statues | Saint, hooded figure, angel, kneeling figure, demonic idol, knight effigy, gargoyle, damaged statue, empty pedestal; each approved design |
| Tombs | Low grave, upright carved stone, family vault wall, mausoleum entrance, sarcophagus, coffin (closed/open/damaged), grave cross, stone slab |
| Sacred/occult | Altars, altar steps, pulpit, relic pedestal, ritual table, engraved stone, sigil medallion, ritual circles, sacred/desecrated material alternatives |
| Architectural ornament | Carved frieze, cornice, gargoyle waterspout, decorative arch trim, finial, spire, corbel, relief panel, iron scrollwork, damaged border trim |
| Chains/ironwork | Hanging chain, chained door, manacles as decorative set dressing, grille, cage, torture-themed atmospheric props, iron stakes, decorative hook |
| Ruin and debris | Rubble piles, broken column segments, shattered statue pieces, scattered stone blocks, broken glass, fallen beams, toppled shelf |
| Lighting | Standing braziers, candelabra, lantern poles, torch fixtures, candle groups, spectral glow emitters |

## Exterior, terrain and vegetation

- Terrain shells: flat ground, slope, cliff edge, bank, rock shelf, cave floor slab, cavern wall, stalactite/stalagmite, boulders, rubble, tunnel mouth, cave arch.
- Trees: bare oak, dead twisted tree, gothic cypress, pine, willow, exposed roots, fallen log, stump, snapped branches. Use canopy occlusion strategy; avoid giant tree hiding player.
- Ground plants: ferns, grass clumps, weeds, wildflowers with restrained palette, mushrooms, reeds, brambles, thorn clusters, vines, ivy panels, moss patches, thorn branches.
- Water: modular shoreline, river bank, shallow pool edge, bridge transition, basin, fountain, well, sewer channel, drain; surface material handled separately.
- Outdoor architecture: fence straight/corner/end, iron gate, cemetery entry, crumbled stone wall, path tiles, courtyard border, monument, bridge deck and rails.
- Infernal geology: obsidian pillars, cracked basalt blocks, ash terrain, magma channel, cooling lava edge, rock islands, glowing fissures, skeletal structures, demonic monument, portal frame.
- Weather variants: wet, dry, worn, frost, snow, scorched or soot-coated where approved.

## Finished premade chunks

**First production kit: Gothic library.** Build finished, fully furnished rooms with approved art. Suggested catalog: straight hall with shelving; mirrored shelf hall; aisle intersection; end nook; reading alcove; arched passage; long hall; square reading hall; crossing; T-junction; open central room; staircase landing; connector transitions; book-filled recess; damaged variant; curated landmark. Chunk openings use the same connector standard. Finished chunks need real collision, nav data, spawn/pickup markers, ceiling/column occlusion markers and theme tags.

**Additional kits:** cathedral/cloister, crypt/catacombs, graveyard, decaying castle, cursed forest, cavern, infernal fortress. Every kit needs a complete compatible connector family including 1/2/3/4-edge combinations; validator in technical architecture requires fallback variants for reachable masks.

## Delivery specifications

- Stable ID format: theme.family.variant (e.g. library.bookshelf.tall_end_01). Names are production references, not art generator prompts.
- Individually reusable GLB or approved equivalent, with correctly scaled geometry, canonical pivot, material slots, UVs, LOD/collision and attribution. No entire marketplace scene imported blindly.
- Export a low-cost simplified collision mesh separate from visual detail. Decide triangle/texture budgets after the first real mobile benchmark; no premature promise on counts.
- Check origin, snap dimensions, edge alignment, face normals, texture tiling, lighting, alpha and occlusion at actual camera scale.
- Catalog state: needed → source candidate → license checked → owner art approval → import → technical review → phone performance → accepted. An item is not complete because a download exists.
- Prioritize useful variations via shared materials and decal layers, not hundreds of unique meshes. Reuse asset IDs for variants where appropriate.

## Per-stage production labels

The [environment render kits](environment-render-kits/README.md) provide the artistic expression of these common geometry families across all 80 existing level concepts. Stable kit/object IDs identify source sheets and runtime assets; optional separate horror dressing applies only to appropriate levels. Reuse compatible connector geometry without reusing mismatched visible ornament. Use the common technical requirements above for each kit, not an arbitrary dimension from a render.
