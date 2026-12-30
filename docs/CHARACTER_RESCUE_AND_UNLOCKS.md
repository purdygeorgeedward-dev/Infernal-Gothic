# Character collection, rescue and direct unlocks

**Owner direction — December 30, 2026 (El Paso).** Collecting distinctive characters and discovering their special abilities is a central progression reward in Infernal Gothic. Unlock playable survivors by finding and rescuing them inside levels; optional direct in-app purchases can obtain characters instead of grinding through levels. Some survivors should be particularly difficult to find. This specification takes precedence over earlier provisional threshold-only roster unlocks. The original 400 identities, artwork, powers, movement-only combat and platform priorities remain unchanged; D34 adds 25 heroes to each of DLC 6 and DLC 7.

## Rescue loop

1. Explore the actual level, including its authored nooks, hidden rooms, side corridors and distinctive landmarks. Encounter a locked cage, imprisoned hero, or stranded/incapacitated character. Use the character's actual approved appearance, not a generic interchangeable prisoner.
2. Approach to open the cage or collect the survivor. A particular encounter may require a key, a defeated guard, or another clearly discoverable condition. The movement/proximity interaction must work without a new permanent action or combat button.
3. Escort the liberated character, or carry/drag them as appropriate for the encounter, by moving the player toward a safe extraction point. Combat remains automatic while moving. The player should feel that they are bringing somebody back, not merely collecting an icon.
4. Extract the survivor and record the permanent playable-character unlock. Reveal the character portrait, name and distinctive signature ability briefly and clearly, with the full details available after the run and in character selection. Do not interrupt ongoing combat with a giant report.

The exact escort distances, speed effects, vulnerability, extraction location, rescue time budget and whether stage victory is additionally required are tuning decisions; they must be communicated before the player risks a rescue. A failed rescue must be retryable; finding or opening a cage alone must not erroneously award a completed extraction. An already unlocked character must never become locked again.

## Discovery and rarity

Use a deliberate mixture of readily found rescues, well-hidden rescues, and exceptionally rare or elaborate secret encounters. Example concepts: a knight behind a guarded prison door; a witch in a hidden library alcove; a stranger at a remote landmark reached by following environmental clues; a powerful captive behind an optional boss's ward. These examples illustrate placement, not new character assignments or approved stats.

Make the difficulty part of exploration and survival skill, not an artificial delay designed to sell an unlock. Favor discoverable cues, meaningful prerequisites, authored landmarks and seeded encounter rules. Rare encounters may vary across runs, but eligible characters should have a genuine obtainable route, and a rescue already encountered should remain recoverable throughout the run as intended. No paid-exclusive powers or paid stat boosts are introduced by this mechanic.

The existing roster's proposed unlock conditions (items, levels, achievements, bosses, etc.) can become encounter eligibility, location clues or rescue prerequisites, rather than being discarded. At least one starter must remain immediately playable. Exact starter selection, individual rescue placement, hints and numerical thresholds remain content design decisions.

## Optional in-app purchase alternative

Allow the player to acquire an eligible locked character directly rather than completing the rescue. The purchase unlocks the same character and the same special abilities as the gameplay route. No payment is required to obtain a character through its available rescue route. DLC entitlement and character unlocks are separate concepts; release packaging/pricing and the exact relationship between paid expansions and direct character purchases remain decisions for the owner. Do not introduce a subscription, random paid loot box, new prices, sale or store listing in this design change.

Use an appropriate platform entitlement adapter when commerce is implemented. Verify purchases and restore existing entitlements, avoid charging again for an already-owned character, never retain raw payment credentials, and keep offline gameplay unlock progress independent of network/commerce availability. On Linux, commerce strategy remains open. Store implementation and release require separate authorization.

## State and data contract (implementation blueprint)

