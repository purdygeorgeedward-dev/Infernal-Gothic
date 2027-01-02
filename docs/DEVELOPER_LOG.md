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

## December 30, 2026 · 05:16 MST · Expansion planning

George requested dragon and drow expansions. Base main c9f504607791b523a94b7b6f7f19608e2754f354. Restored missing production text in 3737a0d9cd276f936eb9f4aecfaed2f52eb6694f. Expansion commit ea2471c2fff9cb6cb045862dad37d8a3d6823612 preserves earlier roster entries and extends both CSVs. Working titles and gameplay details remain proposals.

Changed files including this log — README.md, AGENTS.md, GAME_DESIGN.md, TECHNICAL_ARCHITECTURE.md, docs/IMPROVEMENTS.md, docs/CHARACTER_ROSTER_BIBLE.md, docs/LEVEL_CATALOG.md, docs/ASSET_PRODUCTION_PLAN.md, docs/TEST_PLAN.md, docs/roster/dlc5.md, docs/render-prompts/README.md, docs/roster/base.md, docs/roster/dlc1.md, docs/roster/dlc2.md, docs/roster/dlc3.md, docs/roster/dlc4.md, docs/CHARACTER_ROSTER_INDEX.csv, docs/render-prompts/ALL_VISUAL_PROMPTS.csv, docs/roster/dlc6.md, docs/render-prompts/dlc6.md, docs/roster/dlc7.md, docs/render-prompts/dlc7.md, docs/DECISIONS.md, docs/NAME_SCREENING.md, docs/DEVELOPER_LOG.md.

Verified GitHub contents against intended text, 400 distinct IDs and full names, 400 data rows per CSV, 50 matching drow appearance specifications in each new drow document, 80 level entries. No game build, generated art or runtime changes. Pending art review, balance and implementation.

## December 30, 2026 · 15:52 MST · Character collection progression

George directed rescue/extraction unlocks, optional equivalent direct purchases, rare hidden characters and collecting their distinctive powers. Base main 547863991435ec343199fb8790b40a91e131ebc3. Documented D30–D32 and the dedicated rescue specification; aligned README, game design, architecture, boss/mission rules, roster bible, level editor, AGENTS and test plan. No character identity, art, game source, store setup, build or release changed. Existing 400 character concepts preserved. Verify exact documentation commit and diff after push. Implementation/device/commerce testing remains future work.

## December 30, 2026 · Character universe narrative and franchise planning

Owner requested full character utilization, likely popularity and a backstory for each character linked to the existing narrative. Base main 33eb3ade06269ce7df011d73382f3a8751f2a7a3. Added docs/CHARACTER_UNIVERSE_BIBLE.md, docs/CHARACTER_APPEAL_FORECAST.md, docs/CROSS_MEDIA_STRATEGY.md and docs/character-stories/{base,dlc1,dlc2,dlc3,dlc4,dlc5,dlc6,dlc7}.md plus ALL_CHARACTER_STORIES.csv. Updated README, GAME_DESIGN, roster bible, decision register and this log. Verified 400 unique IDs, exact roster names, exact original signatures and prior unlock clues, 50 per collection, 80 existing location names and unique backstories. Nine existing approved concept sheets were reviewed for editorial appeal; other predictions are based on written concepts. No character art, models, source code, roster CSV, render prompts, level catalog, build, commerce settings or release changed. Narrative additions and business opportunities are proposals awaiting editorial/production decisions; no popularity claims based on actual audience metrics. Exact resulting commit and contents to be verified after update.

## December 30, 2026 · 16:55 MST · Deliberate roster diversity and encounter rarity

Owner requested a new, visually and mechanically varied set for dragon and drow levels and randomized appearances with rare tiers. Base main 4741657e696bcc6ede300e02ebb7a2b2b0a3c5a1. Added 25 concepts to each of DLC 6 and DLC 7 (DLC6-051–075, DLC7-051–075), with individual names, visual prompts, histories, automatic signatures, all 20 existing stages/bosses, release/extraction placements and proposed encounter tiers. Original 400 rows and original character sheets untouched; new roster entries only. Updated roster, story/prompt references, level catalog, design, architecture, production/test plans, decisions, development rules and rescue rarity spec. New full names individually searched; one collision replaced and rechecked; 450 distinct IDs and full names. Verify exact resulting commit/contents after push. No gameplay code, artwork, models, pricing, builds or releases changed; art review and runtime tuning still required.

