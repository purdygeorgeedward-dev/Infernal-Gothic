# Texture and material library

Floor readability, modular seams and distant camera scale are particularly important. Build this library as separate approved texture assets, not baked overlays that force unique floors for every scene. No texture files generated or imported yet.

## Floor and ground surface sets

Each base material must tile seamlessly where appropriate and look coherent at the actual top-down camera scale. The same base can use approved tint/weather variants without extra textures.

| Surface group | Required texture variants / characteristics |
|---|---|
| Marble | White/gray veined, black/white veined, green/cream, red/burgundy, dark gray, black-and-white checker, alternating inlay, geometrical pattern, worn/chipped marble, cracked honed slab, circular center medallion (trim/decal), ornate mosaic with coordinated border and corner. |
| Cut stone | Large flagstones, small flagstones, uneven medieval slabs, dark slate, pale limestone, granite, sandstone, dungeon paving, cracked blockwork, rough concrete-like ancient mortar, cobblestones, polished stone with worn traffic path. |
| Wood | Wide dark oak planks, narrow oak boards, walnut, parquet herringbone/geometric, old polished boards, rough timber flooring, damp swollen planks, rotten wood, broken planks, blackened scorched wood; plank direction variants via UV alignment. |
| Tile / brick | Terracotta, ceramic checker, aged glazed tile, stone mosaic, patterned chapel tile, rough brick herringbone, cracked missing tile, wet stone, glazed low-shine tile. |
| Caverns | Dark limestone, rough damp rock, granite-like coarse rock, slate strata, shale, gravel, broken rock chips, compact mud, chalky mineral streaks, crystalline patches, wet slick floor with isolated reflectivity. |
| Forest | Brown woodland soil, packed path dirt, leaf litter (dry/wet), moss, pine needles, exposed roots, thin grass, thick grass, gravel path, dark humus, muddy path, patches of bare rock, decaying leaves. |
| Graveyard | Worn soil, moss-flecked stone path, packed grave dirt, uneven grass soil, muddy patches, loose gravel, cracked paving stones, leaf litter. |
| Water | Clear shallow still water, dark still pool, murky pond water, green swamp water, gentle flowing stream, reflective shallow flooded stone, animated ripples. Use separate material/mesh for depth and bank blending. |
| Infernal | Obsidian, broken basalt, scoria, charcoal, ash, scorched earth, cracked volcanic flats, glowing fissures, cooled lava, active molten channel, burned stone, charred embers; emissive maps only where intended. |
| Weather/exterior | Wet road, puddled stone, snow over dirt, packed snow, frosted stone, ice, sand, windblown grit, dust, dried mud, worn thresholds. |

## Walls, ceilings, trim and props

- Stone wall: limestone, dark gray blocks, damp masonry, cracked plaster and exposed stone, crumbling mortar, Gothic carved stone; lower/upper wall trim, corner strips, arch stone wedges.
- Wood: carved oak wall panels, bookshelves, decorative wood, aged painted wood, old doors, burnt/scuffed wood, unpainted structural beams; planks/wood grain.
- Metals: corroded iron, black wrought iron, tarnished brass, silver, copper patina, hammered steel, rusted steel, gilded worn metal, blackened armor metal. Distinguish genuine metallic surfaces from painted material.
- Glass: stained glass in muted jewel colors, dirty glass, broken panes, frosted glazing; transparency and emissive transmission as measured on target renderer.
- Fabrics: velvet, faded tapestry, brocade, linen, coarse canvas, leather, worn carpet/rug; folds and thread detail should still work at intended camera distance.
- Organic: bark, roots, foliage texture atlases with alpha, moss, mushroom caps, bone, weathered skull and creature skin surfaces based on approved concept art.
- Ritual/ornament: carved reliefs, gilded glyph trim, tomb inscriptions, stone effigies, ornamental tile borders, ornate medallions. Do not invent unreadable text as final art; actual symbols/art subject to approval.

## Separate decals and environmental overlays

| Family | Requirements |
|---|---|
| Wear | Fine fractures, deep cracks, broken edges, chipped stone, scuffs, scratches, worn traffic paths, polished worn spots. |
| Stains | Water stain rings, drips, damp areas, rust streaks, oil, dirt, dust, muddy footprints, moss/mold stains, soot, scorch, wax. |
| Gothic atmosphere | Blood droplets/smears/pools as appropriate to art direction, scattered leaves, cobwebs, bone fragments, ashes, dust, broken glass, debris patches. |
| Decorative overlays | Floor sigils, engravings, arcane circles, geometric stone inlays, borders, corner pieces, mosaics, heraldic medallions. |
| Infernal | Heat cracks, glow masks, soot burns, cooling lava seams, scorched footprints, ember flecks. |

Use alpha/masks for overlays; never bake a mandatory bloodstain onto every floor. Overlay colors, opacity, scale and orientation should be data-defined and tested. For Godot Mobile/Compatibility renderer differences, validate decal implementation early; use low-overhead mesh overlays/material layering where projector decals are unsupported or too costly. Avoid z-fighting and stacked transparent fill-rate spikes.

## Material deliverables

For opaque reusable textures: seamless base color/albedo (sRGB), tangent-space normal in Godot-compatible convention, roughness, optional metalness, optional ambient occlusion and height source; use emissive only where the material needs glow. For clay/wood/stone, metalness generally zero; metal maps for actual exposed metals. Do not force every asset to use every map. Keep source material maps saved separately; runtime packing/channel conventions documented before production. For foliage/decal assets preserve actual alpha and check edge halos/filtered mipmaps. Keep water independent: shader parameters for hue, roughness, flow, opacity/depth and foam/ripple masks, tested with the renderer.

Initial candidate master sizes 1024 or 2048 pixels for reusable base materials; final size and compression determined by measured camera footprint, texture memory and frame time. Hero environment detail may require more; tiny decorative props less. Use mipmaps and sensible UV scale. No fixed high resolution for everything. Check repeat artifacts over several tile spans, seamless corners, consistent surface scale, material color under actual level light and portrait/landscape camera framing.

## Asset acquisition and status

All textures are **needed** unless an approved existing asset is identified. Use original or licensed sources, retain license and provenance. Free assets do not imply open redistribution; check source terms. Do not upload private source material into a public repository before confirming authorization. Do not generate or replace imagery without owner approval. This is a detailed production list for George's rendering/art workflow and future individual asset sourcing.

For stage-specific palette, material, floor, inlay and surface overlay designs, see the MAT and HOR categories of [all 80 environment render kits](environment-render-kits/README.md). Keep visual ID on the render-sheet margin, not baked into actual texture. Corpse models and other horror props are distinct from texture overlays.
