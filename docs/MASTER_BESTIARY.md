# Infernal Gothic — Compact Master Bestiary

**60 distinct reference designs: 36 regular enemy families, 16 named villains, and 8 major monster bosses across the base game and seven DLCs.** This replaces the 232-entry production queue (152 regular enemy families and 80 individually modeled bosses); the old list remains in [Git history](https://github.com/purdygeorgeedward-dev/Infernal-Gothic/blob/e49dc25004ccaa554674a810a53fe6761ea8ac23/docs/MASTER_BESTIARY_RENDER_QUEUE.csv), not an active production order.

[Compact render queue](MASTER_BESTIARY_RENDER_QUEUE.csv) · [Stage encounter CSV](BESTIARY_STAGE_ENCOUNTERS.csv) · [Level catalog](LEVEL_CATALOG.md) · [Bosses and missions](BOSSES_MISSIONS_COMPANIONS.md)

## Release budget

| Release | Regular families | Named villains | Major monsters | New designs |
|---|---:|---:|---:|---:|
| Base game — Infernal Gothic | 22 | 4 | 1 | 27 |
| DLC 1 — Abbey of Broken Saints | 2 | 2 | 1 | 5 |
| DLC 2 — Court of Endless Night | 2 | 2 | 1 | 5 |
| DLC 3 — Forest of Hollow Saints | 2 | 2 | 1 | 5 |
| DLC 4 — Throne of Ashes | 2 | 2 | 1 | 5 |
| DLC 5 — The Abyss Beyond the Veil | 2 | 2 | 1 | 5 |
| DLC 6 — The Wyrmking’s Last Flight | 2 | 1 | 1 | 4 |
| DLC 7 — The Onyx Matriarchy | 2 | 1 | 1 | 4 |
| **Total** | **36** | **16** | **8** | **60** |

One asset ID per design, not one model per level or encounter. The cap is for enemies, not heroes or environments. Base assets may appear in all campaigns; DLCs require only their own assets and the shared base. All 80 proposed stages still end in substantial authored confrontations distinguished by terrain and attack patterns. Champion encounters use the regular family's asset and bespoke behavior, not a giant HP sponge. Villains may retreat, recur, command lieutenants or project illusions; final defeats occur where specified. Each run's victory condition must be clear irrespective of the story outcome.

## Art and asset production rules

- Existing artwork first. Inventory against the new IDs and compare actual images. Select the strongest matching reference for each genuinely distinct design. Keep redundant variations and unused concepts out of the active render queue and shipped asset manifest; retain source artwork separately for other uses. Legacy candidate IDs below are recognition hints, not automatic approvals or runtime mappings. New personal names and visual briefs are proposals.
- One standalone concept sheet per design, pure black background, exact name/ID, inset face or head where relevant, consistent front/side/back full body, equipment/detail callouts, overhead silhouette. Rich realistic gothic fantasy rendering. No four different monsters on one image. No repeating faces, silhouettes, costumes and palettes across supposedly distinct enemies.
- One bat family, one wolf family, one spider family, one raven family, one moth family. Material and shared effect variants (e.g. a marked spectral wolf) never create another reference design. No more interchangeable floating haloed women or near-identical statues. Female villains are distinct grounded characters with different motives, apparel and weapons.
- Larger creatures and villains use efficient 3D models, compatible shared rigs/animations, modular equipment, compressed materials and LODs; small swarms use batched animated raster sprites with real transparency. Shared alpha effects for smoke, magic, reflections, elemental and spectral variants. Unique assets must be distinguishable at the actual pulled-back gameplay camera.
- Exclude concept sheets, layered source textures, unused variants, and optional DLC art from the initial Android export. Keep common assets shared, load/install only relevant optional content; no dependencies on other optional packs. Audit compressed base download, installed size, peak memory, spawn density and frame time on the Galaxy A26 in portrait and landscape. Actual byte savings require measurement.
- All encounters retain movement-only automatic combat, telegraphed attacks and readable counterplay; villain dialogue is brief voice, compact introductions or quest text, not giant overlays. Named villains have their own personalities, ambitions and factions.
- The queue describes a maximum of 60 candidate designs, **not permission to generate 60 images**. Review existing art, use the approved selected reference and render only an actual approved gap.

## Regular enemy families (36)

| ID | Pack | Enemy | Faction | Role / representation | Appearance | Behavior | Prior candidate |
|---|---|---|---|---|---|---|---|
| IG-ENEMY-01 | Base | Ghost librarians | Lost dead | Caster; 3D + alpha | Walnut scholar robes, brass spectacles, open ledger; upright male or ambiguous human ghost, no halo | Fan of pages; pauses to open ledger | IG-BEAST-BASE-01-01 |
| IG-ENEMY-02 | Base | Bookworms | Vermin | Swarm; Raster | Pale segmented worms with ink jaws and ragged paper scraps | Rush in winding files | IG-BEAST-BASE-01-02 |
| IG-ENEMY-03 | Base | Bats | Vermin | Swarm; Raster | Compact black bat, ragged angular wings, amber eyes | Flock in crossing arcs | IG-BEAST-BASE-01-03 |
| IG-ENEMY-04 | Base | Gargoyles | Bound stone | Bruiser; 3D | Knuckle-walking basalt gargoyle, broad batlike folded wings, chipped horns | Crouch then leap to a marked point | IG-BEAST-BASE-02-01 |
| IG-ENEMY-05 | Base | Fallen monks | Black Sun clergy | Caster; 3D | Living human hooded monks, threadbare brown habits, iron censer and rope belt | Swing censers to lay a short smoke barrier | IG-BEAST-BASE-05-01 |
| IG-ENEMY-06 | Base | Skeletons | Lost dead | Pursuer; 3D low-detail | Bare ivory bones, rusted sword, no cape | Slow advancing ranks; short slash | IG-BEAST-BASE-03-01 |
| IG-ENEMY-07 | Base | Wisps | Lost dead | Homing; Raster alpha | One tiny blue-white flame with trailing smoke; no face or humanoid shape | Drift then curve toward target | IG-BEAST-BASE-03-02 |
| IG-ENEMY-08 | Base | Crawling revenants | Lost dead | Pursuer; 3D | Bent corpse running on four limbs, elongated forearms and ragged burial cloth | Fast sidelong scramble then lunge | IG-BEAST-BASE-03-03 |
| IG-ENEMY-09 | Base | Grave rats | Vermin | Swarm; Raster | Low charcoal rats with naked tails and wet fur | Ground rush in tight packs | IG-BEAST-BASE-04-01 |
| IG-ENEMY-10 | Base | Corpse beetles | Vermin | Swarm; Raster | Rounded iridescent black shell, blunt pinchers; one insect silhouette | Scatter then converge around a corpse | IG-BEAST-BASE-04-02 |
| IG-ENEMY-11 | Base | Shambling dead | Lost dead | Pursuer; 3D | Broad upright rotting peasant, mud-stained linen and leather, asymmetrical gait | Slow crowd pressure with delayed grab | IG-BEAST-BASE-04-03 |
| IG-ENEMY-12 | Base | Moths | Vermin | Swarm; Raster | Pale triangular wings with eye spots, powdery edges | Flutter in widening rings | IG-BEAST-BASE-05-02 |
| IG-ENEMY-13 | Base | Wolves | Wild hunt | Charger; 3D low-detail | Lean grey wolf, mangy charcoal coat, long snout; ordinary four-legged anatomy | Pack flanks then windup pounce | IG-BEAST-BASE-06-01 |
| IG-ENEMY-14 | Base | Spiders | Vermin | Swarm; Raster | Low black eight-legged silhouette, round abdomen, no humanoid torso | Scuttle across lanes; web patches separate | IG-BEAST-BASE-06-02 |
| IG-ENEMY-15 | Base | Ravens | Wild hunt | Swarm; Raster | Crooked black beak, broad feather wings, fanned tail | Dive briefly from a wheeling flock | IG-BEAST-DLC2-04-01 |
| IG-ENEMY-16 | Base | Possessed armor | Bound metal | Bruiser; 3D | Hollow black steel harness, empty visor, battered kite shield and longsword | Shield brace then heavy overhead chop | IG-BEAST-BASE-07-01 |
| IG-ENEMY-17 | Base | Drowned dead | Lost dead | Pursuer; 3D | Waterlogged sailor with seaweed, swollen clothes, barnacle crust | Stagger then spray a short water fan | IG-BEAST-BASE-08-01 |
| IG-ENEMY-18 | Base | Coffin crabs | Vermin | Swarm; Raster | Flat brown crab with shell like a piece of broken coffin; oversized pincers | Move sideways in blocks | IG-BEAST-BASE-08-03 |
| IG-ENEMY-19 | Base | Black Sun archers | Black Sun clergy | Caster; 3D | Living human leather-and-mail archer, half-mask, ash-grey hood, longbow | Draw a visible straight shot | New proposal |
| IG-ENEMY-20 | Base | Ember demons | Infernal legion | Charger; 3D | Low muscular red-black fiend, hunched horns, clawed feet, magma seams | Dash along a glowing lane | IG-BEAST-BASE-10-01 |
| IG-ENEMY-21 | Base | Infernal guards | Infernal legion | Bruiser; 3D | Living mercenary in bronze lamellar with tall halberd and rectangular shield | Form a blocking line then thrust | IG-BEAST-BASE-10-03 |
| IG-ENEMY-22 | Base | Highwaymen | Black Sun clergy | Pursuer; 3D | Living outlaw wearing rough leather jerkin, bandanna, paired short blades | Split around player and close in | New proposal |
| IG-ENEMY-23 | DLC 1 | Penitent wheels | Broken Saints | Homing; 3D | Spiked iron pilgrimage wheel, hinged reliquary box at axle, no humanoid | Roll along curved paths after a chime | IG-BEAST-DLC1-02-01 |
| IG-ENEMY-24 | DLC 1 | Iron executioners | Broken Saints | Bruiser; 3D | Tall living gaoler, hood, leather apron, two-handed axe | Slow wide cleave with clear windup | IG-BEAST-DLC1-03-02 |
| IG-ENEMY-25 | DLC 2 | Strigoi | Crimson Court | Pursuer; 3D | Elegant yet feral living-looking vampire, velvet tailcoat, fangs, clawed gloves | Advance in a zigzag and make short lunges | IG-BEAST-DLC2-01-01 |
| IG-ENEMY-26 | DLC 2 | Mirror doubles | Crimson Court | Homing; 3D | Walking black-polished silver mannequin, split mask, faceted body | Copy last direction with a delay, then charge | IG-BEAST-DLC2-05-01 |
| IG-ENEMY-27 | DLC 3 | Root goblins | Briar Pact | Pursuer; 3D | Knee-high wiry goblins with bark masks and hooked root knives | Burrow then emerge in clusters at marked soil | IG-BEAST-DLC3-02-02 |
| IG-ENEMY-28 | DLC 3 | Walking mushrooms | Briar Pact | Caster; 3D | Squat mushroom body, huge umbrella cap, tiny legs and stalk arms | Pulse expanding spore rings | IG-BEAST-DLC3-06-02 |
| IG-ENEMY-29 | DLC 4 | Obsidian scorpions | Furnace Cabal | Swarm; Raster | Angular black glass pincers, segmented tail, hot seams | Scatter and sting in brief stop-start groups | IG-BEAST-DLC4-04-01 |
| IG-ENEMY-30 | DLC 4 | Cinder automatons | Furnace Cabal | Bruiser; 3D | Four-legged brass furnace machine, square chimney, piston feet; no humanoid armor | Vent heat in a forward cone | IG-BEAST-DLC4-06-01 |
| IG-ENEMY-31 | DLC 5 | Coral guardians | Deep Covenant | Bruiser; 3D | Massive squat crustacean encrusted in coral, one club claw, one shield claw | Brace then sweep the club claw | IG-BEAST-DLC5-05-01 |
| IG-ENEMY-32 | DLC 5 | Drifting eyes | Deep Covenant | Homing; Raster alpha | Single translucent orb with iris and short tendrils; no human form | Orbit before firing short tracking rays | IG-BEAST-DLC5-08-02 |
| IG-ENEMY-33 | DLC 6 | Sunless wyverns | Wyrm hunters | Charger; 3D low-detail | Small two-legged, winged slate dragon with long tail; no bat-sized variants | Swoop along a marked lane | IG-BEAST-DLC6-10-01 |
| IG-ENEMY-34 | DLC 6 | Drake hunters | Wyrm hunters | Caster; 3D | Living human hunters with hooked polearms and tether launchers, heavy jaw guards | Telegraph a tether across a lane then retract it | New proposal |
| IG-ENEMY-35 | DLC 7 | House assassins | Onyx Houses | Pursuer; 3D | Drow with onyx skin, white hair, red eyes, fitted violet-black leather and one sweeping blade | Blink to a nearby marked position then strike | IG-BEAST-DLC7-09-01 |
| IG-ENEMY-36 | DLC 7 | Onyx spellbinders | Onyx Houses | Caster; 3D | Drow in structured indigo coats, silver mesh high collar and obsidian focus; grounded feet | Lay crossing silk-like spell lines | New proposal |

## Named villains (16)

### Abbot Severin, the Thousand-Page Abbot — IG-VILLAIN-01

**Faction:** Black Sun clergy · **Pack:** Base · **Prior candidate:** IG-BOSS-BASE-01

Preserves forbidden knowledge by stealing living memories; his book records the heroes' names. He answers to Malrec but secretly wants to rule the clergy.

**Visual:** Gaunt elderly human male, scarlet academic cassock, iron-bound folio, ink-stained fingers. **Fight:** Commands rotating page barriers and summoned monks. **Stage appearances:** BASE-01.

### Prior Malrec, the Crimson Prior — IG-VILLAIN-02

**Faction:** Black Sun clergy · **Pack:** Base · **Prior candidate:** IG-BOSS-BASE-05

Believes suffering purifies humanity. His clergy abduct survivors; he intends to raise Avaroth as a weapon and thinks he can control him.

**Visual:** Heavyset middle-aged human inquisitor, burgundy ecclesiastical armor, crooked censor staff, shaven head. **Fight:** Pronounces a sentence; successive red sigils seal lanes. **Stage appearances:** BASE-05, BASE-09.

### Lady Veyra, the Widow-Regent — IG-VILLAIN-03

**Faction:** Crimson Court · **Pack:** Base · **Prior candidate:** IG-BOSS-BASE-07

Trades captives for eternal youth and political leverage. Her debt to the Crimson Court brings her into conflict with the heroes.

**Visual:** Living-looking adult vampire noblewoman, black mourning gown with rigid train, silver rapier and widow's veil; feet grounded. **Fight:** Fencing thrusts and commands armored retainers. **Stage appearances:** BASE-07.

### Avaroth, the Ash-Crowned Tyrant — IG-VILLAIN-04

**Faction:** Infernal legion · **Pack:** Base · **Prior candidate:** IG-BOSS-BASE-10

Seeks a permanent gateway from the infernal realm, using the clergy as expendable servants. Recurs as orders and omens before his final confrontation.

**Visual:** Massive horned male demon monarch, cracked ruby crown, bronze plate skirt, burning glaive. **Fight:** Commands legion formations; sweeps fire arcs. **Stage appearances:** BASE-10.

### Sister Maura, the Last Candle Matron — IG-VILLAIN-05

**Faction:** Broken Saints · **Pack:** DLC 1 · **Prior candidate:** IG-BOSS-DLC1-09

Locks away the innocent because she believes each captive candle delays the apocalypse. Caedran exploits this obsession.

**Visual:** Older human nun with weathered face, wax-stained black habit, iron lantern; feet grounded. **Fight:** Snuffs and reignites marked candle zones. **Stage appearances:** DLC1-01, DLC1-09.

### Brother Caedran, the Saint of Empty Stone — IG-VILLAIN-06

**Faction:** Broken Saints · **Pack:** DLC 1 · **Prior candidate:** IG-BOSS-DLC1-10

Declares the living world impure and intends to petrify every sacred site. Hires executioners and appropriates Maura's rituals.

**Visual:** Living human zealot in pale stone-inlaid armor, shaved scalp, massive masonry hammer and chains; no halo, no levitation. **Fight:** Smashes fractures across floor and summons executioners. **Stage appearances:** DLC1-04, DLC1-06, DLC1-10.

### Duchess Sabine of Crimson Steps — IG-VILLAIN-07

**Faction:** Crimson Court · **Pack:** DLC 2 · **Prior candidate:** IG-BOSS-DLC2-01

Wants to remove Valcair and inherit the court; she treats human guests as disposable pawns. Her grudging retreat sets up later machinations.

**Visual:** Vampire duelist in crimson riding jacket, black trousers, feathered fan and needle sword, tightly curled dark hair. **Fight:** Measured dance steps and fan-shaped thrusts. **Stage appearances:** DLC2-01, DLC2-02, DLC2-09.

### Lord Valcair, the Unmasked Sovereign — IG-VILLAIN-08

**Faction:** Crimson Court · **Pack:** DLC 2 · **Prior candidate:** IG-BOSS-DLC2-10

Erases identities to maintain his rule over centuries. His mirror servants steal names and his court keeps the people in debt.

**Visual:** Tall pale male aristocrat, elegant plum frock coat, ivory half mask, silver-tipped cane. **Fight:** Bids doubles imitate his attacks; unmasked phase changes tempo. **Stage appearances:** DLC2-05, DLC2-08, DLC2-10.

### Mother Virel, the Witch of Thousand Thorns — IG-VILLAIN-09

**Faction:** Briar Pact · **Pack:** DLC 3 · **Prior candidate:** IG-BOSS-DLC3-02

Defends the wilds by replacing people with a rootbound army. She and Hadran disagree about whether the forest can coexist with human settlements.

**Visual:** Elderly weathered human witch in patchwork woodland coat, gnarled pruning blade and seed pouch; grounded. **Fight:** Plant marked thorn lanes and release goblin flanks. **Stage appearances:** DLC3-01, DLC3-02, DLC3-08.

### Lord Hadran, the Hollow Stag King — IG-VILLAIN-10

**Faction:** Wild hunt · **Pack:** DLC 3 · **Prior candidate:** IG-BOSS-DLC3-05

Believes every living person is prey in his sacred hunt. He uses the Pact but wants the forest for himself.

**Visual:** Tall living male hunter in antler helmet and patched green leather, giant hunting spear, no animal head. **Fight:** Call wolf packs and ride the spear charge. **Stage appearances:** DLC3-05, DLC3-09, DLC3-10.

### Herald Kharvez, the Rift-Mawed Herald — IG-VILLAIN-11

**Faction:** Furnace Cabal · **Pack:** DLC 4 · **Prior candidate:** IG-BOSS-DLC4-08

Seeks to break the barriers between worlds to escape his master's control; coerces smiths to build his rift machinery.

**Visual:** Lean black-skinned demonic male with vertical jaw plates, ragged copper vestments and tuning fork weapon. **Fight:** Opens fissures in branching patterns. **Stage appearances:** DLC4-01, DLC4-03, DLC4-08.

### Empress Azratha, the Crown Beneath the Flames — IG-VILLAIN-12

**Faction:** Furnace Cabal · **Pack:** DLC 4 · **Prior candidate:** IG-BOSS-DLC4-10

Plans to usurp Avaroth and establish her own empire through the forge. Treats Kharvez as a tool, not an ally.

**Visual:** Commanding female demon in practical bronze scale armor, angular crown, molten chain flail; grounded. **Fight:** Whips rings of molten chain; commands automatons. **Stage appearances:** DLC4-05, DLC4-10.

### Archivist Neral, the Librarian of the Deep — IG-VILLAIN-13

**Faction:** Deep Covenant · **Pack:** DLC 5 · **Prior candidate:** IG-BOSS-DLC5-02

Collects forbidden histories by drowning archives and trapping witnesses. He wants access to Othrys's hidden knowledge.

**Visual:** Gaunt living-looking drowned male scholar with kelp cloak, battered diving collar and chained ledger. **Fight:** Writes ink glyphs that become temporary currents. **Stage appearances:** DLC5-02, DLC5-09.

### The Sovereign Beyond the Veil, Othrys — IG-VILLAIN-14

**Faction:** Deep Covenant · **Pack:** DLC 5 · **Prior candidate:** IG-BOSS-DLC5-10

Intends to rewrite natural law and thinks humans are expendable annotations. Neral's thefts fuel its experiments.

**Visual:** A crab-legged armored alien oracle with three jointed arms, flat triangular head and pearl astrolabe; no humanoid woman or floating statue. **Fight:** Rotates a star map to create angular lanes. **Stage appearances:** DLC5-04, DLC5-08, DLC5-10.

### Grand Flayer Olt — IG-VILLAIN-15

**Faction:** Wyrm hunters · **Pack:** DLC 6 · **Prior candidate:** IG-BOSS-DLC6-02

Sells captive dragons, hoards their scales and plans to control the Wyrmking with ancient restraints. His hunters hold survivors and hatchlings hostage.

**Visual:** Burly human dragon hunter in scorched brown leather apron, copper respirator and hooked poleaxe, cage key on belt. **Fight:** Throws tether traps then advances along gaps. **Stage appearances:** DLC6-01, DLC6-02, DLC6-08.

### Matriarch Sythra, the First Matriarch — IG-VILLAIN-16

**Faction:** Onyx Houses · **Pack:** DLC 7 · **Prior candidate:** IG-BOSS-DLC7-10

Maintains power by erasing rival houses and exiling heirs. She sends assassins and spellbinders after survivors, claiming it prevents civil war.

**Visual:** Onyx-skinned adult drow noblewoman, white braided hair, red eyes, fitted lacquer armor over long split coat, poisoned estoc; grounded. **Fight:** Orders assassins from marked gates and casts silk lattices. **Stage appearances:** DLC7-02, DLC7-04, DLC7-07, DLC7-09, DLC7-10.

## Major monster bosses (8)

| ID | Pack | Monster | Distinct anatomy | Signature attack | Prior candidate |
|---|---|---|---|---|---|
| IG-MONSTER-01 | Base | The Ossuary Colossus | Huge broad six-limbed bone construct, ribcage torso, skulls embedded in shoulders; no halo | Sweeps two arcs and drops marked bone lanes | IG-BOSS-BASE-03 |
| IG-MONSTER-02 | DLC 1 | The Cask-Bound Behemoth | Four-legged wooden barrel-and-copper-vat creature with jagged hoops and hydraulic limbs | Rolls then vents a radial brew flood | IG-BOSS-DLC1-08 |
| IG-MONSTER-03 | DLC 2 | The Rose-Glass Hydra | Low three-headed reptile made of rose-colored stained glass and iron stems, jagged silhouette | Heads aim in different directions before firing | IG-BOSS-DLC2-03 |
| IG-MONSTER-04 | DLC 3 | The Mycelial Titan | Massive squat walking fungus mass with overlapping shelf caps, root feet, no face or robe | Sends waves of spores and sprouts marked barriers | IG-BOSS-DLC3-06 |
| IG-MONSTER-05 | DLC 4 | The Chain-Furnace Giant | Huge squat industrial golem with rectangular furnace belly, huge chain arms and iron grate head | Pulls marked chain lanes and opens furnace vents | IG-BOSS-DLC4-06 |
| IG-MONSTER-06 | DLC 5 | The Astral Nautilus | Huge spiral shell with exposed tentacles and an ancient brass astrolabe embedded in the shell | Tentacle rakes follow expanding spiral waves | IG-BOSS-DLC5-01 |
| IG-MONSTER-07 | DLC 6 | The Hollow Wyrmking | Ancient four-legged dragon with enormous wings, basalt scales, broken crown lodged on brow and hollow glowing chest | Ground sweeps, flight passes, then breath lanes | IG-BOSS-DLC6-10 |
| IG-MONSTER-08 | DLC 7 | The Walking Orchard | Broad pale root-and-bulb quadruped, branching canopy of luminous pods, root claws; no humanoid | Stamps marked root trails and releases falling seed clusters | IG-BOSS-DLC7-05 |

## Stage encounters

Each stage has four curated regular families (not necessarily all active together) and a final encounter. All IDs refer to the 60 existing candidates above. Each climax has a distinct attack pattern, script, and terrain interaction. Existing proposed special missions are preserved; marked capture targets use shared models or sprites. Old monster titles in character backstories and environment concept briefs are legacy lore, not separate production requirements.

### Base game — Infernal Gothic

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| BASE-01 | The Library of the Damned | IG-ENEMY-01, IG-ENEMY-02, IG-ENEMY-03, IG-ENEMY-05 | **The Abbot's Forbidden Index** (IG-VILLAIN-01) | Page walls part in observed sequence; defeat Severin to break his memory-binding folio. |
| BASE-02 | Cathedral of the Black Sun | IG-ENEMY-04, IG-ENEMY-05, IG-ENEMY-19, IG-ENEMY-03 | **The Cathedral Gatekeeper** (IG-ENEMY-04) | A champion gargoyle leaps between marked pillars; falling debris creates safe lanes. |
| BASE-03 | The Weeping Catacombs | IG-ENEMY-06, IG-ENEMY-07, IG-ENEMY-08, IG-ENEMY-09 | **The Ossuary Colossus** (IG-MONSTER-01) | Bone lines sweep the aisles; broken pillars reduce its reach. |
| BASE-04 | The Garden of Unquiet Graves | IG-ENEMY-09, IG-ENEMY-10, IG-ENEMY-11, IG-ENEMY-06 | **The Graveyard Ossuary** (IG-MONSTER-01) | Reassembled guardian pushes concentric bone barricades; break its binding through automatic damage. |
| BASE-05 | The Crimson Abbey | IG-ENEMY-05, IG-ENEMY-19, IG-ENEMY-22, IG-ENEMY-12 | **The Crimson Prior's Judgment** (IG-VILLAIN-02) | Censer smoke narrows routes; delayed verdict sigils alternate; Malrec retreats. |
| BASE-06 | The Forest of Hollow Saints | IG-ENEMY-13, IG-ENEMY-14, IG-ENEMY-15, IG-ENEMY-22 | **The Black Sun Hunt** (IG-ENEMY-13) | A marked alpha wolf leads staggered pack charges; safe gaps change as the pack is defeated. Marked wolf spirit = Wolves with a shared translucent overlay. |
| BASE-07 | The Castle of a Thousand Widows | IG-ENEMY-16, IG-ENEMY-22, IG-ENEMY-03, IG-ENEMY-05 | **The Widow-Regent** (IG-VILLAIN-03) | Armored retainer waves interrupt dueling thrusts; Veyra escapes while the hostage is released. |
| BASE-08 | The Blackwater Sepulcher | IG-ENEMY-17, IG-ENEMY-18, IG-ENEMY-07, IG-ENEMY-08 | **The Drowned Captain** (IG-ENEMY-17) | An elite drowned sailor channels water from alternating grates; advancing tide lines open gaps. |
| BASE-09 | The Ashen Pilgrimage | IG-ENEMY-20, IG-ENEMY-21, IG-ENEMY-22, IG-ENEMY-10 | **Malrec's Last Pilgrimage** (IG-VILLAIN-02) | Mobile braziers make shifting smoke lanes; final defeat breaks the clergy's chain of command. |
| BASE-10 | The Throne of Ashes | IG-ENEMY-20, IG-ENEMY-21, IG-ENEMY-06, IG-ENEMY-05 | **The Ash-Crowned Tyrant** (IG-VILLAIN-04) | Alternating legion advances and glaive fire arcs; destroy the gateway seal through automatic attacks. |

### DLC 1 — Abbey of Broken Saints

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| DLC1-01 | The Choir of Cinders | IG-ENEMY-05, IG-ENEMY-12, IG-ENEMY-23, IG-ENEMY-24 | **The Matron's Cinder Hymn** (IG-VILLAIN-05) | Chant and candle rings spread; Maura abandons the choir after the last ring. |
| DLC1-02 | The Chapel of Severed Halos | IG-ENEMY-23, IG-ENEMY-24, IG-ENEMY-04, IG-ENEMY-07 | **The Penitent Procession** (IG-ENEMY-23) | Three champion wheels intersect paths; bells mark reversals and the last survivor accelerates. |
| DLC1-03 | The Basilica of Silent Bells | IG-ENEMY-24, IG-ENEMY-23, IG-ENEMY-05, IG-ENEMY-16 | **The Silent Bell Executioner** (IG-ENEMY-24) | A champion executioner cleaves marked rows; bell pulses change its approach. |
| DLC1-04 | The Cloister Where Shadows Pray | IG-ENEMY-13, IG-ENEMY-24, IG-ENEMY-22, IG-ENEMY-05 | **Caedran's Cloister Hunt** (IG-VILLAIN-06) | Hammer slams create stone corridors as spectral-marked wolves flank; Caedran retreats. Marked spectral wolf = Wolves with a shared translucent overlay. |
| DLC1-05 | The Crypt of the Nameless Martyrs | IG-ENEMY-06, IG-ENEMY-08, IG-ENEMY-23, IG-ENEMY-24 | **The Nameless Martyr Legion** (IG-ENEMY-06) | A champion captain orders advancing skeleton ranks; alternating grave seals open retreat lanes. |
| DLC1-06 | The Reliquary of Splintered Icons | IG-ENEMY-04, IG-ENEMY-16, IG-ENEMY-23, IG-ENEMY-24 | **The Relic Tribunal** (IG-VILLAIN-06) | Hammer shatters reliquaries and releases armor waves; Caedran escapes. |
| DLC1-07 | The Stained-Glass Labyrinth | IG-ENEMY-23, IG-ENEMY-04, IG-ENEMY-07, IG-ENEMY-05 | **The Rose-Window Wheel** (IG-ENEMY-23) | Light beams rotate over the wheel's path; break contact by using its announced blind side. |
| DLC1-08 | The Abandoned Brewer's Hymn | IG-ENEMY-09, IG-ENEMY-02, IG-ENEMY-24, IG-ENEMY-11 | **The Cask-Bound Behemoth** (IG-MONSTER-02) | Barrel charge alternates with bursts of brew pools and pressure vents. |
| DLC1-09 | The Convent of the Last Candle | IG-ENEMY-05, IG-ENEMY-12, IG-ENEMY-07, IG-ENEMY-24 | **The Last Candle Matron** (IG-VILLAIN-05) | Defeat Maura while navigating candles lit in an alternating checkerboard. |
| DLC1-10 | The Broken Saints' Sanctuary | IG-ENEMY-24, IG-ENEMY-23, IG-ENEMY-16, IG-ENEMY-04 | **The Saint of Empty Stone** (IG-VILLAIN-06) | Hammer fractures narrow the sanctuary; stop petrification rites with automatic combat; final defeat. |

### DLC 2 — Court of Endless Night

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| DLC2-01 | The Crimson Ballroom | IG-ENEMY-25, IG-ENEMY-03, IG-ENEMY-16, IG-ENEMY-26 | **The Duchess of Crimson Steps** (IG-VILLAIN-07) | Dance lanes alternate with dueling fans; she retreats behind the court. |
| DLC2-02 | The Opera of Unfinished Arias | IG-ENEMY-25, IG-ENEMY-26, IG-ENEMY-12, IG-ENEMY-19 | **The Duchess's Encore** (IG-VILLAIN-07) | Fan sweeps follow staggered stage cues; Sabine flees before the curtain falls. |
| DLC2-03 | The Garden of Glass Roses | IG-ENEMY-26, IG-ENEMY-25, IG-ENEMY-10, IG-ENEMY-14 | **The Rose-Glass Hydra** (IG-MONSTER-03) | Three heads attack diverging lanes; glass shards mark repeat strikes. |
| DLC2-04 | The Rookery of Lost Messengers | IG-ENEMY-15, IG-ENEMY-25, IG-ENEMY-19, IG-ENEMY-26 | **The Rookery's Black Flock** (IG-ENEMY-15) | Champion raven commands staggered dive formations; timing is signaled by calls. Marked raven = Ravens. |
| DLC2-05 | The Vault of Untrue Reflections | IG-ENEMY-26, IG-ENEMY-25, IG-ENEMY-03, IG-ENEMY-16 | **Valcair's Reflection** (IG-VILLAIN-08) | Distinct doubles mirror delayed movement and cane arcs; only the real Valcair can retreat. |
| DLC2-06 | The Clock of Midnight Debt | IG-ENEMY-16, IG-ENEMY-26, IG-ENEMY-10, IG-ENEMY-25 | **Midnight's Clockwork Double** (IG-ENEMY-26) | Champion double attacks after each visible clock tick; at quarter turns sweep direction changes. |
| DLC2-07 | The Cellars of Bitter Wine | IG-ENEMY-25, IG-ENEMY-09, IG-ENEMY-18, IG-ENEMY-26 | **The Cellar's Blood Steward** (IG-ENEMY-25) | Elite strigoi releases slow radial blood waves while retainers close from the edges. |
| DLC2-08 | The Portrait Gallery of Forgotten Faces | IG-ENEMY-26, IG-ENEMY-01, IG-ENEMY-25, IG-ENEMY-16 | **The Sovereign's Portraits** (IG-VILLAIN-08) | Portrait fixtures create line attacks; a retreating Valcair changes which frames activate. |
| DLC2-09 | The Staircase of the Red Regent | IG-ENEMY-25, IG-ENEMY-16, IG-ENEMY-19, IG-ENEMY-26 | **The Red Regent's Coup** (IG-VILLAIN-07) | Sabine orders the guards to close alternate stairs; end her coup in the final confrontation. |
| DLC2-10 | The Last Masquerade | IG-ENEMY-25, IG-ENEMY-26, IG-ENEMY-16, IG-ENEMY-03 | **The Unmasked Sovereign** (IG-VILLAIN-08) | Mirror doubles close in, then unmasking changes rhythm and cane attack geometry; final defeat. |

### DLC 3 — Forest of Hollow Saints

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| DLC3-01 | The Grove That Whispers Names | IG-ENEMY-27, IG-ENEMY-14, IG-ENEMY-15, IG-ENEMY-28 | **The Whispering Grove** (IG-VILLAIN-09) | Roots isolate clusters; Virel withdraws into the thicket as the tablets are recovered. |
| DLC3-02 | The Thorn Cottage Labyrinth | IG-ENEMY-27, IG-ENEMY-28, IG-ENEMY-14, IG-ENEMY-22 | **The Witch of Thousand Thorns** (IG-VILLAIN-09) | Cottage lanes fill with thorn growth and goblin ambushes; Virel escapes. |
| DLC3-03 | The Fields of Midnight Moths | IG-ENEMY-12, IG-ENEMY-15, IG-ENEMY-27, IG-ENEMY-28 | **The Midnight Moth Cloud** (IG-ENEMY-12) | A champion flock sweeps in patterned rings around marked flowers, leaving staggered gaps. Marked pale moth = Moths. |
| DLC3-04 | The Cursed Orchard of Ash | IG-ENEMY-28, IG-ENEMY-27, IG-ENEMY-11, IG-ENEMY-10 | **The Orchard's Mycelial Heart** (IG-MONSTER-04) | Cap bursts travel along orchard rows; new spore patches alter safe paths. |
| DLC3-05 | The Wolfwood of the Last Hunt | IG-ENEMY-13, IG-ENEMY-15, IG-ENEMY-27, IG-ENEMY-22 | **The Hollow Stag King's Hunt** (IG-VILLAIN-10) | Wolf flanks follow a spear charge; Hadran withdraws to the sanctuary. Marked beast = Wolves. |
| DLC3-06 | The Fungal Crypt Beneath the Roots | IG-ENEMY-28, IG-ENEMY-27, IG-ENEMY-14, IG-ENEMY-10 | **The Mycelial Titan** (IG-MONSTER-04) | Expanding spore waves alternate with marked falling shelf caps; destroy the central fungal heart. |
| DLC3-07 | The Flooded Grove of Rainbells | IG-ENEMY-18, IG-ENEMY-17, IG-ENEMY-27, IG-ENEMY-28 | **The Rainbell Root Chief** (IG-ENEMY-27) | Champion goblin directs emerging roots on alternating stepping stones; avoid splash cones. |
| DLC3-08 | The Maze of Singing Thorns | IG-ENEMY-27, IG-ENEMY-14, IG-ENEMY-28, IG-ENEMY-13 | **Virel's Singing Maze** (IG-VILLAIN-09) | Thorn arches open and close to a chant; final defeat ends the Briar Pact rites. |
| DLC3-09 | The Charred Willow Pact | IG-ENEMY-20, IG-ENEMY-27, IG-ENEMY-13, IG-ENEMY-28 | **The Charred Hunt** (IG-VILLAIN-10) | Hadran sends charging wolves around burning roots and retreats to his sanctuary. |
| DLC3-10 | The Sanctuary of the Hollow Saint | IG-ENEMY-27, IG-ENEMY-28, IG-ENEMY-13, IG-ENEMY-15 | **The Hollow Stag King's Last Hunt** (IG-VILLAIN-10) | Spear sweeps and pack crossings converge, then an enraged solitary phase; final defeat. |

### DLC 4 — Throne of Ashes

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| DLC4-01 | The Caravan of Forgotten Embers | IG-ENEMY-29, IG-ENEMY-22, IG-ENEMY-20, IG-ENEMY-21 | **The Herald's Ember Caravan** (IG-VILLAIN-11) | Fissures cut caravan lanes, leaving moving safe pockets; Kharvez withdraws. |
| DLC4-02 | The Kiln That Swallows Souls | IG-ENEMY-30, IG-ENEMY-20, IG-ENEMY-29, IG-ENEMY-21 | **The Kiln's Brass Warden** (IG-ENEMY-30) | Champion machine vents sweeping cones and redirects them by turning its chimney. |
| DLC4-03 | The Buried Spindle Altar | IG-ENEMY-29, IG-ENEMY-05, IG-ENEMY-30, IG-ENEMY-20 | **The Buried Rift Spindle** (IG-VILLAIN-11) | Branching cracks rotate around the spindle; Kharvez flees. |
| DLC4-04 | The Glass Plains of Scorched Noon | IG-ENEMY-10, IG-ENEMY-29, IG-ENEMY-30, IG-ENEMY-20 | **The Scorched Glass Brood** (IG-ENEMY-29) | Champion scorpion uses a tail fan; scattered brood crosses in marked lanes. Marked glass beetle = Corpse beetles with glass material; no new model. |
| DLC4-05 | The Cathedral of the Shattered Sun | IG-ENEMY-05, IG-ENEMY-20, IG-ENEMY-21, IG-ENEMY-30 | **The Empress's Shattered Sun** (IG-VILLAIN-12) | Chain flail casts circular sweeps across sanctuary tiles; Azratha retreats. |
| DLC4-06 | The Infernal Forge of Nine Chains | IG-ENEMY-30, IG-ENEMY-21, IG-ENEMY-29, IG-ENEMY-20 | **The Chain-Furnace Giant** (IG-MONSTER-05) | Chains alternately cross forge aisles; furnace vents create expanding cones. |
| DLC4-07 | The Last Oasis Before Hell | IG-ENEMY-29, IG-ENEMY-18, IG-ENEMY-30, IG-ENEMY-20 | **The Oasis Furnace** (IG-ENEMY-30) | Champion machine sends steam cones toward pool edges, with clear pauses between. |
| DLC4-08 | The Riftway of Glowing Fissures | IG-ENEMY-20, IG-ENEMY-29, IG-ENEMY-30, IG-ENEMY-21 | **The Rift-Mawed Herald** (IG-VILLAIN-11) | Branching fissures alternate with quadrant sweeps; seal the Herald's last breach by defeating him. |
| DLC4-09 | The Palace of the Black Furnace | IG-ENEMY-30, IG-ENEMY-21, IG-ENEMY-20, IG-ENEMY-29 | **The Black Furnace Siege** (IG-MONSTER-05) | Reforged giant slams chains through different throne approaches; break its new core. |
| DLC4-10 | The Infernal Crown's Descent | IG-ENEMY-30, IG-ENEMY-21, IG-ENEMY-20, IG-ENEMY-05 | **The Crown Beneath the Flames** (IG-VILLAIN-12) | Azratha changes flail range and commands automaton formations; final defeat. |

### DLC 5 — The Abyss Beyond the Veil

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| DLC5-01 | The Drowned Observatory | IG-ENEMY-32, IG-ENEMY-17, IG-ENEMY-18, IG-ENEMY-31 | **The Astral Nautilus** (IG-MONSTER-06) | Tentacle rakes and shell spirals alternate across flooded aisles. |
| DLC5-02 | The Archive Beneath Blackwater | IG-ENEMY-01, IG-ENEMY-32, IG-ENEMY-17, IG-ENEMY-31 | **The Librarian of the Deep** (IG-VILLAIN-13) | Ink glyphs become currents, then a retreat through a flooded shelf. |
| DLC5-03 | The Shipwreck Theater | IG-ENEMY-17, IG-ENEMY-18, IG-ENEMY-31, IG-ENEMY-32 | **The Wrecked Captain** (IG-ENEMY-17) | Champion sailor directs flood sheets across wooden stage planks in counterpoint. |
| DLC5-04 | The Mirror Lagoon of Unremembered Dreams | IG-ENEMY-01, IG-ENEMY-32, IG-ENEMY-07, IG-ENEMY-31 | **Othrys's Dream Projection** (IG-VILLAIN-14) | Rotating astrolabe attack uses marked reflected lanes; projection dissipates. Marked mirror spirit = Wisps with a shared reflection effect. |
| DLC5-05 | The Vault of Mother-of-Pearl | IG-ENEMY-31, IG-ENEMY-18, IG-ENEMY-17, IG-ENEMY-32 | **The Mother-of-Pearl Sentinel** (IG-ENEMY-31) | Champion guardian blocks lanes with shield claw, then marks sweeping club arcs. |
| DLC5-06 | The Drowned Garden of Glass Anemones | IG-ENEMY-31, IG-ENEMY-18, IG-ENEMY-32, IG-ENEMY-07 | **The Anemone Reef Nautilus** (IG-MONSTER-06) | Shell rotates to spit radial currents; defeat a separately bound nautilus in the reef. |
| DLC5-07 | The Starweb Caverns | IG-ENEMY-14, IG-ENEMY-32, IG-ENEMY-31, IG-ENEMY-07 | **The Starweb Brood** (IG-ENEMY-14) | Champion eight-legged spider lays glowing intersecting web strips, then drops from a marked point. Marked star spider = Spiders with a shared star effect. |
| DLC5-08 | The Hall of the Unmoored | IG-ENEMY-32, IG-ENEMY-01, IG-ENEMY-07, IG-ENEMY-31 | **The Unmoored Oracle** (IG-VILLAIN-14) | Map rays follow an announced rotation through disconnected space; projection fades. |
| DLC5-09 | The Observatory of Impossible Stars | IG-ENEMY-32, IG-ENEMY-31, IG-ENEMY-01, IG-ENEMY-17 | **The Archivist's Last Equation** (IG-VILLAIN-13) | Glyph currents reverse and overlap; final defeat ends Neral's experiments. |
| DLC5-10 | Beyond the Veil of Midnight | IG-ENEMY-31, IG-ENEMY-32, IG-ENEMY-17, IG-ENEMY-07 | **The Sovereign Beyond the Veil** (IG-VILLAIN-14) | Physical oracle rotates intersecting star-map lanes and deploys eyes; final defeat. |

### DLC 6 — The Wyrmking’s Last Flight

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| DLC6-01 | The Cliff of First Wings | IG-ENEMY-33, IG-ENEMY-34, IG-ENEMY-15, IG-ENEMY-19 | **The Egg Thief** (IG-VILLAIN-15) | Olt's tether traps surround nests; rescue remains possible through marked gaps; Olt retreats. |
| DLC6-02 | The Brass Molting House | IG-ENEMY-34, IG-ENEMY-33, IG-ENEMY-10, IG-ENEMY-21 | **Grand Flayer Olt** (IG-VILLAIN-15) | Poleaxe lunges alternate with tether sweeps; Olt escapes the molting house. |
| DLC6-03 | A Glacier Full of Fire | IG-ENEMY-33, IG-ENEMY-20, IG-ENEMY-34, IG-ENEMY-07 | **The Glacial Wyvern** (IG-ENEMY-33) | Champion wyvern alternates breath with steam from ice cracks; ground shadow marks flight path. |
| DLC6-04 | The Sky Whalers’ Graveyard | IG-ENEMY-34, IG-ENEMY-15, IG-ENEMY-17, IG-ENEMY-33 | **The Sky Whaler Captain** (IG-ENEMY-34) | Champion hunter marks lanes with tether salvos then opens a safe quarter. |
| DLC6-05 | The Choir of Glass Peaks | IG-ENEMY-33, IG-ENEMY-34, IG-ENEMY-04, IG-ENEMY-12 | **The Glass Peak Wyvern** (IG-ENEMY-33) | Champion wyvern screeches before ricochet lines along crystal spires. |
| DLC6-06 | The Orchard of Thunder | IG-ENEMY-33, IG-ENEMY-34, IG-ENEMY-07, IG-ENEMY-18 | **The Wyrmking's Thunder Shadow** (IG-MONSTER-07) | Spectral manifestation signals ground sweeps through copper trees; fades after rite breaks. |
| DLC6-07 | The Salt Sea Aflame | IG-ENEMY-33, IG-ENEMY-34, IG-ENEMY-20, IG-ENEMY-18 | **The Salt Sea Huntmaster** (IG-ENEMY-34) | Champion hunter throws staggered tethers while burning oil lanes advance. |
| DLC6-08 | The Mint of Hungry Kings | IG-ENEMY-34, IG-ENEMY-16, IG-ENEMY-33, IG-ENEMY-10 | **The Collector's Last Bargain** (IG-VILLAIN-15) | Trap patterns alternate around coin presses; final defeat frees Olt's captives. |
| DLC6-09 | The Parliament of Bones | IG-ENEMY-06, IG-ENEMY-34, IG-ENEMY-33, IG-ENEMY-16 | **The Wyrmking's Bone Echo** (IG-MONSTER-07) | Skeletal projection sweeps rib vaults, then fades as the crown beacon reawakens. |
| DLC6-10 | Where the Sun Was Eaten | IG-ENEMY-33, IG-ENEMY-34, IG-ENEMY-20, IG-ENEMY-21 | **The Hollow Wyrmking** (IG-MONSTER-07) | True dragon alternates ground and flight phases; awaken and break its external control binding. |

### DLC 7 — The Onyx Matriarchy

| ID | Level | Regular enemies | Climax / shared asset | Encounter |
|---|---|---|---|---|
| DLC7-01 | The Stairs That Drink the Moon | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-14, IG-ENEMY-16 | **The Stairkeeper** (IG-ENEMY-35) | Champion assassin blinks to marked landings and sweeps the stair lanes. |
| DLC7-02 | The Indigo Silk Exchange | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-22, IG-ENEMY-14 | **The Matriarch's Silk Exchange** (IG-VILLAIN-16) | Sythra weaves lattices around looms; she withdraws behind masked agents. |
| DLC7-03 | The Reservoir of Names | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-07, IG-ENEMY-18 | **The Namekeeper** (IG-ENEMY-36) | Champion spellbinder closes gaps with rotating silk lattices; destroy the name tablet wards. |
| DLC7-04 | Opera of the Poisoned Kiss | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-19, IG-ENEMY-12 | **The Poisoned Opera** (IG-VILLAIN-16) | Silk lines use stage cues and cross balconies; Sythra escapes. |
| DLC7-05 | The Pale Root Warrens | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-08, IG-ENEMY-14 | **The Walking Orchard** (IG-MONSTER-08) | Root stamp lanes and falling pods alternate through warrens. |
| DLC7-06 | The House of Unlit Mirrors | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-01, IG-ENEMY-16 | **Lady Otherhand's Mirror Knight** (IG-ENEMY-16) | Champion possessed armor replays its own delayed lunges while lacquer frames rotate; reflection effect only. |
| DLC7-07 | The Gallows of White Silk | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-06, IG-ENEMY-14 | **The Matriarch's Gallows** (IG-VILLAIN-16) | Silk wards narrow rescue routes; Sythra retreats after the duelist is freed. |
| DLC7-08 | The City Beneath the City | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-16, IG-ENEMY-04 | **The Inverted City Assassin** (IG-ENEMY-35) | Champion assassin marks lift entrances, then blinks through predictable lanes. |
| DLC7-09 | The War of Seven Veils | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-19, IG-ENEMY-22 | **The War of Seven Veils** (IG-VILLAIN-16) | Sythra directs assassins through seven rotating banners and withdraws to the throne. |
| DLC7-10 | The Throne Without a Shadow | IG-ENEMY-35, IG-ENEMY-36, IG-ENEMY-04, IG-ENEMY-16 | **The First Matriarch** (IG-VILLAIN-16) | Sythra alternates poison estoc attacks and silk lattices; final defeat ends her reign. |

## Existing-art reconciliation

For each received image, record filename, readable prior title/ID, proposed new ID, disposition (selected / alternate / rejected / unmatched), and owner approval. Only one approved reference per target. Do not silently approve a previous concept solely because its title appears here, delete art, or generate replacements. Prior queue IDs are retained in Git history and the stage CSV for recognition; new shared asset IDs are the production identifiers. No bulk rendering until reconciliation.