## December 30, 2026 · Level-specific environment rendering catalog

Owner requested a labeled art-production list with unique, visually consistent style for each of the existing 80 environments, including modular architecture, surface materials, furniture, ornamental displays, lighting, fountains/pools and setting-appropriate fictional gruesome dressing. Base main 83633148a475475eac0dea94558a28823e9107dd. Added docs/environment-render-kits/README.md, 8 release Markdown and matching CSV files, MASTER_INDEX.csv. 2852 individual stable labeled design briefs across 80 kits: MAT 352, ARC 483, FUR 699, DEC 486, HOR 432, CHK 400. Each level has five assembled modular chunk reference designs, all existing names and bosses preserved. Linked the catalog from README, LEVEL_CATALOG, ASSET_PRODUCTION_PLAN, ENVIRONMENT_COMPONENTS, TEXTURE_LIBRARY, LEVEL_EDITOR, AGENTS and DECISIONS. Verified category totals, unique labels, all 80 existing stage IDs and exact intended file text; verify final committed content and main head after push. No actual models, textures, images, maps, game code, builds or release changes. Asset selection, references, dimensions, materials, licensing, mobile performance, and game implementation remain subject to approval/verification.


## December 31, 2026, 11:44 AM MST — Master bestiary

Owner requested a single master bestiary in the Infernal Gothic repository for quick creature-rendering reference. Added `docs/MASTER_BESTIARY.md` and `docs/MASTER_BESTIARY_RENDER_QUEUE.csv`; linked from `README.md` and `docs/LEVEL_CATALOG.md`. Canonical source: `docs/LEVEL_CATALOG.md` at 1b31530a42bb6eab5c14e07e61845fc36ed03c74. The catalog covers the exact 80 stage names across the base game and seven expansions, all 152 native creature families and all 80 final boss names. Each entry has a stable creature ID, individual proposed visual description, representation, role and movement-only-compatible encounter cue; CSV additionally provides full visual prompts. Verified ten stages per release, exact existing creature names and final bosses, all 232 unique concept IDs and one-to-one stage coverage. Existing names, missions, character roster, art, code and stage styles are unchanged. No new graphics or models, new canonical names, finalized combat balance or build. All new visual details are text concepts requiring owner's approval.


## January 1, 2027, 8:52 PM MST — Compact enemy roster and villain-led encounters

Owner directly requested a bestiary rewrite, fewer monsters, named villains, and avoiding excessive asset download size; noted that existing graphics are variations on the same themes. Branch main, base e49dc25004ccaa554674a810a53fe6761ea8ac23. Replaced active 232-entry design/render plan with 60 unique candidate references (36 regular families, 16 named villains, 8 major monsters; base 27, DLCs add 4–5 each). Proposed new titles/personal names and motives for villains. Reassigned all 80 existing stage names to four regular families and separate final encounter scripts, including champions using existing family assets; preserve existing level environments, optional mission intents, 450 PCs, controls, and art files. Added explicit existing-art review, one reference per candidate, no bulk renders and no concept art in base export. Legacy queue remains in Git history; old IDs retained as candidate/stage references, not a runtime migration.

Files: `docs/MASTER_BESTIARY.md`, `docs/MASTER_BESTIARY_RENDER_QUEUE.csv`, `docs/LEVEL_CATALOG.md`, `docs/BESTIARY_STAGE_ENCOUNTERS.csv`, `README.md`, `docs/BOSSES_MISSIONS_COMPANIONS.md`, `docs/ASSET_PRODUCTION_PLAN.md`, `docs/ASSET_MANIFEST.md`, `GAME_DESIGN.md`, `TECHNICAL_ARCHITECTURE.md`, `docs/DECISIONS.md`, `docs/DEVELOPER_LOG.md`. Validation: 60 unique candidate IDs; exactly 36/16/8 split; all 80 original stages in order and 80 distinct encounter titles; four nonduplicate regular IDs per stage; all climax and enemy IDs resolve; all candidates referenced, only same-pack/base dependencies. No new art generated, imported or deleted. No engine/build/device tests or release; actual art reconciliation, model/texture selection, Android packaging dependency checks, download size, performance, and encounter balance remain pending. Resulting commit is this documentation commit (see Git history).
