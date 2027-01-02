# Infernal Gothic — Technical Architecture & Implementation Plan

> **Additional owner-approved requirements:** 50 base-game characters, five DLCs of 50 and two DLCs of 75 (see the [450-character roster bible](docs/CHARACTER_ROSTER_BIBLE.md)); dramatic varied [level concepts](docs/LEVEL_CATALOG.md), bosses at every level end, selected missions and automatic [companions](docs/BOSSES_MISSIONS_COMPANIONS.md). Extensive [alpha VFX and original audio](docs/VFX_AND_AUDIO.md). No extra continuous combat input.

> **Owner update (December 29):** [The ten improvement requirements](docs/IMPROVEMENTS.md), [mandatory rules](AGENTS.md), [built-in modular level designer](docs/LEVEL_EDITOR.md), [real Tarot](docs/TAROT.md), and [design decisions](docs/DECISIONS.md) supplement and take precedence over older provisional choices. Android first; Linux second. Keep characters small at gameplay camera distance. Original music and voiceovers are intended.

**Version 1.0 · December 29, 2026**  
**Scope:** A clean-room project foundation in Godot 4.5.  
**Companion documents:** [README.md](README.md) and [GAME_DESIGN.md](GAME_DESIGN.md)

This is the implementation blueprint, not existing game code. The owner has chosen to start from scratch. Do not import the discarded implementation. Do not fork an entire unrelated game, change engine versions, replace approved art, or silently expand the approved gameplay scope.

## 1. Architectural decisions

| Decision | Rationale |
|---|---|
| Godot 4.5 standard build, typed GDScript | Exact owner-specified engine; straightforward Android development and scene authoring. Pin editor/export templates/CI to one 4.5 patch version when the project is created. |
| 3D world, planar gameplay on X/Z | Cinematic top-down view with inexpensive predictable movement, collision and horde queries. Floor elevation can be visual or explicitly sampled. No jumping/climbing mechanics without approval. |
| Scene nodes for presentation; centralized data simulation for hordes | Use Godot scenes for authoring and a small number of complex actors. Avoid hundreds of independent heavy physics/AI/animation nodes for small creatures. |
| Typed Godot Resources for content | Artists/designers can author reusable definitions in the Inspector; immutable definitions, separate mutable run state. |
| One local authority offline, host/server authority online | Keep the same game simulation in both; no duplicate single-player combat implementation. |
| Pre-authored chunks and deterministic composition | Infinite terrain without losing the quality of individually authored details. |
| Camera-aware, hybrid model/sprite presentation | Readable from the chosen distance; excellent art is not dependent on expensive close-range rendering. |
| Separate UI and simulation | Layout changes, chat, menus and rotation cannot accidentally reload or alter the world. |
| Explicit composition root and narrow interfaces | Prevent a giant monolithic game manager and hidden dependencies that make future changes risky. |

### Why not fork a finished game?

