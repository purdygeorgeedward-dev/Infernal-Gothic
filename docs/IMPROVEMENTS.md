# Infernal Gothic — Owner's ten improvement requirements

Recorded December 29, 2026. These additions strengthen the Vampire Survivors foundation; none authorizes a departure from movement-only combat.

| ID | Improvement | Definition and acceptance |
|---|---|---|
| IG-01 | Multiplayer | Online co-op using Epic Online Services for supported session/social services. Join a private game with actual friends; share the same world and combat; voice and compact optional text chat. |
| IG-02 | 3D graphics | Elevated top-down 3D world and characters. Camera kept far enough away to hide small mesh/texture flaws; recognizable silhouettes and efficient raster swarms. |
| IG-03 | Better character designs | Original fighting-game-like roster of individually named fantasy archetypes, distinct backstories, visual identities and starting abilities. Compare to approved concept art. |
| IG-04 | More beautiful, stylish levels | Cohesive detailed gothic/demonic art direction, atmospheric lighting, materials, scenery and readable paths. No generic empty floors as final art. |
| IG-05 | Better monsters | Original recognizable enemy families with different movement, silhouettes and attack patterns; impressive 3D elites/bosses plus raster sprites for small swarms. |
| IG-06 | Better powers and magic items | Original automatic weapons; meaningful attack patterns, relics/passives and evolutions; real effects, no manual combat buttons. |
| IG-07 | Cool music and voice-overs | Original gothic music and character/narration voice direction; mix for clarity, distinguish important feedback, keep narration brief and out of the way. No unapproved audio or copying protected music or actors' voices. |
| IG-08 | Excellent modular level design tool | A standard component of the game, a dedicated visual editor that uses the same premade chunk catalog, validation, generation and playtest systems. See [LEVEL_EDITOR.md](LEVEL_EDITOR.md). |
| IG-09 | More elaborate level designs | Authored premade chunks: library nooks, alcoves, corridors, halls, intersections and unique landmarks forming endless procedural maps. Support curated maps too. |
| IG-10 | Real tarot cards | Use the traditional Tarot deck (22 Major and 56 Minor Arcana) with actual names and the approved gold-on-black art, not invented cards. Skeletal hand reveals a real bonus at the start of a level. See [TAROT.md](TAROT.md). |

## Target platform priority

1. Android first. Current owner device: Galaxy A26-class smartphone; test portrait and landscape, touch drag, sustained swarm rendering, and multiplayer.
2. Linux second, using the same simulation, data, asset pipeline and levels. Map keyboard/controller directional input, mouse drag where useful, appropriate desktop screen sizes and audio controls. Do not maintain a different game.
3. Other platforms, release channels or control changes require separate approval.

Portability should be designed now; no Linux release work before the Android foundation is demonstrated without owner authorization. Public release licensing, signing and pricing are separate decisions.

## Rule of scale

The owner confirmed characters should be small on screen, far enough back that low-detail geometry and baked texture imperfections are not apparent. Develop the camera around approved living characters and a richly detailed chunk, not default Godot camera settings. Test against both phone orientations.

## Approval status

The requirements above are explicit owner direction. Character names, specific roster count, item stats, exact tarot bonuses, theme list, voice casting, music track list and editor advanced features remain proposals until approved.


Additional approved requirements: 400 total characters (50 + seven DLCs of 50); see [roster bible](CHARACTER_ROSTER_BIBLE.md). [80 proposed level concepts](LEVEL_CATALOG.md) have distinctive palettes and end bosses; [boss/mission/companion rules](BOSSES_MISSIONS_COMPANIONS.md) preserve movement-only combat. Extensive [alpha-channel effects and original sound](VFX_AND_AUDIO.md) are required.
