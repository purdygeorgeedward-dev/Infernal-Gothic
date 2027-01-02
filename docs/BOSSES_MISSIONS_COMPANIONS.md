# Bosses, special missions and companions

## End-of-level boss standard

Every level culminates in a distinctive substantial encounter with a major monster, named villain, or scripted family champion. The [compact bestiary](MASTER_BESTIARY.md) defines 60 shared asset candidates: 36 regular families, 16 named villains and 8 major monster bosses. The [stage encounter CSV](BESTIARY_STAGE_ENCOUNTERS.csv) defines a separate climax for each of the 80 proposed stages, using shared asset IDs instead of an obligatory bespoke model. A champion changes positioning/formation and attack phases, not merely HP. A dedicated encounter definition references shared presentation asset, phase conditions, automatic attack patterns, movement behavior, spawn condition, transition effects, rewards and victory condition.

- Establish a recognizable silhouette at the pulled-back camera for each distinct shared asset, a distinctive encounter theme, dramatic entrance and original sound cues. A returning villain must have a new encounter design and a clear narrative retreat, projection, or later final defeat. Preserve local victory conditions; no repetitive mandatory dialogue or extra combat controls.
- Use attacks with clear anticipation and readable danger zones. Normal movement is sufficient to avoid them. Automatic weapons target naturally; never require manual aim, strike, dodge or combo input.
- Design encounter phases that change positioning and pressure; match the environment. Maintain nearby threat visibility and camera framing in both orientations.
- Enforce authoritative phase transitions, damage and defeat once. In co-op, every participant sees the same boss state. Balance for chosen party size without making extra input necessary.
- On final defeat, resolve run outcome and earned progression; if a specific mission is a victory requirement, communicate that rule before play and use a compact indicator. No silent quest gating or giant panel.

## Special mission types

Some levels introduce mission goals in addition to survival. Decide whether each is a required victory condition or optional rewarded goal before play. Keep missions brief, thematic and visible; avoid daily chores.

| Mission type | Interaction model | Acceptance |
|---|---|---|
| Find a specific item | Item located in a valid authored chunk or generated landmark. Pickup via movement/proximity; distinctive world indicator when appropriate. | Exactly one claim, valid navigable placement, no duplicate on reload or stream. |
| Release a hostage / unlock a playable survivor | Reach the captive or stranded survivor, open cage or collect by proximity, then escort or carry/drag to a safe extraction point. | Successful extraction awards the correct permanent playable-character unlock once; no new mandatory control. See [character rescue](CHARACTER_RESCUE_AND_UNLOCKS.md). |
| Capture a creature | Mark specific enemy as capture target; proximity or agreed nonlethal capture condition after automatic combat. | No manual capture button, accidental defeat rule explicit; owner chooses outcome. |
| Optional discoveries | Reach specific nooks/altars/rooms, locate a hidden relic or identify a landmark. | Repeatable valid map placement; rewards recorded once. |

Mission state is a typed definition and authoritative run state: ID, type, target ID/location constraints, prerequisite conditions, success/failure hooks, reward ID, objective visibility and required/optional flag. Keep state outside scene nodes so chunk unloading cannot duplicate objectives or free a hostage twice. No extra combat inputs. In multiplayer use shared appropriate objective state with explicit ownership/credit; do not assume a local player's action updates all clients magically. Use per-level catalog proposals in LEVEL_CATALOG.md.

## Pets and familiars as automatic powers

Companions are earned through the character or an item/normal upgrade path. They are real powers and tactical tools. Each has a personality, silhouette, appearance, movement pattern, attack cooldown, range, targeting and upgrade/evolution data. They do not need manual commands.

| Companion family | Candidate behavior and tactical identity |
|---|---|
| Cat | Close agile follower; short pouncing attacks, circles player between strikes. |
| Dog | Pursuing hunter; rushes a distant enemy and returns to player. |
| Wolf | Stronger pursuit and return; controlled range so it remains readable. |
| Snake | Orbiting or following body; automatic bite, poison/status candidate, or coiling perimeter guard. |
| Falcon | Flies ahead to strike a distant target, then circles back on cooldown. |
| Spider | Drops small webs or marks enemies in a proximity zone; brief automatic skitter attacks. |
| Bat | Hovering pursuit/orbit companion; swoops through enemies or protects nearby allies. |
| Raven/crow | Hunt nearby/remote targets with piercing dives or scouting-flavored effects. |
| Spectral hound | Fast ghostlike pursuit, transparent trail, periodic passing attack. |
| Owl | Hover near the survivor, periodically emit a defensive sound/energy pulse. |
| Moth/firefly | Hover close in a small luminous barrier; short-range flashes or projectile support. |
| Clockwork beetle | Seek enemy targets or drop a timed effect, limited range and cap. |
| Sprite/ghost | Orbit and protect; pulsed shield or healing/damage effects as approved. |
| Small dragon familiar | Short periodic flame or breath toward a nearby target; flies beside survivor. |
| Toad or frog familiar | Follow near player, intermittent leaping area attack. |
| Coral/jelly/eldritch familiar | Later DLC styles: drifting shield, slow remote hunter or pulses of translucent energy. |

Behavior strategies: **close follower**, **protective orbit/hover**, **seek-and-return**, **area control**, **support pulse**. A pet may occupy a weapon/passive slot or a dedicated companion slot; this balance decision remains open. Companion attacks and buffs enter the same authoritative damage/modifier pipelines, not independent client-only game systems. Keep pet entity and view separate: animation, transparent spectral effects, sprite/mesh scale, collision and distance behavior. Do not force pets to become large obstruction objects. Performance profile multiple companions and dense swarms; prioritize visual readability. Actual familiar designs, names and art require approval.

## New data definitions and tests

Add BossDef (phase/attack/wave/reward), MissionDef (kind, target, conditions, reward) and CompanionDef (owner, behavior, weapon/power references, travel radius, return conditions, stats, upgrade paths), validated against the catalog. All use stable IDs and authority events.  
- Boss: advance phase and defeat exactly once, even if streamed/changing orientation.
- Mission: generate correct target in reachable chunk, show compact clue, resolve once, preserve state across revisit/reconnect, no mandatory action button.
- Companion: spawn with relevant unlock, orbit or pursue accurately, return, deal real damage/effect on authority, upgrade and reset pool correctly. Use companion icons and readable feedback.
- Device: full end-level sequence in both orientations, no text overlay clutter, actual boss/mission/companion visible and responsive.

