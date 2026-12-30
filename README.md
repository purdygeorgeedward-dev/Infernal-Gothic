<img src="art/infernal-gothic-logo.png" width="540" alt="Infernal Gothic" />

# Infernal Gothic

**One control. A thousand horrors.**

Infernal Gothic is an original top-down 3D survival roguelite inspired by [Vampire Survivors](https://poncle.games/vampire-survivors), built in **Godot 4.5**, targeting Android first and Linux second.

Fight ever-growing hordes of the damned in beautiful, detailed gothic environments. Collect experience, unlock and evolve powerful weapons, draw from an ominous tarot deck, and survive alone or with friends.

The project is a fresh-start design. See [GAME_DESIGN.md](GAME_DESIGN.md) for the game design and [TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md) for the code architecture, data structures, procedural chunk algorithm and implementation sequence.

## Gameplay

The player has **one continuous combat control: movement**. Touch and drag anywhere on the battlefield. Weapons attack automatically, and the player's success comes from positioning, evading enemies and choosing powerful combinations of upgrades.

- Escalating waves of creatures, experience pickups, level-up choices and weapon evolution.
- Many original playable characters, monsters, weapons and passive powers.
- Both portrait and landscape support, including rotation during a run without losing progress.
- Compact HUD that leaves the battlefield visible. No unnecessary combat buttons, constant reports, overlapping dialogue boxes or intrusive interface clutter.

## Endless gothic worlds

The game uses beautifully detailed prebuilt 3D chunks. Rooms, halls, little nooks, alcoves, intersections and open areas are assembled from reusable scene kits.

A seeded procedural level generator connects these authored chunks to create endless explorable environments. Like the repeated library sections in Vampire Survivors, recognizable architectural elements combine into a varied, coherent world. Chunk streaming keeps the world manageable on mobile hardware.

A built-in visual modular level designer is a standard game component. Players and designers can assemble and playtest authored chunks using the same level system.

The elevated camera keeps characters intentionally small, so simplified geometry and baked details look convincing while characters, creatures, pickups and attacks remain recognizable. Larger characters and monsters are animated 3D models; small swarming creatures use animated raster sprites integrated into the 3D scene.

## The tarot ritual

At the beginning of a level, a skeletal hand presents a tarot draw from the traditional 78-card Tarot deck, using approved gold-on-black artwork. The revealed card grants a real gameplay bonus for the upcoming run. The ritual is atmospheric and brief, and resolves before active combat begins.

## Multiplayer

Play solo or survive together online with friends. Infernal Gothic is designed around co-op from the start.

The project plans to use [Epic Online Services](https://onlineservices.epicgames.com/) for supported free multiplayer and social functionality, including private lobbies, invitations, peer-to-peer connectivity and in-game voice chat. A compact text-chat interface lets friends communicate without obscuring the game. An engine-compatible EOS SDK adapter and real Android multiplayer testing are planned.

## Art direction

A consistent dark, creepy and demonic gothic style defines the characters, enemies, weapons, levels, UI and tarot deck.

- Original character, creature and level designs made with ChatGPT under the direction of Purdy Design.
- The approved Infernal Gothic metallic logo, with its restrained red illumination.
- Messoth typography from the Wesnoth Mobile project.
- Detailed modular environments with atmospheric lighting, dramatic silhouettes and readable combat effects.
- Free Epic Games/Fab resources where their actual licenses permit Godot use and intended distribution.

The supplied logo artwork is preserved unchanged in `art/`. Additional artwork and the exact Messoth font should be added from approved sources as the project progresses.

## Development documentation

- [Why Vampire Survivors works](docs/WHY_VAMPIRE_SURVIVORS_WORKS.md)
- [Ten improvement requirements](docs/IMPROVEMENTS.md)
- [Proposed character roster](docs/CHARACTER_ROSTER_PROPOSAL.md)
- [Modular level designer](docs/LEVEL_EDITOR.md)
- [Environment component catalog](docs/ENVIRONMENT_COMPONENTS.md), [texture and floor library](docs/TEXTURE_LIBRARY.md), [icon catalog](docs/ICON_CATALOG.md), [asset production plan](docs/ASSET_PRODUCTION_PLAN.md)
- [Real Tarot](docs/TAROT.md)
- [Mandatory developer rules](AGENTS.md) and [contribution workflow](CONTRIBUTING.md)
- [Decision register](docs/DECISIONS.md), [test plan](docs/TEST_PLAN.md), [asset manifest](docs/ASSET_MANIFEST.md), [EOS notes](docs/NETWORK_NOTES.md), [developer log](docs/DEVELOPER_LOG.md).

Original music and voiceovers are key to the gothic presentation. Plan those as approved original audio, with the gameplay kept clear.

## Technology and development

| Component | Approach |
|---|---|
| Engine | Godot 4.5 |
| Gameplay | One movement control, automatic combat, data-driven upgrades |
| World | Seeded generation and streaming of authored 3D chunks |
| Enemies | Hybrid 3D models and efficient raster-sprite swarms |
| Graphics | Mobile-first profiling; scalable lighting, textures and effects |
| Online | Godot simulation/replication with EOS integration |
| UI | Adaptive portrait/landscape layouts, unobstructed play |

**Research comes first.** Study the actual Vampire Survivors gameplay, document its controls and progression, and confirm the design before writing code. Build a small playable vertical slice, prove the camera and controls in both orientations, verify procedural chunks and swarm performance, then validate multiplayer and expand the content. No departures from the approved game design without authorization.

[Read the complete game design document](GAME_DESIGN.md).

### Development resources

- [Godot 4.5 documentation](https://docs.godotengine.org/en/4.5/)
- [Godot 4.5 multiplayer](https://docs.godotengine.org/en/4.5/tutorials/networking/high_level_multiplayer.html)
- [Epic Online Services SDK](https://dev.epicgames.com/docs/epic-online-services/eos-get-started/eos-get-started-reference)
- [Epic/Fab asset licensing](https://www.fab.com/eula)

Infernal Gothic is an original Purdy Design project inspired by the survivors genre. All game assets must be original or appropriately licensed.

**Move. Survive. Become the nightmare.**