Investigated [Survivors Starter Kit](https://store.godotengine.org/asset/rewar/survivors-starter-kit/) (MIT; Godot 4.4.1/.NET; 3D automatic spells and progression; performance caveats in author documentation) and [HordeSurvival 3D](https://github.com/mohsen-niksirat/Horde_Survival_3D_Godot) (MIT code; current [project configuration](https://github.com/mohsen-niksirat/Horde_Survival_3D_Godot/blob/main/project.godot) pins 4.7 and the project includes manual abilities, camera controls and dash). Neither is a verified Godot 4.5 drop-in that meets the core design. Starting clean avoids deleting incompatible gameplay and network architecture. Reuse useful *patterns* and separately audited licensed assets where appropriate.

### Enemy definitions and asset reuse

Use shared enemy asset IDs from the [compact bestiary](docs/MASTER_BESTIARY.md), separate from stage encounter IDs. The 60-design plan has 27 base assets and 33 optional DLC designs. Encounter definitions reference shared models, sprite atlases, materials, animation sets and effect resources; champion phases and villain retreats are authored data, not cloned models. Optional packs may reference base resources and their own resources only. Verify export/import dependency closure, compressed base download size, installed size and dense-wave memory/frame time on Android before expanding the asset set. Production reference sheets and unused variations are not runtime resources.

## 2. Proposed source tree

```text
project.godot
export_presets.cfg                  # Approved Android/desktop presets; no signing secrets
README.md
GAME_DESIGN.md
TECHNICAL_ARCHITECTURE.md
art/                               # Approved reference images, exact logos
assets/
  characters/{id}/                 # GLB, textures, animation, credit
  enemies/{id}/                    # GLB or sprite atlas
  chunks/{theme}/{id}/             # Authored geometry and nav/collision resources
  weapons/{id}/
  effects/
  tarot/                           # Actual approved deck, back and skeletal-hand model
  fonts/                           # Exact Messoth file/license when supplied
  audio/                           # Approved assets and license records
data/
  schema/                          # Typed Resource classes
  characters/
  enemies/
  weapons/
  modifiers/
  upgrades/
  evolutions/
  tarot/
  waves/
  chunk_catalogs/
  levels/
  unlocks/
scenes/
  boot/boot.tscn
  frontend/{title,character_select,level_select,lobby,settings}.tscn
  run/run.tscn
  run/camera_rig.tscn
  run/player_view.tscn
  run/elite_view.tscn
  ui/{hud,upgrade_choice,tarot_draw,pause,chat,run_summary}.tscn
  world/chunks/                    # Scene wrappers around assets
scripts/
  app/                             # Scene routing, settings, lifecycle
  content/                         # Registry and validation
  input/                           # Touch/desktop/controller intent
  run/                             # Run controller, clock, states, authority
  simulation/
    state/                         # EntityStore, PlayerState, RunState
    systems/                       # Ordered simulation systems
    spatial/                       # SpatialGrid, navigation/obstacle queries
    events/                        # Typed domain records
    combat/                        # Attack patterns, hit resolution, modifiers
    progression/                   # XP thresholds, upgrade/evolution resolver
  world/
    layout/                        # Deterministic generator, catalog, chunk records
    streaming/                     # Resource loading and scene lifetime
    navigation/                    # Seam validation, shared navigation/flow field
  presentation/                    # Entity view mapping, batched sprites, VFX, audio
  network/
    transport/                     # Local, ENet test, EOS integration contracts
    protocol/                      # Versioned messages, serialization, replication
    sessions/                      # Lobby, host, reconnect, chat
  persistence/                     # Versioned profile/settings, migrations
  ui/                              # View controllers, responsive layout, accessibility
addons/                            # Pinned and reviewed third-party dependencies
tests/
  unit/
  integration/
  fixtures/                        # Explicit test-only geometry; never final art
  device/                          # Phone acceptance checklist and captures
  performance/
tools/
  validate_catalog.gd
  validate_content.gd
  run_headless_tests.*
docs/
  REFERENCE_ANALYSIS.md
  GAMEPLAY_CONTRACT.md
  ASSET_MANIFEST.md
  CHUNK_AUTHORING.md
  NETWORK_PROTOCOL.md
  TEST_PLAN.md
  DEVELOPER_LOG.md
  releases/
.github/workflows/                 # Build/test only when approved
```

This lists planned files and responsibilities. Do not create empty placeholder directories just to pretend progress. Add systems as their milestone requires.

### Root scene

```text
AppRoot
 ├── SceneRouter
 ├── FrontendRoot                 # Title, selection, settings, lobby, results
 └── RunHost (only present during a run)
      ├── RunController
      ├── Authority              # Owns RunState/Simulation
      ├── WorldRoot (Node3D)
      │    ├── ChunkStreamer
      │    ├── ActiveChunkViews
      │    ├── PlayerViews
      │    ├── EliteViews
      │    ├── SwarmRenderer
      │    ├── PickupRenderer
      │    └── FXRoot
      ├── CameraRig / Camera3D
      └── CanvasLayer
           ├── SafeAreaRoot
           │    ├── HUD
           │    └── ChatToggle
           └── ModalLayer         # Tarot, upgrade, pause; exactly one active
```

Autoload sparingly: AppSettings, ContentRegistry, ProfileStore, and PlatformServices may be process-lifetime. The simulation, RNG streams, world and run clock are *per-run*, destroyed as a unit at the end. Avoid an autoload soup and signals that retain old run references.

## 3. Game lifecycle, scenes and state ownership

The initial front-end flow is title → character selection → level selection → solo start or private friends lobby → tarot intro → live run → run summary. A character/level selection scene can load approved portraits without loading their combat models.

RunController enforces a finite-state machine. Proposed states:

| State | Allowed behavior |
|---|---|
| LOADING | Resolve content versions, construct world seed/catalog, prewarm nearby chunks and chosen player views. No combat clock. |
| TAROT | Present ritual and receive valid card decision. Only authority grants effects once. |
| ACTIVE | Advance fixed-step simulation, wave clock, movement, attacks and XP. |
| CHOICE | Present a validated upgrade offer; solo authority stops advancing combat. In multiplayer, authority applies the approved shared decision protocol. |
| PAUSED | Solo pause stops gameplay; multiplayer local menu does not silently stop shared simulation. |
| ENDING | Authority closes wave/damage/choice inputs, calculates outcome and reward transaction. |
| RESULTS | Save/acknowledge unique run ID once; display stats. |
| DISPOSED | Unsubscribe, disconnect session, release scene resources, cancel streaming and stale callbacks. |

Input/UI events ask the controller to perform transitions, rather than changing state from arbitrary control scripts. A mobile rotation is a layout event, **not a run state transition**. App backgrounding zeroes movement; local pause and multiplayer reconnect handling differ explicitly.

## 4. Content model and authoring contract

Use typed Resource subclasses, exported fields, stable IDs and data-only references. Keep gameplay mechanics in shared systems and design values in data. Runtime instances contain their own values; a weapon upgrade must never mutate the original Resource shared by other players.

| Definition | Minimum fields |
|---|---|
| CharacterDef | id, display_name, portrait, presentation_scene, animation_map, base_stats, starting_weapon_ids, trait_ids, unlock_id |
| EnemyDef | id, presentation_mode (3D/sprite), scene_or_atlas, radius, base HP/speed/contact damage, movement/attack behavior IDs, XP reward, threat cost, tags |
| WeaponDef | id, icon, attack_pattern_id, target_rule, cooldown, damage, area/range, projectile_speed/lifetime if relevant, tier_modifiers, visual/audio reference |
| ModifierDef | id, stat, additive/multiplier operation, magnitude, constraints, duration/stacking policy |
| UpgradeDef | id, type (weapon/passive/tier), prerequisites, incompatibilities, maximum rank, weight, applied modifiers |
| EvolutionDef | id, required items/ranks, result_weapon_id, replacement rule |
| TarotDef | id, card_face, card_back, display_name, short description, modifier/effect IDs, eligibility and weight |
| WaveDef | time window, threat budget and accumulation, weighted enemy types, elite/boss schedule, population constraints |
| ChunkDef | id, theme, scene, tile footprint, sockets, valid rotations, spawn sockets, navigation/collision/occlusion resources, weight |
| LevelDef | id, theme/catalog, wave schedule, default camera framing, initial spawn rules, duration/end condition, unlock rule |
| UnlockDef | id, condition ID, threshold, reward references |

Validate missing IDs, duplicate IDs, unsupported attack patterns, invalid values, impossible evolution prerequisites, absent art references, scene/resource paths, invalid chunk sockets and unreachable layouts. Content manifests are sorted and versioned; a network peer must match simulation protocol and content manifest versions before starting a run.

**Initial data set:** one approved survivor, one basic automatic attack, one enemy family, one pickup and a small handful of real upgrade test definitions. Names, values and art remain provisional until owner review. No invented roster or balance advertised as final.

## 5. The authoritative simulation

### Fixed tick and ordering

The authoritative side owns a RunState and a Simulation instance. Use an initial 60 Hz fixed simulation tick as a measured starting point, not a permanent performance promise. Keep all gameplay timers in ticks or explicit simulation seconds; never use UI animation time for cooldowns. Render at device frame rate with interpolation.

Each tick has a single ordered mutation boundary:

1. Apply validated queued movement commands and lifecycle decisions.
2. Advance run time if active.
3. Resolve player movement against ready world collision/navigation.
4. Update wave budget and reserve valid spawn positions.
5. Update enemy steering and attacks at appropriate scheduled intervals.
6. Refresh spatial indexes for live entities.
7. Advance automatic weapon cooldowns and emit attacks.
8. Advance projectiles, area effects and contact hit detection.
9. Resolve queued damage, deaths, status effects, drops and pickup collection.
10. Apply XP and queue level-up choices; evaluate end-of-run conditions.
11. Commit spawns/despawns, publish simulation events, update replication snapshot and presentation.

Explicitly define the order for simultaneous kill/death/level-up, and verify it with tests. Begin with a conservative rule: if a run-ending outcome is reached, do not apply newly requested upgrades to the completed run. Pending rewards and choices must be handled once according to approved balancing.

Use separate seeded random streams for layout, wave director, loot/choices and cosmetic variation. Don't let an extra particle change the next weapon choice. Use stable entity IDs independent of pool slots. Random draws are made by authority for combat-affecting results.

### EntityStore and simulation systems

Store common enemy/projectile/pickup state in typed or packed arrays with sparse stable-ID mapping and generation counters. Keep active IDs and positions dense for iteration. Pooling an entity must reset HP, statuses, cooldowns, target, presentation flags and IDs. Never reuse a network identity just because a storage slot is reused.

Use Godot nodes for players and complex bosses where appropriate. A player movement adapter may initially use CharacterBody3D movement on X/Z; keep collision results and authority in the simulation boundary so clients do not independently award hits. Keep small swarm collision cheap and separate from mesh/sprite presentation. Don't implement a custom full ECS framework before profiling demonstrates a need.

| Module | Public contract (pseudocode, not executable code) |
|---|---|
| RunController | start(run_config), request_transition, submit_input, submit_choice, dispose |
| Simulation | step(tick, command_batch) -> events + snapshot |
| EntityStore | allocate(definition_id), query(stable_id), mark_dead, release_after_tick |
| SpatialGrid | rebuild/update positions; query_radius, nearest, swept_segment |
| MovementSystem | apply intent on X/Z; validate walkable space |
| WaveDirector | advance(time, roster, active_budget) -> spawn requests |
| WeaponScheduler | update cooldowns; resolve target; generate attack requests |
| DamageResolver | apply event once; update HP; emit entity_died once |
| LootSystem | spawn XP on death; claim pickup once by stable ID |
| ProgressionSystem | award_xp; calculate thresholds; generate/validate offers |
| ModifierEngine | apply/recompute derived stats from base + active modifiers |
| EvolutionResolver | validate recipe and replace/add according to approved rule |
| OutcomeResolver | determine end condition; emit one terminal outcome |

### Combat patterns

Initial attack is automatically scheduled, selecting a valid nearby enemy with stable tie-breaks. Add new patterns through a registry: nearest-target projectile, facing-relative slash, area pulse, orbital effect, repeated cone, chain, and other approved designs. Each produces attack/hit requests for the same damage resolver. No weapon script changes global game state or asks for a manual attack input.

Use spatial radius or swept movement queries for projectiles so fast attacks cannot tunnel through enemies. Build contact damage cooldowns and status expiry into data and tests. Projectile and effect visuals consume resolved events; particles are never the authority for damage.

### Swarms

Use a world-aligned spatial hash/grid for nearby enemies, targeting, local separation, pickup queries and collisions. Select steering goals with shared path/flow information for mobs moving toward the same player. Avoid issuing a full NavigationAgent3D path query for each creature on each tick. For complex terrain start with precomputed chunk walkability and connector graph; use navigation paths for elites or limited shared path requests.

Small creatures share raster atlas material and cheap animation state. Render using a tested batched quad/Sprite3D approach, and use MultiMesh batches when supported by the shader and depth behavior; divide large batches spatially so culling is meaningful. Only larger enemies/player/bosses need fully animated rigs. Maintain distinct simulation and visual quality budgets: reducing visual detail must not invisibly change the gameplay rules, spawn counts or damage without approval.

## 6. The most important system: authored-chunk procedural generation

### Chunk authoring and coordinate conventions

Use one fixed grid cell size per theme/module standard, chosen by evaluating the approved art and camera. Store logical chunk coordinates as Vector2i (cell X/Z) and local transforms relative to a known origin and floor level. Agree seam width, collision margins and connector placement in CHUNK_AUTHORING.md. For the first kit, keep required connectors at canonical midpoints with a common opening size and elevation.

Every assembled module is a PackedScene containing:

```text
ChunkRoot (Node3D; origin fixed)
 ├── Geometry                     # Authored floor, décor, walls, alcoves
 ├── StaticCollision
 ├── NavigationRegion3D           # Prebaked when applicable
 ├── ConnectorMarkers             # N/E/S/W, type/width/level
 ├── SpawnMarkers / WalkMask
 ├── OccluderGroups               # Pillars, trees, roofs etc.
 └── Lighting/FX                  # Baked where possible
```

Nook sections and decorative chambers should be authored as complete chunks or attached decorative sub-scenes, not randomly scattered barrels pretending to be architecture. A library kit might contain row segments, mirrored book alcoves, corner reading niches, long halls, T-junctions and larger open book halls. Use rotation variants and interior ornamentation, plus rarity rules. A finished chunk looks coherent even if reused.

### Deterministic generator with guaranteed connectivity

Do NOT generate chunks by drawing random numbers in the order a player visits them. That changes the layout on revisits and in co-op. Use a coordinate-addressable algorithm with stable, versioned rules.

A proposed first generator supports single-cell pieces and uses an undirected four-neighbor grid:

1. Give every cell a deterministic parent toward the origin. For cell (x,z), choose either an X step or a Z step reducing the absolute Manhattan distance, using a stable hash(seed, coordinates, generation version) if both are possible. Origin has no parent.
2. Open the edge if either neighboring cell names the other as parent. This is a guaranteed connected backbone; following parents always reaches the origin.
3. Use a stable hash of the *sorted pair* of neighboring cell coordinates to optionally open additional loop edges. Both cells independently compute the same result.
4. Convert required openings into a four-bit N/E/S/W mask. Look up the complete catalog of compatible pieces and legally rotated authored variants. Use stable weighted selection keyed to cell coordinates, not generation order.
5. Require every selected piece's internal walkable region to connect all required sockets. Design one compatible fallback for each possible nonempty mask, plus origin/start as necessary. Reject a catalog missing required combinations.
6. Keep wall edges closed if the complementary opening is closed. Validate actual collision/nav data across every accepted pair, not just the marker labels.
7. Cache immutable descriptors if needed, but do not change a previously chosen cell because a new neighbor arrived. The same seed, generation version and catalog must yield the same descriptor in any order.

This yields unlimited connected terrain with loop options, recurring nooks and authored variation. It does not establish final level shape or pacing; tune corridor/open area distribution, combat width and decoration after playing.

**Large multi-cell landmarks** can be added after the single-cell system works. Reserve deterministic macro-cells with non-overlapping footprints, precompute required boundary sockets, validate internal connectivity and make placement independent of player order. Avoid adding stateful arbitrary backtracking that can change terrain already visited. For the first 3D library kit, create large-looking scenes within standardized cells and adjacent-compatible decorations; the multi-cell extension is separate.

### Streaming state machine

For each active cell:

```text
UNREQUESTED -> DESCRIPTOR_READY -> LOAD_REQUESTED
    -> RESOURCE_READY -> INSTANTIATING -> NAV_READY -> ACTIVE
    -> RETIRING -> CACHED/UNLOADED
```

Compute desired active cells from each player's position, camera frustum and maximum movement speed. Maintain a prefetch ring and a larger unload ring to prevent thrashing at boundaries. Prioritize ready collision and navigation for player movement before decorative elements.

Use ResourceLoader.load_threaded_request, status and get; never block an active frame by fetching an incomplete load. Instantiate/add scene nodes on the main thread in bounded batches. Register navigation regions and wait for synchronization before accepting spawn requests or path queries. Preload common kit materials and meshes. If a requested collision-critical neighbor is not ready, retain safe movement bounds until loaded; tune prefetch to avoid noticeable stalls.

### World state

Chunk descriptors are pure data. Chunk scene nodes are disposable views. Dynamic state (destroyed prop IDs, collectible IDs/claims, special events) is stored by stable chunk and object ID, not by node references. Do not infinitely retain all scene nodes or loot for all explored terrain. Keep bounded active entities; persistent world modifications have a compact sparse record. Any lifetime/despawn/merge rule for distant ordinary loot or enemies requires gameplay approval and must be deterministic/authoritative.

Use cell + local position in authoritative messages. Initial world coordinates can map directly to nearby floating-point transforms; plan origin rebasing when travel reaches a precision threshold, subtracting common local offsets from all active geometry/views without changing logical coordinates or network IDs. No fake infinite world that becomes unplayable through float jitter.

### World validators

Run a headless generator sweep over multiple seeds and thousands of cell coordinates. Compare ascending, descending and randomized generation orders. Assert same descriptors/hashes, complementary sockets, all required connections, no unsupported masks, no overlaps, reachable routes and valid spawn regions. Then test actual instanced Godot scenes: walk/AI traverse all seam types, rotate at seams, stream away/revisit, and benchmark prolonged exploration. Multiplayer clients compare seed and chunk descriptor hashes; authoritative descriptors resolve any incompatibility.

## 7. Touch, camera, HUD and accessibility

InputRouter handles touch DOWN/DRAG/UP/CANCEL by finger index. Capture only a touch originating in the unconsumed play area. Relative displacement from the touch's initial position is converted to a normalized bounded movement intent. Normalize by logical viewport scale and a chosen dead zone; verify comparable feel at different resolutions. Use camera basis projected onto X/Z to make on-screen upward movement go upward from the player's perspective. Do not drag the camera or aim with the same gesture.

When touch ends, orientation changes, a modal opens, app loses focus or pointer cancellation occurs, reset captured finger and send zero intent immediately. Second touches cannot steal movement. Do not bind attack, dash, dodge or aim actions: the player presses none during combat.

CameraRig follows the player in a stable steep top-down projection. Start with orthographic as a candidate for even object scale and consistent sprite size; benchmark against a steep perspective camera using approved art. Decide by screenshot and play comparison, not preference alone. Preserve readable combat radius in both aspects; expand the longer visible dimension when appropriate rather than stretching the world. A portrait crop must not hide hazards too close to the player. No HUD camera zoom buttons.

Use Godot's sensor orientation and flexible viewport stretch/anchors, safe-area layout and UI scale. CanvasLayer responds to orientation/size changes while RunHost remains alive. HUD is view-only, reading immutable summaries/events. Show health, XP, time, level, kill count and compact loadout indicators, not persistent reports. Use Messoth with tested readable sizes; iconography only from supplied/approved assets. Pause and text chat are separate, compact UI surfaces. ModalLayer enforces one full decision view at a time.

Visibility system tracks camera-to-player occluder groups and selectively fades pre-authored geometry or switches approved cutaway meshes; **do not remove collision when a mesh fades**. Test similar treatment for important threats and nearby pickups. Camera distance should make simplified model details blend naturally while maintaining distinct silhouettes.

## 8. Networking, EOS and friends

### Build the boundary early

Implement one ITransport contract conceptually:
connect/session status, send reliable, send sequenced/unreliable, receive, close, peer identity. LocalTransport can deliver events in-process in a solo run. ENet test adapter provides real two-client verification before adding platform SDK complexity. EOS integration is another transport or connectivity/session adapter after a feasibility spike; do not claim that Godot RPC or an Unreal plugin automatically speaks EOS P2P.

Godot 4.5 supports MultiplayerPeer/RPC or low-level packet-based transport. Choose one after an actual EOS interoperability test; a custom MultiplayerPeer/GDExtension is possible, but adding a native dependency means verify ARM64 build, ABI, Android lifecycle, SDK initialization/tick, packaging, callbacks and authentication. Keep the protocol independent of the binding. Do not publish credentials, signing keys or server secrets.

### Authority and messages

| Message | Channel | Contents and behavior |
|---|---|---|
| Hello / join | Reliable | protocol/version, content/catalog hash, identity; reject mismatched peers before play |
| RunStart | Reliable | run ID, level ID, seed, generation version, roster, agreed settings |
| MoveIntent | sequenced/unreliable | player ID, sequence/tick, normalized X/Z intent; validate ownership and bounded vector; never trust client HP or damage |
| MotionSnapshot | sequenced/unreliable | authoritative tick, positions/velocities in logical coords; interpolate remote visuals, reconcile local movement |
| SpawnBatch/DeathBatch | Reliable | stable entity IDs, types, coords and explicit lifetime; handle reordered motion or duplicate events safely |
| Damage/XP/Progression | Reliable | authoritative outcomes or consolidated state; don't duplicate rewards on retries |
| TarotOffer/Selection/Resolved | Reliable | unique offer IDs, allowed card IDs, authoritative validated selection/effect |
| UpgradeOffer/Selection/Resolved | Reliable | unique offer ID, eligible choices, valid user choice; reject duplicates/stale or forged IDs |
| RunPhase/Outcome | Reliable | phase, active clock, terminal outcome and run summary |
| ChunkDescriptor/Override | Reliable when needed | generation hash or authoritative descriptor; compare with local deterministic world; validate content IDs |
| StateBaseline | Reliable | complete relevant state for join/reconnect or snapshot repair |
| ChatMessage | Reliable, rate-limited | sender identity, bounded text; chat service/voice separate from simulation |

Choose real send rates/bandwidth budgets by profiling; do not replicate every tiny projectile frame with reliable messages. Batch swarm data, prioritize nearby state, and let cosmetic effects interpolate or replay from authoritative events. Never assume deterministic physics across phones or engines; authority resolves actual game results.

Two-client tests must include different aspect ratios, differing frame rates, network lag, packet loss, duplicate offers, reconnect, and disconnect during level-up or tarot. Handle join time policy explicitly; late-join and host migration need owner approval and a tested design, not a pretend feature.

### EOS services

Use [EOS SDK](https://dev.epicgames.com/docs/epic-online-services/eos-get-started/eos-get-started-reference) with appropriate login/product identity, lobby, friends/invites and supported P2P functions; ECS/physics not supplied by EOS. For voice, use lobby-backed RTC when supported and verify Android mic permission, mute, selection, channel membership and voice lifecycle. Text chat uses a small bounded in-game implementation backed by the chosen session transport/lobby service. Don't assume EOS overlay works on mobile. Verify EOS platform support, applicable terms, and real cost implications of any external dedicated servers separately.

## 9. Persistence, audio and art production

ProfileStore uses versioned schema: unlocked characters/levels/items, approved progression totals and run history summary; settings kept separately from progression. Write one atomic transaction per finalized run ID; duplicate network events or retrying a save must not award progress twice. Store local files in Godot user:// and retain a backup/migration path. Do not expose auth credentials in saves. Online shared progression and anti-cheat/trusted hosting policies remain decisions before public matchmaking.

AudioManager handles independent music, SFX, voice and interface channels. Trigger sounds from presentation events; cap simultaneous repeated impacts to prevent clipping or noise. Assets must be original or properly licensed. No fetching protected music or art. Design visual/sound effects as isolated modules so changing effects does not change damage.

Artist import pipeline:
1. Match an approved concept to a real model/sprite atlas.
2. Optimize at game camera, with UVs/materials/baked detail, named animations and shared textures.
3. Import to Godot as GLB/compatible resources; separate model source and scene wrapper.
4. Verify scale, facing, collision proxy, root motion policy, pose, clip loops, sprite alpha and visible detail under in-game lighting.
5. Record asset provenance and license, approved revision, checksum, path and any restrictions. Unapproved art remains missing, not substituted.
6. Keep reference art and runtime assets organized; only use actual owner-approved graphic assets in production.

## 10. Implementation sequence — build small, verify, then expand

Each gate is a separate work package and commit group. No big-bang content production before gameplay is right.

| Gate | Files/systems to implement | Required verification |
|---|---|---|
| 0. Reference & project baseline | README/design/architecture; observed reference controls/waves; Godot 4.5 editor/export pin; clean blank project, repository and asset license rules | Owner approval of reference analysis; exact engine and Android export toolchain established. |
| 1. Movement/camera | Boot + RunHost scene, input router, one player, floor collision, camera rig, sensor orientation | Drag anywhere, release/cancel/focus loss, no manual controls, both orientations. Real Android smoke build only when authorized. |
| 2. Playable loop | RunState, clock, EntityStore, spatial grid, wave director, simple automatic attack, HP/damage/death, XP pickups, one upgrade choice, end summary | Real movement-only gameplay; wave, automatic attack, damage, drops, XP and leveling verified. No dead controls or distracting UI. |
| 3. Art/camera prototype | One approved character, enemy/pickup presentation, first beautifully authored library chunks and allowed logo/font | Camera distance and art likeness approved. No artifacts/occlusion; HUD works both orientations. |
| 4. Endless chunks | Catalog/schema, pure seeded generator, validators, streamer, seam/nav tests, chunk lifecycle | Repeatable descriptors independent of order, endless movement, connected nooks and hallways, no seam clipping or memory leak. |
| 5. Dense simulation | Batched sprite horde, pooled projectiles/XP, AI throttling, profile markers | Benchmark actual combat and streaming on target phone; tune budgets based on measurements. |
| 6. Network foundation | Local/ENet adapters, message schema, authority/replication, real two-client tests; EOS Android feasibility branch | Friends session sees same world and combat state. Validate latency/drops/orientation/choices. |
| 7. Online services | EOS account/lobby/friends/transport integration and verified Android voice/text UI | Invite, join, play, mute, leave and reconnect; no simulation divergence or unsolicited overlay. |
| 8. Tarot + data expansion | Actual approved deck/back, skeletal hand animation, card grant and modifier pipeline; weapon/passive/evolution resources | Draw grants exact described bonus once, synchronized across peers; other combat unchanged. |
| 9. Full content production | Approved rosters, unique weapon patterns, creatures, themes, modular variations, bosses and unlock progression | Each content batch passes earlier regression gates and visual approval. |
| 10. Packaging/release | Permanent signing, versioning, changelog, device tests, store/asset/license checks and explicit release approval | APK/device validation; AAB and distribution only as authorized. |

### Exact scope for the first authorized coding milestone

Create an empty Godot 4.5 project with app boot, RunHost, touch movement, camera, basic unobtrusive HUD and orientation support. Build and test one minimal movement loop before adding combat. Use the owner's approved art if present; otherwise developer-only primitive fixtures can validate coordinates/collision without masquerading as production artwork. Ask for approval of production assets before introducing them. No hand-drawn or generated substitute art, no boss fights, tarot, networking, full content or release attached to this first milestone.

The next milestone adds a single automatic attack and wave/XP loop. Only once it actually *plays correctly* should the project grow.

## 11. Test and performance plan

Run deterministic logic tests headlessly (Godot 4.5 command-line), with real integration scenes and manual phone validation. Record exact version, commit, seed, device, renderer and outcome. CI should not silently publish or start unrelated builds.

| Test | Expected result |
|---|---|
| Touch from each quadrant, diagonal, dead zone, release/cancel | Movement follows relative gesture anywhere, zero input after release. |
| Touch menu while holding another touch | No stuck/duplicate movement or accidental weapon activation. |
| Rotate repeatedly in solo run | Preserve run ID, phase, time, HP, XP, active world, choices and inventory. |
| Rotate in co-op session | Remote simulation unchanged, local HUD/camera only transforms. |
| Unequal viewport or cutout | Critical UI visible and touch cells reachable; no character obscured. |
| Weapon cooldown over tick counts | Expected attack count; no manual trigger required. |
| Fast attack crossing target | Swept hit resolved once; death/drop handled once. |
| XP threshold, multi-level award, duplicate packet | Correct ordered offers and no repeated grants. |
| Valid and invalid upgrade/evolution/card choices | Only allowed IDs and once per valid offer; actual stats match explanation. |
| Seed, chunk order, every connector mask | Identical descriptors across orders; all sockets valid and connected. |
| Stream 100+ chunks, reverse direction | Safe seams/revisit, no duplicate loot, bounded resident scene count. |
| Path query around library alcoves | Enemy movement respects walls and navigable openings. |
| Occlusion fade | Player stays visible while collision remains intact. |
| 2+ actual peers; lag/loss/disconnect | Shared authoritative state and reliable terminal outcomes. |
| Mixed 3D/raster stress test | Real movement and battle on phone; track actual FPS, frame times, memory, active entities, temperature and transport rates. |
| Save migration / repeated result event | Preserve progression, atomic updates, no duplicate grants. |

Suggested initial stress points are 100, 300 and 600 small creatures and increasingly dense projectiles/pickups, then scale up based on observed gameplay. These are test scenarios, not claimed supported limits. Use the owner's Galaxy A26 and at least one other representative device where available. Capture frame-time percentiles (not just averages), worst spikes during chunk instantiation, memory after repeated runs and sustained play, CPU/GPU bottlenecks and online bandwidth. Proposed minimum is 30 FPS in representative dense play, desirable 60 FPS where feasible; exact performance thresholds and enemy targets require owner acceptance after experimental results.

## 12. Change and approval policy

- No source code from the deleted build and no wholesale unrelated game fork.
- No invented gameplay controls. Questions do not constitute authorization to change behavior.
- Keep documentation and exact design decisions aligned with code. For every implementation batch record source files, rationale, regression results and remaining manual tests.
- Use only supplied or expressly approved graphics. Do not silently replace missing art.
- Before switching engine, dependencies, renderer policy, platform targets, multiplayer scope, save format or distribution strategy, document the consequences and obtain owner approval.
- Keep game builds cumulative; do not drop earlier accepted features. Compile success is insufficient. Test gameplay on the actual phone.
- No publication, release tag, store submission or unsolicited external communication without the appropriate authorization.

## 13. Primary technical references

Read the matching Godot 4.5 API pages before implementing each module:

- [Input examples](https://docs.godotengine.org/en/4.5/tutorials/inputs/input_examples.html), [multiple resolutions and screen orientation](https://docs.godotengine.org/en/4.5/tutorials/rendering/multiple_resolutions.html).
- [RandomNumberGenerator](https://docs.godotengine.org/en/4.5/classes/class_randomnumbergenerator.html), [ResourceLoader](https://docs.godotengine.org/en/4.5/classes/class_resourceloader.html), [navigation server synchronization](https://docs.godotengine.org/en/4.5/tutorials/navigation/navigation_using_navigationservers.html) and [region links](https://docs.godotengine.org/en/4.5/tutorials/navigation/navigation_using_navigationlinks.html).
- [3D optimization](https://docs.godotengine.org/en/4.5/tutorials/performance/optimizing_3d_performance.html), [MultiMesh](https://docs.godotengine.org/en/4.5/classes/class_multimesh.html), [SpriteBase3D](https://docs.godotengine.org/en/4.5/classes/class_spritebase3d.html).
- [High-level multiplayer](https://docs.godotengine.org/en/4.5/tutorials/networking/high_level_multiplayer.html), [MultiplayerPeer](https://docs.godotengine.org/en/4.5/classes/class_multiplayerpeer.html).
- [EOS getting started](https://dev.epicgames.com/docs/epic-online-services/eos-get-started/eos-get-started-reference), [EOS lobby guide](https://dev.epicgames.com/docs/epic-online-services/multiplayer/lobbies-and-sessions/lobby-interface/lobbies-guide/lobbies-guide-intro) and [voice interface](https://dev.epicgames.com/docs/epic-online-services/multiplayer/voice-and-rtc-interface/voice-interface/using-voice?lang=en-US).
- [Fab license](https://www.fab.com/eula).
- [Vampire Survivors — original gameplay reference](https://poncle.games/vampire-survivors).

**Foundation first. Gameplay proven before content expansion.**

## Later owner direction: character rescue and direct unlocks

[D30–D32](docs/DECISIONS.md) require permanent playable-character progression through rescue/extraction, with optional equivalent direct purchases and varied discovery difficulty. Implement the data/state, streamed encounter markers, authority, persistence and entitlement boundaries in [CHARACTER_RESCUE_AND_UNLOCKS.md](docs/CHARACTER_RESCUE_AND_UNLOCKS.md). Preserve the existing milestone sequence; this does not authorize commerce integration or release work ahead of the movement/combat foundation.

RescueDef supports four encounter rarities and stage-eligible weighted seeded selection. Persist selected rescue and valid extraction across rotations, streaming, reload and reconnect, with host authority. See [random encounter rarity](docs/CHARACTER_RESCUE_AND_UNLOCKS.md#random-encounter-rarity). Numerical weights, encounter caps and multiplayer award eligibility require tuning and owner review.