- CharacterDef retains stable character ID, signature power and roster membership. Reference a RescueDef and an optional direct-unlock product ID; keep final prices out of content definitions.
- RescueDef: character ID, eligible level IDs/themes, encounter placement tags, prerequisite IDs, rarity/seed rule, release method, escort/carry behavior, extraction conditions and approved presentation references.
- Run state: encounter ID and seed, reserved target and extraction coordinates, status (not found, found, liberated, escorting/carrying, extracted or failed), associated player/party, credited participants and transaction ID.
- Profile progression: owned character IDs, source (starter/rescue/verified purchase), extraction receipt/run ID where applicable; idempotent award keyed to character and transaction. Existing character ownership survives retries, rotation, save migration and purchase restores.
- The level editor can place and validate rescue and extraction markers; procedural generation resolves them deterministically and guarantees a reachable route. Keep encounter and extraction state outside streamed scene nodes. Pin relevant chunks or reconstruct from authoritative state; never duplicate/despawn an active captive accidentally during streaming.
- Host/server authority controls multiplayer encounter/progression state. Define party credit and disconnect/carry handoff rules before implementation; don't assume all participants have the same DLC or character ownership. Never trust a client-supplied unlock or purchase claim.

## Acceptance gates

- Starting a fresh profile leaves starter playable and other eligible characters locked.
- Find a cage or stranded character by moving, liberate and return to extraction using only existing movement controls.
- A successful extraction makes the correct portrait/character/signature available in later runs; incomplete or failed rescues do not grant the same reward.
- Confirm rare rescue encounters remain reachable in eligible seeded worlds; validate authored marker/path failures in the editor.
- Test rotation mid-rescue, long-distance chunk streaming, defeat, repeated discovery, save/reopen, repeated award events and multiplayer reconnect/credit.
- Test direct-purchase entitlement with platform test mechanisms when separately authorized: purchase, restore, cancel, already-owned case, offline rescue and purchase/rescue duplicate race. Gameplay unlock must work without purchase.
- Verify a newly unlocked survivor actually uses their own special ability, not a generic character reskin; maintain prior movement, automatic combat, HUD, camera and real Android performance gates.

**Status:** design only. No source, art, commerce setup, build or release is authorized by this document alone.

## Random encounter rarity

**Owner decision D35:** rescue appearances are randomized between eligible runs so players need not unlock the same characters, even when completing the same stages. Use four named encounter tiers: **Common**, **Rare**, **Super Rare**, **Ultra Rare**. These tiers govern discovery frequency and optionally the complexity of the location or clue, not appearance customization, ancestry, character stats, purchase price or inherent superiority. An Ultra Rare discovery should remain genuinely unusual. The additional 50 heroes have provisional tier assignments: 20 Common, 20 Rare, 7 Super Rare and 3 Ultra Rare. Existing 400 keep their identities and prior unlock clues; their tier assignments are a future balancing pass.

- For each run, the authoritative host resolves a weighted, seeded rescue encounter roll using stage/theme, approved eligible roster, prerequisites, party entitlement and suitable authored encounter markers. More than one rescue may be supported only when level pacing and extraction allow it; no rescue on some runs is a valid outcome. Common weights exceed Rare, Rare exceeds Super Rare, Super Rare exceeds Ultra Rare. Actual weights, chance of a rescue and eligible encounter count are tuning parameters, not approved fixed percentages. Do not silently give every player the same guaranteed roster after a fixed number of wins.
- Select only feasible reachable locations and valid extraction paths. A random result should not spawn a character behind inaccessible terrain or require undiscoverable steps; validate before the run. Hidden characters can require clues or a deliberate detour. Keep the specific encounter fixed for that run and persist its seed/ID through orientation, checkpoint restore, streaming and multiplayer reconnect. Re-entering an area or rotating the phone never rerolls the encounter.
- Discovery does not equal ownership: the party must liberate/escort successfully under the existing rescue rules. Already-owned results must never take ownership away, and repeat encounters can offer a non-character rescue reward or be skipped by the encounter picker, subject to balance. For co-op, define who receives discovery credit in advance; a party shares the world encounter, not necessarily the same collection. Optional direct purchases remain exact-character purchases, never paid random draws; rescue remains a genuine alternative without paying.
- Design test: compare many deterministic seeds and eligible pools to confirm different players' collections can diverge; statistically verify weighted ordering and expected relative rates, stage reachability and reproducibility. Test that a rare rescue can be found and extracted, that repeated runs can produce different results, and that a player never loses a collected character on a later roll. Evaluate player retention and frustration before finalizing rates. Do not convert rarity into a forced grind or remove the delight of rare encounters.
