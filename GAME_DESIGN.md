# Infernal Gothic — Game Design Document

> **Additional owner-approved requirements:** 50 base-game characters, five DLCs of 50 and two DLCs of 75 (see the [450-character roster bible](docs/CHARACTER_ROSTER_BIBLE.md)); dramatic varied [level concepts](docs/LEVEL_CATALOG.md), bosses at every level end, selected missions and automatic [companions](docs/BOSSES_MISSIONS_COMPANIONS.md). Extensive [alpha VFX and original audio](docs/VFX_AND_AUDIO.md). No extra continuous combat input.

> **Owner update (January 1, 2027):** Tighten the bestiary to a compact, visually distinct roster with named antagonists, reusable faction enemies and a mobile-conscious asset budget. See [Master Bestiary](docs/MASTER_BESTIARY.md) for the 60-design plan and [80 stage encounters](docs/BESTIARY_STAGE_ENCOUNTERS.csv). Existing artwork is evaluated before new rendering. Each level retains a designed final confrontation; no new gameplay inputs.

> **Owner update (December 29):** [The ten improvement requirements](docs/IMPROVEMENTS.md), [mandatory rules](AGENTS.md), [built-in modular level designer](docs/LEVEL_EDITOR.md), [real Tarot](docs/TAROT.md), and [design decisions](docs/DECISIONS.md) supplement and take precedence over older provisional choices. Android first; Linux second. Keep characters small at gameplay camera distance. Original music and voiceovers are intended.

**Version:** 1.0 design baseline · December 29, 2026  
**Developer:** Purdy Design  
**Engine:** Godot 4.5  
**Status:** Construction authorized December 30, 2026. Follow the technical milestone gates.

![Infernal Gothic](art/infernal-gothic-logo.png)

## 1. Product vision

Infernal Gothic is a top-down three-dimensional survival roguelite in the tradition of Vampire Survivors. It combines that game's extraordinarily accessible movement-only combat with rich 3D gothic environments, an original cast of survivors and horrors, a large arsenal of automatically activated weapons, cooperative multiplayer, and an opening tarot ritual.

The project should feel like a coherent, beautifully art-directed demonic world, not a collection of unrelated assets or a traditional fighting game. It should be immediately understandable, visually striking, replayable, difficult to master through positioning and build choices, and suitable for mobile play.

### Non-negotiable requirements

| Area | Requirement |
|---|---|
| Gameplay | Movement is the sole continuous combat input. Weapons attack automatically. |
| Controls | Touch and drag anywhere on the gameplay area. No permanent attack, dodge, aim or combo buttons. |
| Display | Portrait and landscape both supported; rotating must preserve the entire run. |
| HUD | Compact essential indicators at the perimeter; game action and character remain visible. |
| World | Beautiful premade modular 3D chunks that can form endless seeded procedural levels. |
| Camera | Elevated top-down view, carefully framed at sufficient distance to flatter simplified models and textures while retaining readability. |
| Art | Approved original ChatGPT-assisted concept designs, consistent creepy gothic/demonic treatment, original Infernal Gothic logo, Messoth font from Wesnoth Mobile. |
| Enemies | Larger characters and creatures are 3D; small swarming creatures use efficient animated raster sprites in 3D space. |
| Tarot | Skeletal hand presents a tarot draw and grants clear gameplay bonuses at the beginning of each level. |
| Multiplayer | Online friends can play a shared run; use Epic Online Services for supported free online services, including voice chat, with compact in-game text chat. |
| Process | Research the actual reference first. Document deviations and get owner approval; no off-spec systems introduced unilaterally. |

## 2. Reference research and adaptation

