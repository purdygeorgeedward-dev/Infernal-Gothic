# Visual effects and sound production catalog

Owner requires extensive alpha-channel transparency: luminous energy halos, sigils/graces, ghosts, lightning strikes, fireballs, burning levels, and other beautiful effects. Great graphics and original sound are major improvements, while responsive movement, automatic combat and unobstructed play remain non-negotiable.

## VFX families

| Category | Required approved effect assets / variants |
|---|---|
| Halos and auras | Circular/orbital glow halos, radial soft gradients, defensive aura rings, staggered protective sigils, pulsing rings, wisps, rune tracers, grace/holy-light aura, dark/demonic aura, poison haze, icy/chill aura. |
| Sigils and magic circles | Ringed floor sigils, ornate gold/black and glowing red variants, hand-drawn or approved engraved symbols, concentric arcane diagrams, direction/area indicators, pulse/activation, dissipating rings; keep projected decals from fighting floor depth. |
| Ghosts and spectral figures | Translucent apparition sprites, wispy veils, spectral trails, floating skull/mask effects, ghost material variant, ghost fade-in/out; visible on dark and light backgrounds, no hard alpha rectangle. |
| Lightning | Single jagged strike, branches, chain links between targets, short impact corona, cloud glow, ground arc, storm flash. Use authored sprite strips/meshes and timing, not intrusive full-screen repeated flashes. |
| Fire and infernal | Fireballs (core, moving flames, tail), impact burst, braziers and torches, burning floor wisps, crackling embers, flame tongues, molten lava glow, smoke and ash, fiery sigils, larger infernal portals. Levels may contain extensive environmental fires while combat remains legible. |
| Frost and water | Ice shard, frost burst, crystal edge, cold mist, ripples, foam, splash, steam, watery pulse, current ribbons. |
| Dark magic and poison | Shadow bolts, black mist, dark runes, venom droplets, spore clouds, thorn bursts, poison puddles, spectral chain, void rifts. |
| Weapon feedback | Metal blade arcs, slash trails, heavy impact shockwave, hammer dust, piercing bolt, ricochet sparkle, chain sweep, projectile trail, weapon evolution activation. |
| Pickup and character state | Small luminous XP gems, glow on pickups, heal, shield, hit, level-up, important upgrade, boss arrival and death. Use restrained UI rather than reports. |
| Companion effects | Orbit shields, pursuit trail, bat/falcon dive cue, paw strike, bite, spider web strand, snake coil, ghost/pet recall, protective zone. |
| Environmental ambience | Dust, falling leaves, rain/snow, drifting fire ember, distant flame smoke, water surface glow/ripple, cave motes, low fog, spectral window light, rune glimmer. |

## Technical discipline

Use original/approved RGBA raster effect sheets or sprite sequences with meaningful alpha; no black rectangle masquerading as transparency. Preserve transparency in master assets and validate at actual device scale. Choose alpha blend, alpha scissor/hashed cutout, additive and opaque emissive material intentionally. Use additive primarily for light effects, ordinary alpha for ghost/smoke, and cutout for sprite edges where appropriate. Verify renderer support and sorting; do not assume identical behavior across mobile and desktop. Avoid halos requiring a giant translucent quad for each enemy.

- Keep gameplay state and hit logic separate from visible VFX. Do not let a particle determine damage.
- Use pooled/batched sprites/meshes, shared texture atlases, material reuse, bounded particle lifetime and small billboards for high counts.
- Profile transparent fill-rate, overlapping quads, texture memory, draw calls, lights/shadows, heat and frame pacing when many automatic powers and fires coexist on the Android phone. Test both portrait and landscape.
- Reserve large/expensive VFX for meaningful moments; use reduced-VFX and screen-shake controls if owner approves. No performance setting silently changes mechanics. Prioritize enemy/hazard readability; flashes should not obscure the player.
- See [Godot 4.5 3D performance guidance](https://docs.godotengine.org/en/4.5/tutorials/performance/optimizing_3d_performance.html) and [renderer differences](https://docs.godotengine.org/en/4.5/tutorials/rendering/renderers.html).

## Original music and voice-over direction

The owner wants fantastic sound alongside beautiful graphics. Plan original compositions and recordings with permission, no copying protected music. Define a gothic/demonic style with distinctive themes per region, not identical background tracks everywhere.

- **Main theme / title:** dramatic atmospheric motif; memorable, not overblown.
- **Library:** eerie restrained orchestration, texture of distant bells and room ambience.
- **Cathedral:** organ-like textures, choral atmosphere, gothic percussion.
- **Forest:** unsettling natural ambience and dark melodic instrumentation.
- **Court:** decadent nocturnal classical influences, dramatic chamber textures.
- **Infernal:** aggressive dark rhythm, metallic and fiery ambience.
- **Abyss:** strange spacious, spectral or watery textures.
- **Escalation/boss:** rising pressure without making normal combat cues unintelligible.
- **Results/reveal:** brief original confirmation cues for meaningful accomplishments, including Tarot.
- **Ambience:** water, wind, wood creaks, fire, debris, distant creatures. Do not drown out enemy/weapon cues.
- **Character voices:** unique personality-defining greeting, short select/level-completion lines, limited situational vocalization. Avoid constant narration competing with action. Original casting/voice direction and approval required.
- **Bosses/villains:** brief recognizable entrance line or nonverbal roar and attack telegraphs; no giant report overlays.

Separate music, ambience, effects, character voices and multiplayer voice channels. Control priorities and repeated overlapping loops. Keep optional voice/chat intelligible. Volume settings are separate from combat. Record audio licenses and approvals in asset manifest. No actual music or voiceovers generated in this documentation batch.

