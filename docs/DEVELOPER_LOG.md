# Developer log

## December 29, 2026 — Fresh-start documentation baseline

Owner rejected the previous implementation and deleted its repository. Primary defects described: unnecessary manual fighting controls and massive reports obscuring the playfield. Owner directed a researched movement-only Vampire Survivors-style game with a beautiful top-down 3D world, premade modular chunks and endless procedural composition, small characters, real tarot, and friend multiplayer. Android first, Linux second. Chose a blank Godot 4.5 project over forking a mismatched game.

Documents delivered: README, GAME_DESIGN, TECHNICAL_ARCHITECTURE, WHY_VAMPIRE_SURVIVORS_WORKS, IMPROVEMENTS, LEVEL_EDITOR, TAROT, CHARACTER_ROSTER_PROPOSAL, AGENTS, CONTRIBUTING, DECISIONS, TEST_PLAN, ASSET_MANIFEST, NETWORK_NOTES. Exact original supplied logo files bundled. Checked document links and archive integrity. No game source, compiled build, repo mutation, engine install, gameplay test or release performed.

## Required entry template for each future push

- Date/time and timezone:
- Owner request / approved requirement IDs:
- Branch/base commit:
- Scope (in and out):
- Exact files changed:
- Behavior added/fixed (and behavior deliberately retained):
- Dependencies/asset licenses/decisions updated:
- Automated checks performed, actual output:
- Manual device tests, engine and build number:
- Remaining tests or blockers:
- Resulting commit:
- Build/release status and artifact links, if authorized:


## December 29, 2026 — Repository documentation and asset requirements

Owner authorized extensive repository documentation, then requested a 300-character unlockable roster. Published design, initial proposed roster, development rules, detail on architectural components, floor/terrain textures, icon families, asset production, and the two original supplied logos. Tarot deck exists; inventory/import pending. AGENTS.md initial commit bba7a76df68568848f6212fba8546119dc65c258 established mandatory development rules. The documentation batch itself is recorded by Git. The expanded 300-character roster is the next distinct documentation change; no game code or art creation.

## December 29, 2026 — Expanded game design documentation
Owner requested 300 character concepts, 50 base + five 50-character DLCs, dramatic stage names, diverse material/creature/prop styles, small distant characters, varied costumes, extensive alpha VFX, all stages culminating in major bosses, selected mission objectives and automatic protective/pursuing pets. The initial documentation push (0b572f60ea048339cf2ce4860a96259c43447d49) was cloned and verified against all 21 original files. This batch contains 300 concept briefs, 60 level proposals, a complete name screening log and the additional systems/asset specifications. All 300 exact-phrase searches performed, 13 literal occurrence flags conservatively renamed and rechecked. No art generation, source code, build or release.

Added 300 complete visual prompting briefs, six groups of 50 and a CSV index. Every prompt references its own character concept. No graphic generation.

## December 29, 2026 — Turnaround prompt standard
Owner directed each character image to contain a face portrait in one corner, matching front/side/back full-body views, and the name. Updated all 300 text prompts, six 50-prompt files, CSV and sheet instructions cumulatively. Existing character identities, gameplay, models and logo files unchanged. No actual artwork generated.

Owner additionally specified full painterly AAA game-character designs. This exact style direction is repeated in all 300 individual prompts while preserving the requested turnaround layout.

## December 30, 2026 · 04:57 MST · 0.1.0-dev.1

George authorized construction from main 3dbb3d9. 174667844f7527e03f71a665271061dc06825600 updates GAME_DESIGN.md, docs/DECISIONS.md and art/characters/{README.md,.gdignore}. 247a7217f9acf2ba856fa9a8389c8d650dbb40d4 records player mesh priority and normal maps in docs/DECISIONS.md and docs/ASSET_PRODUCTION_PLAN.md.

4ae1139ca48af2007501409a40e860b1e9437819 adds project.godot, scenes/boot/{boot.tscn,run_host.gd}, scripts/input/router.gd and tests/movement.gd. Reference basis in docs/WHY_VAMPIRE_SURVIVORS_WORKS.md. Movement-only input follows that analysis. Drag thresholds and orthographic framing are prototype choices. No production art or combat.

Linux headless Godot 4.5.stable.official.876b29033, Mobile configured, dummy rendering. Public boot and --headless -s tests/movement.gd passed with synthetic touches, four quadrants, both sizes, floor contact, release/cancel, focus signal and resize. No Android SDK detected. Gates 0–1 remain open for export toolchain, real sensor rotation, touch, framing and performance on Galaxy A26 before waves, automatic attack and XP. No release.