Vampire Survivors is a timed survival roguelite with minimal direct input. Its escalating hordes, automatic weapons, experience pickups, iterative level-up choices, weapon evolution and persistent progression are the gameplay foundation to study. The official [game description](https://poncle.games/vampire-survivors) and [store page](https://store.steampowered.com/app/1794680/Vampire_Survivors/) establish the general concept; the owner has described mobile touch-drag movement, rotation support and the modular feeling of the library stage from firsthand play.

Before writing the initial playable implementation, capture and document:

- How moving, releasing a touch and crossing the screen affect the character.
- Automatic weapon timing, attack targeting, damage, and cooldowns.
- How experience is dropped, picked up and converted into upgrade choices.
- How the density and variety of waves progress over a run, including elite and boss encounters.
- How the library level uses repeated corridors, nooks, alcoves and other reusable architectural areas.
- What is visible in the HUD during combat, and when selection screens legitimately interrupt play.
- Differences in portrait and landscape, including relative camera framing.

Record observations alongside the planned Infernal Gothic equivalent. Do not treat a title, a marketing screenshot or an assumed genre convention as a complete specification. Actual play/video comparison is a required gate before the vertical slice; the official descriptions do not establish every mechanical detail.

Infernal Gothic deliberately differs in visual presentation, original characters and weapon names, 3D levels, modular chunk generation, the skeletal-hand tarot ritual, and its own online multiplayer architecture. No original Vampire Survivors source code or protected assets are required.

## 3. Player experience and run lifecycle

### Front end

A title screen displays the approved logo. The primary experience flows directly from character and level selection to a solo or friends lobby and then the tarot presentation. Use clean menus with the approved Messoth font, accessible text sizes, and the game's visual style.

Player options belong in menus: audio, graphics, display, input and social settings. Avoid cluttering the battlefield with settings controls.

### Opening tarot draw

Before the level begins, a skeletal hand enters the frame, draws/presents the selected card or cards with their ornate backs, and reveals the bonus. Keep the presentation brief, atmospheric and clear. Apply the effect to the run before the first enemy wave. The game should not repeat tarot dialogue during active combat.

The supplied deck artwork defines the visual identity. Exact number of draws, choice rules, card rarity and effects are to be approved as part of balancing; do not assume random punishments or curses are authorized simply because the theme is demonic.

### Core run

1. Spawn the survivor at a valid location with their starting weapon and active tarot bonus.
2. Begin the survival clock and wave director.
3. Player touches and drags to move. The world is explored while automatic weapons operate.
4. Creatures approach in increasing numbers; attacks kill enemies, creating experience pickups.
5. Collect experience; thresholds trigger upgrade choices.
6. Select new weapons or improve existing weapons and passive items. Interlocking powers produce qualitatively different builds.
7. Encounters grow in size, speed and complexity. Larger elite enemies and bosses punctuate the run.
8. End the run based on the level's defined survival goal or player defeat. Show summary and persistent rewards only after active play.

Endless generated terrain is a world-generation property, distinct from the length of a run. Exact duration, victory conditions, wave thresholds, weapon capacity and persistent currencies are balancing decisions, not arbitrary numbers to hard-code in advance of reference research.

## 4. Input, camera and on-screen information

### Touch movement

Input is relative to the touch origin. A touch on an unoccupied gameplay region establishes a new origin; continuous dragging produces a bounded movement vector relative to that origin. Releasing it stops commanded movement. A modest dead zone and adjustable sensitivity may be tested; the intended result is predictable, responsive one-finger control.

An action button must not be necessary to survive. Automatic targeting and cooldowns are properties of a weapon, not player inputs. If touch starts on an actual UI control, route it to that control without initiating movement. Menus and upgrade choices can consume touches without passing them through to the game.

Desktop movement keys or controller stick may map to the same movement intent if those builds are commissioned. The game rules and weapon behavior do not change.

### Camera and art scale

Use a fixed or stable steep top-down camera that follows the player. Begin with a projected view that makes the player, enemy silhouettes, attack regions and pickups discernible even on a phone. Choose distance and tilt by evaluating actual approved characters, swarms and a detailed chunk in action at target screen size, not a close-up model viewer.

The owner specifically wants the camera far enough away that small geometry and texture imperfections are not apparent. Use this to our advantage: simplify geometry that cannot be resolved, bake surface details into textures, prioritize strong silhouettes, and use sprites for small threats. Do not make the camera so distant that threats or the player become indistinguishable.

No necessary control or UI element should obscure the player. If a column, tree, wall, roof or decorative arch blocks the player or nearby combat threats, use an approved occlusion treatment: predesigned cutaway geometry, selective fade or a consistent alternate visibility material. Do not let tall scenery hide active gameplay.

### Layout contract

| Element | Portrait | Landscape |
|---|---|---|
| Game viewport | Fills available play area | Fills available play area |
| Camera | Adapt framing to tall aspect | Adapt framing to wide aspect |
| Touch movement | Drag anywhere in world area | Same |
| Essential HUD | Small perimeter indicators | Same information, reflowed |
| Chat | Closed/collapsed during combat | Closed/collapsed during combat |
| Upgrade selection | Dedicated, legible decision surface | Adapted version of same choice |

Reserve space for compact health, XP, level, elapsed time, kill count and current loadout indicators. Avoid redundant headings and permanently open text panels. Notifications are short-lived and positioned outside the focal play area. The main character and nearby incoming enemies are the most important visual information.

Changing orientation must preserve camera target, survivor, HP, movement state appropriately, XP, weapons, upgrades, enemies, pickups, tarot result, session membership, time and world seed. No reload or new game.

### Upgrade choices

An earned level-up produces a small set of meaningful choices, illustrated with approved icon/card designs, a clear title and concise mechanical effect. In solo play freeze combat while the choice is made, rather than covering live play. Resume immediately after selection.

In online play use an explicitly approved shared selection policy. An initial candidate is a synchronized decision window in which the host freezes the combat clock until required choices resolve; this needs a practical usability test with friends. Do not allow an individual client to pause the networked simulation independently. No arbitrary default choice, timer or forced shared reward without approval.

## 5. World generation: premade chunks, endless exploration

The level design system is a foundational requirement, not a late content feature.

### Author the chunks first

A chunk is a finished reusable Godot 3D scene, designed to look good from the gameplay camera. Like the recurring sections and small nooks in the reference game's library stage, the same elements can appear in different combinations without the world looking like a series of empty procedural squares.

Examples of chunk families to develop from approved art:

- Long library halls with bookshelves, connecting aisles, small alcoves, reading niches, recessed alcoves and intersections.
- Crypt corridors, branching chambers, open burial courts, stair transitions and tomb alcoves.
- Cathedral floor sections, transepts, ruined cloisters, columns, chambers and entrances.
- Graveyard clearings and paths, fence segments, monuments and large open combat spaces.
- Infernal spaces, dark forests and castle interiors assembled from distinct environment kits.

These are illustrative level categories; approved environment concepts determine the final roster.

Each chunk should support:

| Data | Purpose |
|---|---|
| Stable chunk ID and theme | Deterministic selection, content catalog and network synchronization |
| Footprint/grid units | Seamless snapping, consistent collision boundaries |
| Compatible edge sockets | Match open paths, walls, doors, corridor widths, elevations and transitions |
| Valid rotations | Only legal rotations and orientations of authored geometry |
| Connector/navigation data | No accidental blocked seams, unreachable paths or collision gaps |
| Spawn and pickup zones | Keep spawns out of walls, props and inaccessible areas |
| Walkable coverage | Prevent narrow chokepoints from dominating all gameplay |
| Occlusion markers | Fade tall assets when they hide the player |
| Lighting/material theme | Shared palette, ambient light and seam continuity |
| Rarity and restrictions | Tune variation, adjacency, landmark frequency and repetition |
| LOD and bounds | Predictable streaming, culling and mobile performance |

### Generate on demand

Use a deterministic world seed and chunk-coordinate system. A generation module selects a chunk and rotation within a theme based on edge compatibility and predefined layout rules. The seed and layout rules must reproduce the same decisions for a given position, including across clients and on revisit.

Maintain connected navigable routes. For a selected chunk, validate neighbor sockets before placement. Keep a compatible fallback connector section available when a randomly proposed chunk cannot fit; do not insert an unrelated random module or allow disconnected seams. For multi-tile landmarks, reserve the entire footprint atomically before committing it. Design chunk families with diversity and connectivity so repeat patterns do not create jarring transitions.

Load chunks around the player before they enter the visible region. Unload or pool distant regions when safe, avoiding frame spikes and memory growth. Keep persistent modifications and relevant enemy/pickup state separately from scene instances so revisiting terrain does not accidentally duplicate rewards. Use lightweight state records when a zone is streamed out.

For multiplayer, replicate the authoritative seed, generation version/theme and any non-deterministic decisions. Stream the union of active player regions if necessary. Define distance/separation and world-state rules in the co-op prototype; don't silently force friends together or allow a client to generate different terrain.

### Chunk design workflow

1. Approve a hero visual for a level theme.
2. Build a small set of finished modules around standardized footprints and connectors.
3. Set collision, navigation, occlusion markers, enemy spawn and pickup regions in the module.
4. Preview each chunk from the actual game camera and adjoining modules.
5. Build a catalog with ID, sockets, valid rotations and selection weights.
6. Test generation across many seeds and repeat traversal across seams.
7. Expand the kit with new nooks, landmark sections, decorative variation and encounter spaces.

The system must also allow a designer to hand-place chunks for curated levels or special encounters. Procedural generation is composition of authored geometry, not algorithmic replacement of the art direction.

## 6. Characters, enemy families, and animation

Create characters and creatures from approved ChatGPT-assisted reference artwork. Use recognizable silhouettes, consistent proportions and shared skeletons where animation can be reused without compromising a character design.

A playable character definition should reference a model, animation set, portrait, stats, starting weapon, unlock rule and distinct traits. The initial roster size and exact characters are owner decisions. Provide enough eventual variation that players can explore different build strategies.

Enemy families should vary by appearance, movement and attack behavior. Start from small swarms, then develop larger threats, elites and bosses. Their attacks must communicate danger visually without unnecessary text, and they must be readable under the approved camera.

- **Large creatures:** animated 3D models and appropriately simplified collision.
- **Small creatures:** raster sprite sequences drawn/rendered from approved references, synchronized with movement or attack state.
- **All creatures:** movement, hit/damage behavior, spawn cost, XP reward and progression placement are separate from the presentation.

Use pooled simulation and state for high-count monsters. Avoid a heavyweight 3D scene, skeleton, material set and physics body for every insect. For sprites, test a shared texture atlas, directional frames if needed, billboards or batched textured quads, depth-aware rendering, correct ground placement and simplified shadow/contact cues. Choose the most effective approach after profiling.

## 7. Combat, XP and progression data

### Weapon definition

The same automatic combat scheduler drives all weapons. A weapon definition should contain:

- Stable ID, display name, approved icon and description.
- Attack behavior and targeting rule: nearest threat, facing-relative, orbit, area, radial or another approved pattern.
- Interval/cooldown, effective area, damage model, speed, projectile lifetime and other relevant parameters.
- Animation, VFX and audio references.
- Upgrade tier definitions, modifiers and compatibility with possible evolutions.

A player may move toward a useful target or navigate into a favorable position, but should not need to actively aim or trigger a weapon. Effects such as shields, summons and spells follow their own cadence and rules. Do not introduce a manual dodge, strike, ability button or combo system.

### Wave director

The director consumes elapsed run time, level rules and current population. Incoming enemies should be generated at safe visible/off-screen entry positions, never arbitrarily inside walls, voids or the player. Increase pressure through spawn intensity, combinations, more challenging enemy types and well-timed elite encounters. Validate spawn navigation through chunk boundaries.

### XP and progression

Defeated enemies create experience pickups using known rules. Collection feeds the appropriate player progression state. Upgrade choices modify actual combat calculations; display the real effect, not invented percentages. Inspect threshold behavior at high density and prevent duplicate grants. Weapon evolutions should be explicit recipes/data, with owner-approved balancing.

Collecting characters and their distinctive abilities is a central progression reward. Except for starters, discover imprisoned or stranded survivors inside levels, release or pick them up, and bring them to extraction to unlock them permanently. Some characters should be exceptionally difficult to find. Optional direct in-app purchases unlock the same characters and powers without requiring the rescue. See [Character collection, rescue and direct unlocks](docs/CHARACTER_RESCUE_AND_UNLOCKS.md). Design the persistence layer separately from transient run state. Exact pricing, encounter placement, rarity values, rescue tuning, currency and maximum levels remain open for approval.

### Tarot data

Each approved card maps a stable ID to front/back art, a short effect description, effect definitions, compatibility and stacking rules. Grant a bonus once at the opening ritual. Validate both the displayed description and the actual stat/behavior changes. Keep effect logic in common data/modifier systems so tarot does not require custom combat code for every card.

## 8. Multiplayer architecture and social design

Plan multiplayer from the outset, without allowing network implementation to distort the movement-only gameplay.

**Epic Online Services (EOS):** platform- and engine-independent, free services provide lobby, session, peer-to-peer and voice capabilities. See [EOS overview](https://dev.epicgames.com/docs/epic-online-services/eos-overview?lang=en-US), [SDK getting started](https://dev.epicgames.com/docs/epic-online-services/eos-get-started/eos-get-started-reference) and [lobbies and sessions](https://dev.epicgames.com/docs/epic-online-services/multiplayer/lobbies-and-sessions/lobbies-and-sessions-introduction?lang=en-US).

- Build an EOS integration adapter compatible with Godot 4.5 and Android's supported ABI, account flow, libraries and network permissions. Verify real sign-in, lobby and friend invitation rather than assuming an Unreal plugin can be used directly.
- Keep the actual gameplay simulation transport independent. Establish an early two-client gameplay proof using Godot's networking and integrate the appropriate EOS transport/adapter. Free EOS services do not automatically supply our gameplay servers or solve synchronization; hosting architecture, costs and session capacity remain to be validated.
- Prefer an authoritative host/server model. Clients send movement intent; authoritative gameplay handles hits, damage, drops, XP, card effects, waves and completion. Avoid unrestricted client mutation of reward or enemy state.
- Synchronize meaningful events reliably; send high-rate motion updates using an appropriate lightweight mode. For high-count enemies, use batched state, relevance filtering and deterministic data where safe; don't assume randomness remains synchronized merely because a seed matches.
- Keep a shared run clock. On a level-up or tarot choice, apply the approved co-op decision protocol. Test delays, disconnection and re-entry.
- Friends can create/join private lobbies, use invitations and communicate with one another in-game. Use EOS voice where supported. Text chat can be implemented through an appropriate lobby/game messaging channel. Provide mute, volume, microphone permission handling and privacy controls. Do not assume EOS's native social overlay is supported on Android; use an in-game interface when required.
- Dedicated hosting, online player cap, reconnect timeout, progression sharing and PvP (not currently part of the spec) must not be decided unilaterally.

## 9. Art production, assets, and performance

### Visual identity

- Dark, creepy, demonic gothic fantasy across environments, character designs, enemies, spell effects, menus and tarot.
- Exact user-supplied Infernal Gothic metallic logo. Transparent master and dark-red-gradient alternate are included in the package unchanged.
- Messoth font from Wesnoth Mobile. Import the precise approved font file and verify its applicable license rather than substituting another typeface.
- Approved gold-on-black tarot deck and ornate card backs. Keep actual card art unchanged; do not generate substitutes.
- Use the supplied character and creature concept art as the source of silhouettes, face and costume details, color and design. Model from the reference instead of accepting generic procedural placeholders as final art.

### Asset workflow

Maintain an asset manifest with concept reference, corresponding source file, creator, license, approved version, model/texture revisions, and engine import path. Target clean glTF/GLB or compatible Godot assets, standard texture sizes, sensible scale, and animation clips with meaningful names. Use reusable materials and baked detail appropriate to the intended camera distance.

Epic/Fab free assets can accelerate work where their real license permits Godot and the intended distribution. The [Fab license page](https://www.fab.com/eula) describes cross-tool compatibility for Standard License assets; this is not permission to redistribute raw assets or assume every legacy asset is unrestricted. Review individual licenses, engine restrictions and public repo policy.

### Mobile performance gates

Profile on a representative Android phone, including the owner's Galaxy A26. Proposed benchmark targets: stable 30 FPS minimum in representative dense gameplay, 60 FPS where practical. Approve finalized budgets after a measured baseline.

Benchmark rendering methods using the same scene: [Godot 4.5 Mobile/Compatibility](https://docs.godotengine.org/en/4.5/tutorials/rendering/renderers.html). Follow [3D performance guidance](https://docs.godotengine.org/en/4.5/tutorials/performance/optimizing_3d_performance.html) and evaluate instancing with [MultiMesh](https://docs.godotengine.org/en/4.5/classes/class_multimesh.html) and [SpriteBase3D](https://docs.godotengine.org/en/4.5/classes/class_spritebase3d.html).

Profile actual swarms, projectiles, XP drops, player effects, chunk streaming, and online replication together. Measure frame times, memory, draw calls, active enemies, network bandwidth, thermal behavior and time spent updating AI. Keep expensive effects and dynamic shadows controlled. Never claim performance from an empty test arena.

## 10. Implementation order and acceptance criteria

| Stage | Prerequisite | Acceptance |
|---|---|---|
| 0: Reference | Observe actual Vampire Survivors gameplay and document mechanics | Owner accepts reference comparison; no unrelated combat features. |
| 1: Core simulation | Minimal test map, one survivor, one automatic weapon, one basic enemy family | One-finger touch drag moves; releases stop input; weapon automatically attacks; enemy drops XP; choice actually improves weapon; survival timer runs. No manual combat controls. |
| 2: Device interface | Minimal HUD and camera | Rotate mid-run both ways with no loss of HP, XP, timer or world state. Controls and overlays remain visible/usable; character never hidden by UI or scenery. |
| 3: Chunk proof | Small approved library-themed modular kit | Endless progression of generated nooks, repeated sections and connecting spaces; multiple deterministic seeds; no seams, blocked routes, collision gaps or unbounded memory growth. |
| 4: Swarm and performance | Mix of 3D larger enemies and raster smaller creatures | Dense waves and real combat measured on phone; stable under chunk loads; no frame rate claim without recorded measurements. |
| 5: Co-op proof | Separate simulation/network interface already established | Two clients share seed, time, chunk layout, hits, XP and upgrades; friend lobby, invite, voice and text chat validated with real clients; reconnect/leave handled. |
| 6: Tarot and art | Approved assets | Skeletal-hand draw uses actual card art; effect works; player can proceed without permanent dialog overlays. Approved logo, Messoth, concept and production assets integrated. |
| 7: Content | Stable and approved foundation | Add characters, enemy families, weapons, stages, cards and unlocks in small batches, keeping prior behavior. |

### Release and development discipline

- Keep this design document and README in source control, along with the reference research, change log, test evidence and art provenance.
- Do not infer authorization to implement, publish, remove features or alter the game design from a question.
- Work in small reviewable changes. Before adding content, confirm the underlying mechanic works on the target device.
- No user-supplied artwork substitutions, redraws or new production graphics without explicit approval.
- Record what changed, what was verified, and what needs testing. Do not treat a successful compilation as playable quality.

## 11. Decisions still open for review

- Final character/monster roster, level themes and exact weapon list.
- Card selection rules and balance, upgrade limits and progression currency.
- Difficulty curve, wave schedule, run length and victory conditions.
- Exact camera angles, framing and style at real mobile screen sizes.
- Multiplayer party size, hosting model, upgrade pause policy and reconnect rules.
- Final renderer settings and measured device budgets.
- Specific licensed asset packages and exact Messoth font file.

These are explicit open design decisions. The core constraints are settled: one movement control, automatic combat, uncluttered screen, both orientations, a far-enough top-down 3D camera, endless procedural composition from authored chunks, original art, tarot, and cooperative multiplayer.

## 12. References

- [Vampire Survivors — poncle](https://poncle.games/vampire-survivors)
- [Vampire Survivors — official Steam listing](https://store.steampowered.com/app/1794680/Vampire_Survivors/)
- [Godot 4.5 high-level multiplayer](https://docs.godotengine.org/en/4.5/tutorials/networking/high_level_multiplayer.html)
- [Godot 4.5 rendering methods](https://docs.godotengine.org/en/4.5/tutorials/rendering/renderers.html)
- [Epic Online Services](https://onlineservices.epicgames.com/) and [EOS licensing](https://onlineservices.epicgames.com/licensing)
- [EOS voice services](https://dev.epicgames.com/docs/epic-online-services/multiplayer/voice-and-rtc-interface/voice-interface/using-voice?lang=en-US)
- [Fab asset license](https://www.fab.com/eula)

**Infernal Gothic is an original Purdy Design project.**

## Supplemental narrative development

The [character universe bible](docs/CHARACTER_UNIVERSE_BIBLE.md) proposes a shared narrative continuity across the base game and seven expansions, with 450 individual rescue-linked biographies. Existing mechanics and approved art remain unchanged. Use concise optional narration and collection details rather than intrusive combat reports. New lore and cross-media concepts are proposed for owner review; this does not authorize changes to gameplay or implementation milestones.

Character rescue encounters are randomized between eligible runs (Common, Rare, Super Rare, Ultra Rare); players can build very different collections. Follow [random encounter rarity](docs/CHARACTER_RESCUE_AND_UNLOCKS.md#random-encounter-rarity), with no additional continuous gameplay input or paid randomized unlocks.
