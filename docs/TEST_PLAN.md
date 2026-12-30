# Requirements-to-tests verification matrix

These are planned acceptance tests. Mark each actual run PASS/FAIL/BLOCKED/NOT RUN, never imply a test ran merely because it is written here. Record version, exact commit, device, renderer, seed, test evidence and date.

| ID | Check | Required evidence |
|---|---|---|
| REF-01 | Play/observe VS early, mid, late loop, touch controls and library nooks | Dated observations, reference links, actual hands-on/video source identified; owner agreement |
| IN-01 | Touch drag begins at any unobstructed screen position | Phone screen recording, all quadrants and both orientations |
| IN-02 | Release, cancel, modal, focus loss and rotation stop input safely | Phone test, no stuck movement |
| IN-03 | Weapons attack without pressing buttons | Playtest, no strike/dodge/manual aim buttons |
| UI-01 | Player visible; health/XP/time and essential loadout compact | Full portrait/landscape screenshots in active combat |
| UI-02 | Single modal for level-up or tarot; no reports obscuring action | Live choice and return to play |
| UI-03 | Rotate mid-run with same HP/XP/timer/world/inventory | State before/after; no restart |
| ART-01 | Approved original character/creature designs at small camera scale | Compare actual screenshots with approved reference; no unapproved art |
| ART-02 | Detailed original gothic library kit and nooks | In-game screenshots; visual approval |
| COM-01 | Automatic attack schedule, target rules, hit resolution and XP | Simulation fixture assertions plus actual game test |
| COM-02 | Upgrades and evolutions actually alter effect | Before/after tick and gameplay evidence |
| COM-03 | Escalating enemy pressure and clear progression | Real full-run pace observation; measure, tune |
| WRL-01 | Same chunk for coordinate across traversal order and peers | Multi-seed descriptor hashes, connector checks |
| WRL-02 | Traversable sockets, nooks, no collision seams or occlusion | Actual player/AI passage through modules |
| WRL-03 | Long exploration and revisit, bounded loaded scene count | Performance trace; no duplicated unique objects |
| EDT-01 | Editor place, rotate, delete, undo/redo, save/reload | Real built-in editor test using chunk catalog |
| EDT-02 | Invalid seams/blocked routes detected; curated and generated playtests | Validator result and actual play |
| TAR-01 | Traditional card names/art, skeletal hand reveal pre-run | Compare to approved deck; correct card/bonus once |
| TAR-02 | Card bonus actual stat state and co-op consistency | Authority simulation assert, second client |
| NET-01 | Clean Android 4.5 EOS feasibility, sign-in, private invite/join | Two real clients, plugin and SDK version |
| NET-02 | Same world, wave clock, hit/XP/choices across clients | State comparison and protocol logs |
| NET-03 | Lag/loss/reconnect or leave; no duplicate rewards | Test cases including orientation and decision modal |
| NET-04 | Text and voice chat and mute; compact UI | Two clients, permission handling, no unwanted overlays |
| AUD-01 | Original approved music/voice/sound, balanced in-game mix | Audio review, license/provenance audit |
| PERF-01 | Representative 3D environment + dense sprite swarms + XP and effects | Real Android frame time, counts, memory, thermal measurements |
| PERF-02 | Extended procedural travel and repeated runs without leaks/stalls | Real phone profile, bounded caches |
| SAVE-01 | Versioned profile round trip and duplicate result rejection | Test fixture plus real save/reopen |
| LNX-01 | Linux port after Android acceptance, same simulation/content, movement input | Linux build/device smoke and crossplatform regression, when approved |

Use existing platform access honestly. Emulator rendering or headless logic cannot substitute for phone feel or voice/network testing. No automatic publishing. 


## Added owner requirements

| ID | Check | Required evidence |
|---|---|---|
| ROSTER-01 | 450 concepts: 50 base, 50 each for DLC 1–5, 75 each for DLC 6–7 | Unique ID/name validation, per-character appearance, personality, signature, unlock; name-screening report |
| LVL-01 | Dramatic distinct levels in both orientations | Approved art palette per environment, full stage device observations |
| BOSS-01 | Major final boss every level | End condition/phase/defeat tests; visible readable boss in portrait and landscape |
| MIS-01 | Selected item/hostage/capture objectives | Proximity-state validation; no mandatory active combat input; shared award once |
| PET-01 | Defensive hover vs distant pursuit | Actual distinct companion targeting, orbit/pursuit/return behavior and authoritative damage |
| VFX-01 | Alpha-channel effects with dense combat | Compare approved references; no alpha rectangles, clipping or severe overdraw; Android performance |

## Character rescue and collection acceptance

| ID | Check | Required evidence |
|---|---|---|
| RES-01 | Cage release/stranded pickup and movement-only extraction | Correct survivor unlocked after extraction; incomplete/failed rescue does not unlock. |
| RES-02 | Hidden/rare encounters in procedural and authored levels | Valid seeded placement, reachable route and marker validation; no duplicate/reset on streaming or rotation. |
| RES-03 | Persistent collection and distinctive ability | Save/reopen retains character; selecting them activates their actual signature power; duplicate award ignored. |
| RES-04 | Co-op rescue | Authoritative world, escort handoff/reconnect and agreed participant credit; no duplicate grants. |
| RES-05 | Optional direct unlock | Verified entitlement, cancellation/restore and duplicate-ownership handling; offline rescue remains available. Platform testing only after commerce implementation authorization. |

See [character rescue and direct unlocks](CHARACTER_RESCUE_AND_UNLOCKS.md).

- **RESCUE-RARITY:** validate Common > Rare > Super Rare > Ultra Rare weighted ordering over enough eligible seeds; reveal different captives on different runs, accessible extraction, stable encounter across rotation/reload/streaming/reconnect, and idempotent ownership. Keep numeric rates provisional.
