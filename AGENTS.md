# Mandatory development rules — Infernal Gothic

These are project-level rules for every AI coding agent and human contributor. The owner is the design authority. Read this file fully before touching any implementation.

## Required reading before every task

1. README.md
2. GAME_DESIGN.md
3. TECHNICAL_ARCHITECTURE.md
4. docs/WHY_VAMPIRE_SURVIVORS_WORKS.md
5. docs/IMPROVEMENTS.md
6. docs/DECISIONS.md
7. docs/DEVELOPER_LOG.md
8. Relevant topic document for the system being changed.

If any instructions or design requirements conflict, stop and ask the owner to resolve the conflict. A question is not authorization to change code.

## Non-negotiable

- Start from scratch in Godot 4.5. No old discarded game code, generic fighting game, engine upgrade or wholesale fork.
- Movement is the only continuous gameplay control. Weapons fire automatically. No attack buttons, manual aim, dodge, combos or spell activation buttons.
- Mobile touch drag begins anywhere on the playfield. Both portrait and landscape must work, with no state loss on rotation.
- Android first, Linux second. Do not compromise one to improve the other.
- Keep camera pulled back and characters small, silhouettes distinguishable, battlefield visible. No giant reports, overlapping narrator panels or permanently open chat.
- Highly detailed authored 3D modular chunks form curated or endless procedurally generated levels. Keep actual geometry quality; no random generic-room replacement. Built-in modular level designer is required.
- Original approved character/creature/level art, actual traditional tarot cards, exact supplied logo, Messoth font. Do not redraw, generate or substitute graphics without explicit approval.
- Use original or appropriately licensed audio and approved voice direction. No protected music reproduction or imitation of a person's voice without authorization.
- EOS online multiplayer and friend chat are architectural requirements. Offline remains independent; no claim that a service works without a real test.

## Change control

- Before modifying anything: inspect current branch, latest approved state, relevant code, docs, and recent commits; define exactly what is changing and which files/systems are out of scope.
- If scope is not explicitly authorized, ask. Do not conflate a discussion, question, or proposed design with approval.
- No unrelated fixes, feature removals, redesigns, asset substitutions, engine/SDK changes, or data migrations hidden in a commit.
- Small commits, one feature or bug fix at a time. Preserve existing approved behavior and cumulative changes. Do not isolate fixes in ways that omit already accepted work.
- If a decision changes, record who approved it and when in docs/DECISIONS.md; update affected docs before implementing the change.
- No destructive repository operations, branch deletions, force pushes, tag rewrites, public release or Play submission without specific authorization. No automatic builds merely because code changed unless the owner explicitly approves the automation.
- Never place secrets, keystores, private keys or credentials in source.

## Verification

- Research the actual reference experience before implementing the movement/combat foundation. Document observation vs inference.
- Test the public entry point on the exact supported version. Test all related behaviors in both orientations; prove prior features still work, including source paths, input cancellation, performance, and network behavior as relevant.
- A green compile is not a passed game test. Record test scope, exact commit/engine/build, device, results and pending checks honestly. Don't report a game as working based on a mocked fixture.
- When a regression appears, trace to exact change and fix it with a regression test, not more unrelated features.
- Never hide dead controls; never replace a feature with a nonfunctional visual placeholder advertised as complete.

## Required documentation on every push

Update docs/DEVELOPER_LOG.md with date/time, owner-approved request, exact scope, files touched, commit, changed behavior, checks performed, and what still needs testing. Record changes to dependencies, asset licenses and technical decisions in their matching files. Keep release notes specific to the actual build. README is a public introduction; detailed testing caveats go in logs and release notes, not hostile copy in the README.

## Work completed criteria

A developer answers: what changed, what was verified, what remains unverified, and what will be in the next build. Deliver artifacts only for the approved scope. Do not mark implementation complete merely by adding design files, comments or placeholder controls.


## Later owner decisions (mandatory)
- Base game 50 characters, DLCs 1–5 of 50 each, DLCs 6–7 of 75 each. Preserve every existing concept; the supplementary batch broadens archetypes and visual diversity. Concept roster is not permission to create assets in bulk. Each character gets a unique, screened name and clear personality, appearance, signature power and unlock concept, with varied dresses, robes, cloaks, armor and other silhouettes. Later DLCs may feature more unconventional archetypes.
- Give every level a distinct visual and audio identity, dramatic name, substantial final boss, and selected optional/required missions as approved. No new mandatory combat controls. Pets/familiars are automatic powers; protective and pursuing roles must actually behave differently.
- Use approved alpha-channel effects for atmospheric and magical visuals. Preserve gameplay clarity, portrait/landscape parity, small character scale and Android performance.
- README remains a public overview with approved graphics and concise conceptual summary. Detailed mechanics, rosters, level catalogs, resource lists, testing and rules belong in the linked documentation.

- Character collection is central progression: find and rescue playable survivors in levels, extract them to unlock permanently; some are especially hard to find. Optional direct purchases unlock the same character and abilities. No extra combat controls, no paid-exclusive advantage, and no commerce implementation/release without appropriate approval. Follow [docs/CHARACTER_RESCUE_AND_UNLOCKS.md](docs/CHARACTER_RESCUE_AND_UNLOCKS.md).

- Character rescue appearances use seeded random Common, Rare, Super Rare and Ultra Rare encounters in eligible stages. Do not reroll on rotate/reload/reconnect or guarantee everyone unlocks identical characters from level completion. Rarity is an encounter property, not a visual change or paid loot-box system.

- Render/model reference production follows [docs/environment-render-kits/README.md](docs/environment-render-kits/README.md): unique stage styles and clearly labeled level/asset IDs. Architecture, floors, furniture, decorative props, and appropriate horror set dressing must be visually consistent per level. Never substitute unapproved artwork or treat a concept sheet as an actual game asset.
