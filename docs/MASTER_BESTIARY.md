# Infernal Gothic — Master Bestiary

**232 creature concept entries: 152 native enemy families and 80 unique end-of-level bosses across all 80 stages.** One searchable production reference. Every existing native family and boss name from [Level Catalog](LEVEL_CATALOG.md) is retained. This document consolidates the established stage roster and adds **proposed render briefs and encounter cues**; the owner approves visual designs and final mechanics. It does not claim finished models or new game code.

[Download / filter the complete CSV rendering queue](MASTER_BESTIARY_RENDER_QUEUE.csv) · [Level-specific environment kits](environment-render-kits/README.md) · [Boss, mission and companion rules](BOSSES_MISSIONS_COMPANIONS.md).

## Art and production standards

- Each creature concept should be a full painterly AAA-quality dark gothic game reference sheet: **exact name and stable ID**, inset head or face detail, matching full-body front, side and back orthographic views, plus a small overhead silhouette study. Same anatomy, palette, gear and materials in every view; neutral background; avoid generic cartoon or flat line art.
- Tiny swarms (insects, bats, spores, wisps and other small creatures) use raster sprites as planned. Render clean silhouettes and transparent-background overhead variants for separate sprite production. Larger creatures and unique bosses are full 3D models; use performant alpha-channel effects separately for ghosts, energy, halos, sigils, fire and lightning.
- Keep the distinct architectural and material palettes of each stage. Native enemy design should echo that palette while never disappearing into scenery. A large boss uses recognizable silhouette, separate rigging/animation references and a distinct phase change.
- Source only owner-provided or explicitly approved artwork. Render queue is text-only. No automatic art generation, substitution, or external protected designs. Store approved render/model references under their stable IDs in the asset manifest.
- Attack patterns below are concepts only. All combat is automatic; skill is movement and positioning, with attack windups and danger zones readable in both portrait and landscape. No giant overlay, manual aim, fighting controls or unavoidable attacks.
- Tags: **Swarm** = lightweight many-instance threat; **Pursuer** = standard close threat; **Charger** = telegraphed rush; **Homing** = drifting/reorienting pursuit; **Caster** = anticipated ranged or area threat; **Bruiser** = heavier close enemy; **Elite** = uncommon stronger specialized enemy; **Boss** = designed final encounter. Enemy spawn timing, health, damage and balance remain playtest decisions.
- Existing broad creature groups (e.g. water and fire spirits, elite infernal monsters) remain grouped as concept families, with explicit visual variants when necessary. No new canonical monster names have been imposed.

## Quick stage index
Use browser Find to search a creature name, level, ID or boss.

| Stage ID | Level | Native creature families | Final boss |
|---|---|---|---|
| BASE-01 | [The Library of the Damned](#stage-base-01) | Ghost librarians, Bookworms, Silhouette bats | **The Thousand-Page Abbot** |
| BASE-02 | [Cathedral of the Black Sun](#stage-base-02) | Animated gargoyles, Corrupted choir, Bell wraiths | **The Eclipse Archon** |
| BASE-03 | [The Weeping Catacombs](#stage-base-03) | Skeletal swarms, Wisps, Crawling revenants | **The Ossuary Colossus** |
| BASE-04 | [The Garden of Unquiet Graves](#stage-base-04) | Grave rats, Corpse beetles, Shambling dead | **The Mourning Yew** |
| BASE-05 | [The Crimson Abbey](#stage-base-05) | Fallen monks, Moth swarms, Blood spectres | **The Crimson Prior** |
| BASE-06 | [The Forest of Hollow Saints](#stage-base-06) | Wolves, Spiders, Fungal spirits | **The Saint of Roots** |
| BASE-07 | [The Castle of a Thousand Widows](#stage-base-07) | Possessed armor, Veil phantoms, Bats | **The Widow-Regent** |
| BASE-08 | [The Blackwater Sepulcher](#stage-base-08) | Drowned dead, Eels, Water wisps | **The Wrecked Hierophant** |
| BASE-09 | [The Ashen Pilgrimage](#stage-base-09) | Ash sprites, Cinder wolves, Fire cultists | **The Ember Pilgrim** |
| BASE-10 | [The Throne of Ashes](#stage-base-10) | Ember demons, Beetle swarms, Infernal guards | **The Ash-Crowned Tyrant** |
| DLC1-01 | [The Choir of Cinders](#stage-dlc1-01) | Singing ghosts, Cinder moths | **The Nine-Throated Cantor** |
| DLC1-02 | [The Chapel of Severed Halos](#stage-dlc1-02) | Broken wing spirits, Animated icons | **The Haloless Seraph** |
| DLC1-03 | [The Basilica of Silent Bells](#stage-dlc1-03) | Bell wraiths, Iron sentinels | **The Bell-Tower Titan** |
| DLC1-04 | [The Cloister Where Shadows Pray](#stage-dlc1-04) | Cloister wolves, Hooded spirits | **The Cloister Wolf Patriarch** |
| DLC1-05 | [The Crypt of the Nameless Martyrs](#stage-dlc1-05) | Bone swarms, Shroud ghosts | **The Procession of One** |
| DLC1-06 | [The Reliquary of Splintered Icons](#stage-dlc1-06) | Animate relics, Ceramic familiars | **The Shattered Icon** |
| DLC1-07 | [The Stained-Glass Labyrinth](#stage-dlc1-07) | Glass fragments, Colored apparitions | **The Rose-Window Serpent** |
| DLC1-08 | [The Abandoned Brewer's Hymn](#stage-dlc1-08) | Yeast-like swarms, Possessed casks | **The Cask-Bound Behemoth** |
| DLC1-09 | [The Convent of the Last Candle](#stage-dlc1-09) | Candle spirits, Ash-crawlers | **The Last Candle Matron** |
| DLC1-10 | [The Broken Saints' Sanctuary](#stage-dlc1-10) | Elite guardian statues, Holy horrors | **The Saint of Empty Stone** |
| DLC2-01 | [The Crimson Ballroom](#stage-dlc2-01) | Vampire court phantoms, Bats | **The Duchess of Crimson Steps** |
| DLC2-02 | [The Opera of Unfinished Arias](#stage-dlc2-02) | Spectral singers, Mask familiars | **The Throatless Prima Donna** |
| DLC2-03 | [The Garden of Glass Roses](#stage-dlc2-03) | Glass roses, Thorn spirits | **The Rose-Glass Hydra** |
| DLC2-04 | [The Rookery of Lost Messengers](#stage-dlc2-04) | Raven swarms, Cursed birds | **The Iron-Winged Rook** |
| DLC2-05 | [The Vault of Untrue Reflections](#stage-dlc2-05) | Mirror doubles, Glass apparitions | **The Reflection Without a Face** |
| DLC2-06 | [The Clock of Midnight Debt](#stage-dlc2-06) | Mechanical ticks, Animated watches | **The Thirteenth Clockmaster** |
| DLC2-07 | [The Cellars of Bitter Wine](#stage-dlc2-07) | Blood leeches, Cellar familiars | **The Blood-Cask Horror** |
| DLC2-08 | [The Portrait Gallery of Forgotten Faces](#stage-dlc2-08) | Portrait spirits, Paint wisps | **The Living Portrait Monarch** |
| DLC2-09 | [The Staircase of the Red Regent](#stage-dlc2-09) | Court guards, Regal shades | **The Regent of the Empty Throne** |
| DLC2-10 | [The Last Masquerade](#stage-dlc2-10) | Mask spirits, Elite court nobles | **The Unmasked Sovereign** |
| DLC3-01 | [The Grove That Whispers Names](#stage-dlc3-01) | Leaf spirits, Insects, Tree wraiths | **The Whispering Oak** |
| DLC3-02 | [The Thorn Cottage Labyrinth](#stage-dlc3-02) | Thorn witches, Spiderlings | **The Witch of Thousand Thorns** |
| DLC3-03 | [The Fields of Midnight Moths](#stage-dlc3-03) | Moth swarms, Glow beetles | **The Moonwing Colossus** |
| DLC3-04 | [The Cursed Orchard of Ash](#stage-dlc3-04) | Ash sprites, Rotten-fruit monsters | **The Orchard Heart** |
| DLC3-05 | [The Wolfwood of the Last Hunt](#stage-dlc3-05) | Wolves, Feral spirits, Ravens | **The Hollow Stag King** |
| DLC3-06 | [The Fungal Crypt Beneath the Roots](#stage-dlc3-06) | Fungal swarms, Walking mushrooms | **The Mycelial Titan** |
| DLC3-07 | [The Flooded Grove of Rainbells](#stage-dlc3-07) | Marsh creatures, Rain wisps | **The Rainbell Serpent** |
| DLC3-08 | [The Maze of Singing Thorns](#stage-dlc3-08) | Vine spirits, Poisonous insects | **The Briar Cantor** |
| DLC3-09 | [The Charred Willow Pact](#stage-dlc3-09) | Cinder fae, Ash moths, Cursed beasts | **The Burning Willow Warden** |
| DLC3-10 | [The Sanctuary of the Hollow Saint](#stage-dlc3-10) | Forest guardian elites, Glowing spirits | **The Verdant Nightmare** |
| DLC4-01 | [The Caravan of Forgotten Embers](#stage-dlc4-01) | Sand sprites, Ash wolves | **The Ember Caravan Leviathan** |
| DLC4-02 | [The Kiln That Swallows Souls](#stage-dlc4-02) | Animated slag, Fire gobbets | **The Kiln-Eater** |
| DLC4-03 | [The Buried Spindle Altar](#stage-dlc4-03) | Sand spirits, Thread horrors | **The Spindle Serpent** |
| DLC4-04 | [The Glass Plains of Scorched Noon](#stage-dlc4-04) | Glass beetles, Heat apparitions | **The Prism-Fanged Colossus** |
| DLC4-05 | [The Cathedral of the Shattered Sun](#stage-dlc4-05) | Sun phantoms, Demonic choir | **The Solar Ossuary** |
| DLC4-06 | [The Infernal Forge of Nine Chains](#stage-dlc4-06) | Cinder automatons, Forge spirits | **The Chain-Furnace Giant** |
| DLC4-07 | [The Last Oasis Before Hell](#stage-dlc4-07) | Water and fire spirits, Dusk scorpions | **The Mirage Leviathan** |
| DLC4-08 | [The Riftway of Glowing Fissures](#stage-dlc4-08) | Rift wisps, Small infernal creatures | **The Rift-Mawed Herald** |
| DLC4-09 | [The Palace of the Black Furnace](#stage-dlc4-09) | Furnace sentinels, Charred revenants | **The Living Furnace** |
| DLC4-10 | [The Infernal Crown's Descent](#stage-dlc4-10) | Elite infernal monsters | **The Crown Beneath the Flames** |
| DLC5-01 | [The Drowned Observatory](#stage-dlc5-01) | Jelly spirits, Spectral fish | **The Astral Nautilus** |
| DLC5-02 | [The Archive Beneath Blackwater](#stage-dlc5-02) | Ink wraiths, Drowned librarians | **The Librarian of the Deep** |
| DLC5-03 | [The Shipwreck Theater](#stage-dlc5-03) | Ghost sailors, Floating masks | **The Wrecked Maestro** |
| DLC5-04 | [The Mirror Lagoon of Unremembered Dreams](#stage-dlc5-04) | Reflections, Jelly swarms | **The Dream Without a Dreamer** |
| DLC5-05 | [The Vault of Mother-of-Pearl](#stage-dlc5-05) | Coral guardians, Shell spirits | **The Pearl Colossus** |
| DLC5-06 | [The Drowned Garden of Glass Anemones](#stage-dlc5-06) | Anemone beasts, Spore swarms | **The Cathedral Anemone** |
| DLC5-07 | [The Starweb Caverns](#stage-dlc5-07) | Spectral spiders, Crawling astral shapes | **The Astral Widowmother** |
| DLC5-08 | [The Hall of the Unmoored](#stage-dlc5-08) | Shadow spirits, Drifting eyes | **The Unmoored Watcher** |
| DLC5-09 | [The Observatory of Impossible Stars](#stage-dlc5-09) | Eldritch eyes, Star swarms | **The Eye Outside the Sky** |
| DLC5-10 | [Beyond the Veil of Midnight](#stage-dlc5-10) | Strange eldritch elites, Abyssal spirits | **The Sovereign Beyond the Veil** |
| DLC6-01 | [The Cliff of First Wings](#stage-dlc6-01) | Kite eels | **The Egg Thief** |
| DLC6-02 | [The Brass Molting House](#stage-dlc6-02) | Acid mites | **Grand Flayer Olt** |
| DLC6-03 | [A Glacier Full of Fire](#stage-dlc6-03) | Steam wraiths | **The Furnace Below** |
| DLC6-04 | [The Sky Whalers’ Graveyard](#stage-dlc6-04) | Hook gulls | **Commodore Nine Harpoons** |
| DLC6-05 | [The Choir of Glass Peaks](#stage-dlc6-05) | Crystal moths | **Mother Resonance** |
| DLC6-06 | [The Orchard of Thunder](#stage-dlc6-06) | Ball lightning sprites | **Old Forked Sky** |
| DLC6-07 | [The Salt Sea Aflame](#stage-dlc6-07) | Brine serpents | **Admiral Blackfin** |
| DLC6-08 | [The Mint of Hungry Kings](#stage-dlc6-08) | Gilt mimics | **The Collector of Teeth** |
| DLC6-09 | [The Parliament of Bones](#stage-dlc6-09) | Marrow knights | **Speaker of Extinct Houses** |
| DLC6-10 | [Where the Sun Was Eaten](#stage-dlc6-10) | Sunless wyverns | **The Hollow Wyrmking** |
| DLC7-01 | [The Stairs That Drink the Moon](#stage-dlc7-01) | Blind cave rays | **The Stairkeeper** |
| DLC7-02 | [The Indigo Silk Exchange](#stage-dlc7-02) | Thread thieves | **The Unraveller** |
| DLC7-03 | [The Reservoir of Names](#stage-dlc7-03) | Ink leeches | **The Forgetful Queen** |
| DLC7-04 | [Opera of the Poisoned Kiss](#stage-dlc7-04) | Masked understudies | **The Last Soprano** |
| DLC7-05 | [The Pale Root Warrens](#stage-dlc7-05) | Burrowing mantises | **The Walking Orchard** |
| DLC7-06 | [The House of Unlit Mirrors](#stage-dlc7-06) | Reflection doubles | **Lady Otherhand** |
| DLC7-07 | [The Gallows of White Silk](#stage-dlc7-07) | Noose phantoms | **The Mercy Widow** |
| DLC7-08 | [The City Beneath the City](#stage-dlc7-08) | Ceiling hunters | **The Upside-Down Duke** |
| DLC7-09 | [The War of Seven Veils](#stage-dlc7-09) | House assassins | **The Seventh Sister** |
| DLC7-10 | [The Throne Without a Shadow](#stage-dlc7-10) | Crown revenants | **The First Matriarch** |

## Detailed render catalog
## Base game — Infernal Gothic

<a id="stage-base-01"></a>
### BASE-01 — The Library of the Damned

**Stage style:** Dark walnut, veined black marble, brass lamps, ornate shelves, recurring reading nooks, tall halls and candlelit aisles.  
**Existing native families:** Ghost librarians, bookworms, silhouette bats.  
**Mission reference:** Recover a lost illuminated manuscript from a hidden alcove

#### IG-BEAST-BASE-01-01 — Ghost librarians
- **Role / representation:** Caster; 3D with alpha edges.
- **Render brief:** Translucent scholars in torn walnut-brown robes, brass spectacles, floating ledger and spectral ink tendrils.
- **Animation / attack behavior:** Launch a slow arc of loose pages; book opens before the cast.

#### IG-BEAST-BASE-01-02 — Bookworms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Pale segmented paper-eating worms, ink-stained jaws and curled paper fragments on their backs.
- **Animation / attack behavior:** Rush in narrow wriggling lines.

#### IG-BEAST-BASE-01-03 — Silhouette bats
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Black ragged wings, small amber eyes, angular paperlike wing silhouettes.
- **Animation / attack behavior:** Sweep in flocks with brief turns.

#### IG-BOSS-BASE-01 — The Thousand-Page Abbot (final boss)
- **Canonical identity:** towering spectral librarian wielding floating tomes.
- **Render brief:** Towering translucent librarian in charred ecclesiastical robes with a crown of brass book clasps and orbiting tomes.
- **Encounter / telegraph:** Books open and cast moving page lanes; retreat from glowing shelf-shaped warnings..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-02"></a>
### BASE-02 — Cathedral of the Black Sun

**Stage style:** Ivory limestone and crimson stained glass, vaulted arches, black-gold inlays, candles, statues.  
**Existing native families:** Animated gargoyles, corrupted choir, bell wraiths.  
**Mission reference:** —

#### IG-BEAST-BASE-02-01 — Animated gargoyles
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Weathered ivory limestone gargoyles, chipped wings, stained-glass ruby flecks in their cracked stone.
- **Animation / attack behavior:** Crouch before a heavy leap.

#### IG-BEAST-BASE-02-02 — Corrupted choir
- **Role / representation:** Caster; 3D.
- **Render brief:** Pale robed choristers with black mouths and shattered golden hymnbooks.
- **Animation / attack behavior:** Sing a narrow sound cone signaled by a visible pulse.

#### IG-BEAST-BASE-02-03 — Bell wraiths
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Slender hooded phantoms inside transparent bronze bells, swinging silent clappers.
- **Animation / attack behavior:** Drift then emit a circular ripple.

#### IG-BOSS-BASE-02 — The Eclipse Archon (final boss)
- **Canonical identity:** fallen angel framed by black halo.
- **Render brief:** Fallen angel with a black solar disk, torn alabaster wings, red glass fragments and black-gold vestments.
- **Encounter / telegraph:** A black halo divides the floor into rising wedges; leave readable safe gaps..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-03"></a>
### BASE-03 — The Weeping Catacombs

**Stage style:** Wet limestone, blackened mortar, puddles, engraved burial slabs, broken coffins, recessed tombs.  
**Existing native families:** Skeletal swarms, wisps, crawling revenants.  
**Mission reference:** Locate the missing ossuary key

#### IG-BEAST-BASE-03-01 — Skeletal swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small ivory bone figures, rusted burial pins and damp cracked skulls.
- **Animation / attack behavior:** Surge along tomb aisles.

#### IG-BEAST-BASE-03-02 — Wisps
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Cold blue pinpoints trailing pale vapor over wet limestone.
- **Animation / attack behavior:** Drift around tombs then converge.

#### IG-BEAST-BASE-03-03 — Crawling revenants
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Gray shrouded dead with long mud-darkened fingers and low crawling silhouettes.
- **Animation / attack behavior:** Creep in from floor edges and lunge after a pause.

#### IG-BOSS-BASE-03 — The Ossuary Colossus (final boss)
- **Canonical identity:** towering amalgam of bones.
- **Render brief:** Towering composite of stacked ribs and skulls with black mortar, bronze coffin nails and a crown of broken tomb slabs.
- **Encounter / telegraph:** Raise an arm before broad bone sweeps; ribs scatter into small pursuers..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-04"></a>
### BASE-04 — The Garden of Unquiet Graves

**Stage style:** Damp grass, mossy flagstone, iron fencing, tangled ivy, gravestones, fog.  
**Existing native families:** Grave rats, corpse beetles, shambling dead.  
**Mission reference:** Free a trapped caretaker

#### IG-BEAST-BASE-04-01 — Grave rats
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Mud-brown rats with torn ears, corpse-pale eyes and moss caught in their fur.
- **Animation / attack behavior:** Scurry around gravestones and crowd ankles.

#### IG-BEAST-BASE-04-02 — Corpse beetles
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Dark olive shells with ivory stripes and wet reflective wing cases.
- **Animation / attack behavior:** Fan outward in tiny packs.

#### IG-BEAST-BASE-04-03 — Shambling dead
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Decayed mourners in mud-stained burial coats and tangled ivy.
- **Animation / attack behavior:** Approach steadily with a slow reach.

#### IG-BOSS-BASE-04 — The Mourning Yew (final boss)
- **Canonical identity:** undead tree with gravestone armor.
- **Render brief:** Undead yew with gravestone plates embedded in bark, hanging mourning ribbons and a luminous hollow trunk.
- **Encounter / telegraph:** Roots rise beneath outlined floor patches; falling leaves announce the next sweep..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-05"></a>
### BASE-05 — The Crimson Abbey

**Stage style:** Warm red brick, onyx corridors, black wood, torn burgundy banners, braziers and illuminated crosses.  
**Existing native families:** Fallen monks, moth swarms, blood spectres.  
**Mission reference:** —

#### IG-BEAST-BASE-05-01 — Fallen monks
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Charred wool habits with torn red sashes, iron censers and pale faces.
- **Animation / attack behavior:** Advance with protective censer swings.

#### IG-BEAST-BASE-05-02 — Moth swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Russet-black moths with ember-colored markings.
- **Animation / attack behavior:** Flutter in widening rings.

#### IG-BEAST-BASE-05-03 — Blood spectres
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Burgundy translucent human forms with droplets drawing trails behind them.
- **Animation / attack behavior:** Thicken before releasing a short crescent.

#### IG-BOSS-BASE-05 — The Crimson Prior (final boss)
- **Canonical identity:** powerful shadow clergyman.
- **Render brief:** Shadow clergyman in lavish burgundy and black vestments with a blackened crosier and cracked garnet reliquary.
- **Encounter / telegraph:** Raises crosier before a crimson sigil pulses; shadow doubles flank him later..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-06"></a>
### BASE-06 — The Forest of Hollow Saints

**Stage style:** Dark leaf litter, roots, moss, skeletal trees, ruined shrines and moonlight shafts.  
**Existing native families:** Wolves, spiders, fungal spirits.  
**Mission reference:** Capture a marked wolf spirit through an approved proximity condition

#### IG-BEAST-BASE-06-01 — Wolves
- **Role / representation:** Charger; 3D.
- **Render brief:** Gray-black forest wolves, mossy shoulders and reflective pale eyes.
- **Animation / attack behavior:** Circle then crouch before short charges.

#### IG-BEAST-BASE-06-02 — Spiders
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Black woodland spiders with violet abdominal stripes and sharply readable eight-leg silhouettes.
- **Animation / attack behavior:** Scatter from roots and pursue.

#### IG-BEAST-BASE-06-03 — Fungal spirits
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Humanoid fungal wisps with luminous gills beneath muted green caps.
- **Animation / attack behavior:** Release slow visible spore clusters.

#### IG-BOSS-BASE-06 — The Saint of Roots (final boss)
- **Canonical identity:** towering rootbound knight.
- **Render brief:** Towering rootbound knight in weathered armor and bark, head shaped like a broken shrine.
- **Encounter / telegraph:** Windup exposes glowing roots, then a line of roots rises along the indicated path..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-07"></a>
### BASE-07 — The Castle of a Thousand Widows

**Stage style:** Polished dark marble, scarlet velvet, broken corridors, chandeliers, portraits, grand stair landings.  
**Existing native families:** Possessed armor, veil phantoms, bats.  
**Mission reference:** Release a hostage from a side chamber

#### IG-BEAST-BASE-07-01 — Possessed armor
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Hollow Gothic plate in dark steel, faded scarlet trim, floating helmet above the collar.
- **Animation / attack behavior:** Clanks forward and swings after torso turn.

#### IG-BEAST-BASE-07-02 — Veil phantoms
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Spectral widows in layered black veils, white gloved hands and trailing lace.
- **Animation / attack behavior:** Float diagonally through halls then converge on player.

#### IG-BEAST-BASE-07-03 — Bats
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Glossy black castle bats with crimson wing membranes.
- **Animation / attack behavior:** Rush beneath chandeliers in compact flocks.

#### IG-BOSS-BASE-07 — The Widow-Regent (final boss)
- **Canonical identity:** enormous aristocratic spectre.
- **Render brief:** Enormous aristocratic spectre in many layers of black lace, silver fan and trailing widow's gown.
- **Encounter / telegraph:** Fan opens before a broad veil sweep; chandeliers flicker as new shades enter..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-08"></a>
### BASE-08 — The Blackwater Sepulcher

**Stage style:** Flooded stone, cyan reflections, bronze grates, dripstone, half-submerged tombs, bridges.  
**Existing native families:** Drowned dead, eels, water wisps.  
**Mission reference:** Recover a drowned relic

#### IG-BEAST-BASE-08-01 — Drowned dead
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Sodden tomb inhabitants in ragged linen, turquoise skin and bronze funerary jewelry.
- **Animation / attack behavior:** Rise slowly from pools before shambling.

#### IG-BEAST-BASE-08-02 — Eels
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Long blue-black slick bodies, pale luminous fins.
- **Animation / attack behavior:** Slither in shallow water and curve into pursuit.

#### IG-BEAST-BASE-08-03 — Water wisps
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Cyan droplets with a ghostly face, rippling bright edges.
- **Animation / attack behavior:** Glide in arcs and bunch near wet stone.

#### IG-BOSS-BASE-08 — The Wrecked Hierophant (final boss)
- **Canonical identity:** drowned priest in coral-covered plate.
- **Render brief:** Enormous drowned priest in coral-covered plate and barnacled mitre, with a bent processional staff.
- **Encounter / telegraph:** Staff points before tidal lanes wash across the marked floor..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-09"></a>
### BASE-09 — The Ashen Pilgrimage

**Stage style:** Black soil, ash, broken waystones, scorched trees, abandoned pilgrim shelters and smoky lanterns.  
**Existing native families:** Ash sprites, cinder wolves, fire cultists.  
**Mission reference:** —

#### IG-BEAST-BASE-09-01 — Ash sprites
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Soot motes with glowing orange eyes and fluttering ash trails.
- **Animation / attack behavior:** Gather then swirl toward the player.

#### IG-BEAST-BASE-09-02 — Cinder wolves
- **Role / representation:** Charger; 3D.
- **Render brief:** Coal-black wolves with embers along their ribs and scorched paws.
- **Animation / attack behavior:** Briefly lower shoulders, then charge leaving a small fading ember track.

#### IG-BEAST-BASE-09-03 — Fire cultists
- **Role / representation:** Caster; 3D.
- **Render brief:** Burnt robes, bronze masks, smoky handheld braziers.
- **Animation / attack behavior:** Lift brazier before tossing a slow fire orb.

#### IG-BOSS-BASE-09 — The Ember Pilgrim (final boss)
- **Canonical identity:** gigantic flaming wanderer.
- **Render brief:** Giant flaming wanderer in scorched pilgrimage cloak, broken waystones chained across shoulders.
- **Encounter / telegraph:** Stomps glowing ash circles and sweeps his burning walking staff..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-base-10"></a>
### BASE-10 — The Throne of Ashes

**Stage style:** Obsidian slabs, glowing fissures, bronze chains, demonic columns, lava and regal broken walls.  
**Existing native families:** Ember demons, beetle swarms and infernal guards.  
**Mission reference:** Survive the final encounter

#### IG-BEAST-BASE-10-01 — Ember demons
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Lean horned infernal figures, dark basalt skin with orange fissures.
- **Animation / attack behavior:** Run in short bursts with a readable claw strike.

#### IG-BEAST-BASE-10-02 — Beetle swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Black chitin with bright molten seams and bronze-gold carapaces.
- **Animation / attack behavior:** Skitter in dense packs over obsidian.

#### IG-BEAST-BASE-10-03 — Infernal guards
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Large dark-red armored guardians, bronze chains and tall horned helmets.
- **Animation / attack behavior:** Brace then sweep heavy ceremonial weapons.

#### IG-BOSS-BASE-10 — The Ash-Crowned Tyrant (final boss)
- **Canonical identity:** massive horned monarch.
- **Render brief:** Massive horned monarch in broken obsidian regalia, molten crown and immense chain-linked cape.
- **Encounter / telegraph:** Crown flares before lava wedges; sweeping chain arcs leave deliberate escape corridors..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

## DLC 1 — Abbey of Broken Saints

<a id="stage-dlc1-01"></a>
### DLC1-01 — The Choir of Cinders

**Stage style:** Black choirstalls, burnt wood, ash layers, warped organs, muted gold light.  
**Existing native families:** Singing ghosts and cinder moths.  
**Mission reference:** Recover missing bells

#### IG-BEAST-DLC1-01-01 — Singing ghosts
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Smoke-gray choristers with scorched linen, cracked amber musical insignia and open spectral mouths.
- **Animation / attack behavior:** Compose into loose lines before voice-wave attacks.

#### IG-BEAST-DLC1-01-02 — Cinder moths
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Soot-black moths with ember-orange flecks and serrated wings.
- **Animation / attack behavior:** Break from burnt choirstalls in rotating flocks.

#### IG-BOSS-DLC1-01 — The Nine-Throated Cantor (final boss)
- **Render brief:** A towering cantor with nine distinct ghostly throats arranged beneath a soot-stained choir mantle, cracked organ pipes framing his back.
- **Encounter / telegraph:** One throat lights before each directional sound pulse; late phases overlap signals..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-02"></a>
### DLC1-02 — The Chapel of Severed Halos

**Stage style:** Cracked white marble, fallen halos, gray vaults and streams of pale light.  
**Existing native families:** Broken wing spirits, animated icons.  
**Mission reference:** —

#### IG-BEAST-DLC1-02-01 — Broken wing spirits
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Pale translucent angels with torn asymmetric feather wings and shattered halo shards.
- **Animation / attack behavior:** Stagger in flight then descend toward the player.

#### IG-BEAST-DLC1-02-02 — Animated icons
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Ivory and gold devotional panels animated as rigid silhouettes, chipped mosaic faces.
- **Animation / attack behavior:** Tilt before advancing like slow shields.

#### IG-BOSS-DLC1-02 — The Haloless Seraph (final boss)
- **Render brief:** Wingless marble seraph in torn white cloth with a floating fragmented ring and sharp stone shoulder spikes.
- **Encounter / telegraph:** Fragments orbit, pause and shoot along marked radial lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-03"></a>
### DLC1-03 — The Basilica of Silent Bells

**Stage style:** Tall dark vaults, bell platforms, cracked bronzework, spiral stair landings.  
**Existing native families:** Bell wraiths, iron sentinels.  
**Mission reference:** Locate the largest bell's striker

#### IG-BEAST-DLC1-03-01 — Bell wraiths
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Hollow phantom forms wrapped around ancient green bronze bells, faint faces in pendulum cavities.
- **Animation / attack behavior:** Swing clappers before expanding rings.

#### IG-BEAST-DLC1-03-02 — Iron sentinels
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Tall black iron wardens with bell-shaped helmets and heavy plated fists.
- **Animation / attack behavior:** Lean back before a heavy downward strike.

#### IG-BOSS-DLC1-03 — The Bell-Tower Titan (final boss)
- **Render brief:** Giant sentient bell tower constructed of dark masonry, bronze bells and rusted chain limbs.
- **Encounter / telegraph:** Each bell visibly swings prior to a distinct ring; tower legs announce a stomp..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-04"></a>
### DLC1-04 — The Cloister Where Shadows Pray

**Stage style:** Shadowed sandstone, ivy courtyards, cloister arcs, cold blue twilight.  
**Existing native families:** Cloister wolves, hooded spirits.  
**Mission reference:** Capture a marked spectral wolf

#### IG-BEAST-DLC1-04-01 — Cloister wolves
- **Role / representation:** Charger; 3D.
- **Render brief:** Silver-gray spectral wolves wearing torn monastery collar ribbons, icy blue paw glows.
- **Animation / attack behavior:** Form small hunting groups and lunge one at a time.

#### IG-BEAST-DLC1-04-02 — Hooded spirits
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Tall shadowed ascetics with stitched sandstone-colored habits and featureless veils.
- **Animation / attack behavior:** Process slowly before closing from angled paths.

#### IG-BOSS-DLC1-04 — The Cloister Wolf Patriarch (final boss)
- **Render brief:** Immense aged spectral wolf with ivy-grown stone shrine armor and a wreath of moonlit bells.
- **Encounter / telegraph:** Howls to summon pack lanes; pauses before each broad charge..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-05"></a>
### DLC1-05 — The Crypt of the Nameless Martyrs

**Stage style:** Ivory cryptstone, burial shrouds, rows of alcoves, cold lanterns.  
**Existing native families:** Bone swarms, shroud ghosts.  
**Mission reference:** Identify a memorial slab

#### IG-BEAST-DLC1-05-01 — Bone swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny ivory skulls and running finger-bone assemblies dusted with burial chalk.
- **Animation / attack behavior:** Form streams along crypt alcoves.

#### IG-BEAST-DLC1-05-02 — Shroud ghosts
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** White torn burial shrouds barely concealing skeletal faces, cold lamp light beneath cloth.
- **Animation / attack behavior:** Float outward then turn toward living characters.

#### IG-BOSS-DLC1-05 — The Procession of One (final boss)
- **Canonical identity:** fused revenant giant.
- **Render brief:** Fused revenant giant composed of many layered shrouds, mismatched skeletal hands and memorial plaques.
- **Encounter / telegraph:** Walks a slow funeral procession, spreading bone trails marked before emergence..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-06"></a>
### DLC1-06 — The Reliquary of Splintered Icons

**Stage style:** Brass-and-bone display cases, damaged statues, chipped tesserae.  
**Existing native families:** Animate relics, ceramic familiars.  
**Mission reference:** Recover a relic from a broken vault

#### IG-BEAST-DLC1-06-01 — Animate relics
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Gilded reliquary boxes with jointed brass limbs and bone-white inlaid figures.
- **Animation / attack behavior:** Lids open before a short snapping strike.

#### IG-BEAST-DLC1-06-02 — Ceramic familiars
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny glazed ceramic saints with spiderlike feet, chipped pale tesserae.
- **Animation / attack behavior:** Scuttle out of display cases.

#### IG-BOSS-DLC1-06 — The Shattered Icon (final boss)
- **Render brief:** Great animated mosaic icon, cracked medieval gold-leaf face and splintered stone wings.
- **Encounter / telegraph:** Reassembles pieces into marked barriers, then splinters into timed shard lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-07"></a>
### DLC1-07 — The Stained-Glass Labyrinth

**Stage style:** Jewel-colored reflected light, black stone, branching aisles and rose-window vistas.  
**Existing native families:** Glass fragments, colored apparitions.  
**Mission reference:** —

#### IG-BEAST-DLC1-07-01 — Glass fragments
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Sharp ruby, sapphire and emerald glass splinters with pale reflection edges.
- **Animation / attack behavior:** Flutter in fast jewel-colored schools.

#### IG-BEAST-DLC1-07-02 — Colored apparitions
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Translucent figures cut from panes, each with a distinct stained-glass contour.
- **Animation / attack behavior:** Brighten before releasing a colored beam.

#### IG-BOSS-DLC1-07 — The Rose-Window Serpent (final boss)
- **Render brief:** Long serpentine construct of jewel facets arranged around a giant rose-window head.
- **Encounter / telegraph:** Pattern rotates and briefly marks glass-colored paths before a sweeping pass..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-08"></a>
### DLC1-08 — The Abandoned Brewer's Hymn

**Stage style:** Rough wooden floors, barrels, dark copper vats, dim amber light.  
**Existing native families:** Yeast-like swarms, possessed casks.  
**Mission reference:** Free a brewer

#### IG-BEAST-DLC1-08-01 — Yeast-like swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Cream-brown bubbling clusters with translucent froth and copper reflections.
- **Animation / attack behavior:** Split into small drifts across wet planks.

#### IG-BEAST-DLC1-08-02 — Possessed casks
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Weathered wooden barrels with copper hoops, crooked lid teeth and jointed stave legs.
- **Animation / attack behavior:** Rock back then roll a short predictable distance.

#### IG-BOSS-DLC1-08 — The Cask-Bound Behemoth (final boss)
- **Render brief:** Huge cask-and-vat creature with dripping foam, split staves and a copper furnace belly.
- **Encounter / telegraph:** Swells with froth before releasing broad rolling hops and bubbling floor patches..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-09"></a>
### DLC1-09 — The Convent of the Last Candle

**Stage style:** Linen veils, austere stone, branching small cells, wax stains, gentle warm light.  
**Existing native families:** Candle spirits, ash-crawlers.  
**Mission reference:** Find the unlit lantern

#### IG-BEAST-DLC1-09-01 — Candle spirits
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small luminous flame-shaped ghosts with wax drips and soot-dark bases.
- **Animation / attack behavior:** Float around cells, then converge in small groups.

#### IG-BEAST-DLC1-09-02 — Ash-crawlers
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Low skeletal creatures under layers of melted ash-gray wax with long searching limbs.
- **Animation / attack behavior:** Crawl then briefly stand before pouncing.

#### IG-BOSS-DLC1-09 — The Last Candle Matron (final boss)
- **Render brief:** Tall spectral matron with linen veil, collar of extinguished candles and one enormous living flame.
- **Encounter / telegraph:** Alternates darkened areas with the bright candle's marked sweep; avoid pools of molten wax..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc1-10"></a>
### DLC1-10 — The Broken Saints' Sanctuary

**Stage style:** Large ornate cathedral assembly, shattered sanctuary walls, gold light and blackened altar.  
**Existing native families:** Elite guardian statues and holy horrors.  
**Mission reference:** Survive the final encounter

#### IG-BEAST-DLC1-10-01 — Elite guardian statues
- **Role / representation:** Elite; 3D.
- **Render brief:** Massive blackened altar statues, chipped gold halos and heavy polished stone weapons.
- **Animation / attack behavior:** Slow deliberate attacks with visible joint cracks as windups.

#### IG-BEAST-DLC1-10-02 — Holy horrors
- **Role / representation:** Elite; 3D.
- **Render brief:** Unnatural angelic bodies made of cracked ivory limbs, prayer strips and glowing black eyes.
- **Animation / attack behavior:** Fold wings before a short radial burst.

#### IG-BOSS-DLC1-10 — The Saint of Empty Stone (final boss)
- **Render brief:** Monumental empty stone saint, split marble torso exposing a hollow gilded shrine.
- **Encounter / telegraph:** Stone hands mark zones before slamming; outer shell fractures progressively to reveal its void..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

## DLC 2 — Court of Endless Night

<a id="stage-dlc2-01"></a>
### DLC2-01 — The Crimson Ballroom

**Stage style:** Ruby velvet, dark parquet, brass mirrors, long dance halls and colored chandeliers.  
**Existing native families:** Vampire court phantoms, bats.  
**Mission reference:** Recover the masked invitation

#### IG-BEAST-DLC2-01-01 — Vampire court phantoms
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Pale aristocratic figures in red velvet and dark embroidered coats with semi-transparent tails.
- **Animation / attack behavior:** Drift in stately pairs then close.

#### IG-BEAST-DLC2-01-02 — Bats
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny palace bats with garnet membrane and gold reflections.
- **Animation / attack behavior:** Flock under chandeliers before converging.

#### IG-BOSS-DLC2-01 — The Duchess of Crimson Steps (final boss)
- **Render brief:** Tall duchess in flowing ruby ballgown, elaborate fan, gold hair pins and trailing shadow attendants.
- **Encounter / telegraph:** A ballroom turn marks sweeping arcs; changing rhythm brings new diagonal lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-02"></a>
### DLC2-02 — The Opera of Unfinished Arias

**Stage style:** Rich burgundy curtains, gilded balconies, dark stage flooring, wings and corridors.  
**Existing native families:** Spectral singers, mask familiars.  
**Mission reference:** Release a captive performer

#### IG-BEAST-DLC2-02-01 — Spectral singers
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Shining pale vocalists in ragged burgundy stage costumes, glowing mouths and lace cuffs.
- **Animation / attack behavior:** Hold notes before narrow sound waves.

#### IG-BEAST-DLC2-02-02 — Mask familiars
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Floating painted half-masks with ribbon tails and gleaming empty eyes.
- **Animation / attack behavior:** Spiral across the stage then rush.

#### IG-BOSS-DLC2-02 — The Throatless Prima Donna (final boss)
- **Render brief:** Grand prima donna draped in black and crimson opera silk, throat replaced by a dark golden void.
- **Encounter / telegraph:** Stage spotlights announce vocal crescendos; floating masks circle then dive through safe gaps..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-03"></a>
### DLC2-03 — The Garden of Glass Roses

**Stage style:** Dark marble garden paths, shattered glass flowers, moonlit hedges and gazebos.  
**Existing native families:** Glass roses, thorn spirits.  
**Mission reference:** —

#### IG-BEAST-DLC2-03-01 — Glass roses
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny red crystal blooms with sharp leaflike feet and dark green stems.
- **Animation / attack behavior:** Crawl and burst into harmlessly fading shards on defeat.

#### IG-BEAST-DLC2-03-02 — Thorn spirits
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Vine-bodied spectres with glass thorns, greenish glass rib cage and rose-petal veils.
- **Animation / attack behavior:** Reach ahead before snapping thorn tendrils.

#### IG-BOSS-DLC2-03 — The Rose-Glass Hydra (final boss)
- **Render brief:** Multiheaded serpent formed of rose stems and crimson glass blooms, each jaw a sculptural flower.
- **Encounter / telegraph:** Heads flare in sequence before sweeping thorn lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-04"></a>
### DLC2-04 — The Rookery of Lost Messengers

**Stage style:** Iron rafters, weathered timber, feather piles, tall bird cages and cold moonlight.  
**Existing native families:** Raven swarms, cursed birds.  
**Mission reference:** Capture a marked raven

#### IG-BEAST-DLC2-04-01 — Raven swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Black ravens with blue iridescence and scraps of parchment tied to a leg.
- **Animation / attack behavior:** Peel from cages in coordinated flocks.

#### IG-BEAST-DLC2-04-02 — Cursed birds
- **Role / representation:** Charger; 3D.
- **Render brief:** Larger ravens with rusted fetters, torn feathers and pale violet gaze.
- **Animation / attack behavior:** Hover and tilt before diving.

#### IG-BOSS-DLC2-04 — The Iron-Winged Rook (final boss)
- **Render brief:** Giant iron-winged rook, plague-black feathers, articulated metal pinions and broken mail dispatch case.
- **Encounter / telegraph:** Wings fold before broad dive passes; drops marked feather storms..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-05"></a>
### DLC2-05 — The Vault of Untrue Reflections

**Stage style:** Mirrored walls, black marble, silver trim, angled mirror halls.  
**Existing native families:** Mirror doubles and glass apparitions.  
**Mission reference:** Locate a true mirror

#### IG-BEAST-DLC2-05-01 — Mirror doubles
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Human-shaped silver reflections with dark mirror-glass limbs and subtly reversed symmetry.
- **Animation / attack behavior:** Mimic the player's last movement direction, then pursue.

#### IG-BEAST-DLC2-05-02 — Glass apparitions
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Fragmented translucent figures with reflective sheared edges and pale inner light.
- **Animation / attack behavior:** Align fragments before projecting a straight ray.

#### IG-BOSS-DLC2-05 — The Reflection Without a Face (final boss)
- **Render brief:** Faceless floating mirror monarch with silver-black mantle, blank porcelain face and many suspended mirror frames.
- **Encounter / telegraph:** Mirror panels show directional telegraphs before reflected lanes cut across the floor..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-06"></a>
### DLC2-06 — The Clock of Midnight Debt

**Stage style:** Brass gears, wooden floors, stained brass trim, clock chambers and galleries.  
**Existing native families:** Mechanical ticks, animated watches.  
**Mission reference:** Restore a clockwork relic

#### IG-BEAST-DLC2-06-01 — Mechanical ticks
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny bronze clockwork insects with winding keys and steel legs.
- **Animation / attack behavior:** Tick in short discrete bursts.

#### IG-BEAST-DLC2-06-02 — Animated watches
- **Role / representation:** Caster; 3D.
- **Render brief:** Pocket-watch creatures with spindly brass limbs and exposed spring coils.
- **Animation / attack behavior:** Wind a visible dial before firing a pendulum-shaped pulse.

#### IG-BOSS-DLC2-06 — The Thirteenth Clockmaster (final boss)
- **Render brief:** Impossible clockmaster with antique clock-face head, thirteen hands, brass tailcoat and pendulum limbs.
- **Encounter / telegraph:** Hands sweep in sequence and visibly mark timed arcs, escalating through different rhythms..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-07"></a>
### DLC2-07 — The Cellars of Bitter Wine

**Stage style:** Terracotta, dark casks, stained stone, red puddles, lanterns and tunnels.  
**Existing native families:** Blood leeches, cellar familiars.  
**Mission reference:** —

#### IG-BEAST-DLC2-07-01 — Blood leeches
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Dark burgundy leeches with segmented slick bodies and pink undersides.
- **Animation / attack behavior:** Slither toward the nearest survivor.

#### IG-BEAST-DLC2-07-02 — Cellar familiars
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Hunched barrel-dwelling imp creatures, cork collars and wine-stained hides.
- **Animation / attack behavior:** Rush from alcoves then pause.

#### IG-BOSS-DLC2-07 — The Blood-Cask Horror (final boss)
- **Render brief:** Immense monstrous wine cask split open by a pulsating crimson creature, bronze taps and tendrils.
- **Encounter / telegraph:** Cask swells before pouring visible red streams; bursts spawn leech waves..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-08"></a>
### DLC2-08 — The Portrait Gallery of Forgotten Faces

**Stage style:** Black parquet, gold empty frames, ornate portrait alcoves and dim spotlights.  
**Existing native families:** Portrait spirits, paint wisps.  
**Mission reference:** Find a missing portrait

#### IG-BEAST-DLC2-08-01 — Portrait spirits
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Painted aristocratic faces projecting from transparent gilded canvas edges, period costumes retained.
- **Animation / attack behavior:** Slide free from frames then emerge as drifting pursuers.

#### IG-BEAST-DLC2-08-02 — Paint wisps
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small pigment-clouds of umber, muted gold and ivory shaped like torn brush strokes.
- **Animation / attack behavior:** Drift in clusters toward the survivor.

#### IG-BOSS-DLC2-08 — The Living Portrait Monarch (final boss)
- **Render brief:** Grand spectral monarch emerges from a massive gilded portrait, flaking oil paint and impossible baroque regalia.
- **Encounter / telegraph:** Raises paint-stained hands before broad pigment sigils; former portraits animate at phase transitions..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-09"></a>
### DLC2-09 — The Staircase of the Red Regent

**Stage style:** Marble steps, red runners, elaborate iron balustrades, open landing chunks.  
**Existing native families:** Court guards and regal shades.  
**Mission reference:** Release an imprisoned envoy

#### IG-BEAST-DLC2-09-01 — Court guards
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Dark breastplates, crimson tabards, ornate halberds and rigid aristocratic collars.
- **Animation / attack behavior:** Advance in formation and telegraph weapon arcs.

#### IG-BEAST-DLC2-09-02 — Regal shades
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Pale translucent crowned nobles in threadbare red velvet cloaks.
- **Animation / attack behavior:** Raise spectral signets before gold-red pulse rings.

#### IG-BOSS-DLC2-09 — The Regent of the Empty Throne (final boss)
- **Render brief:** Tall crowned regent with hollow throne carried on ghostly bearers, broken ruby scepter and long robe.
- **Encounter / telegraph:** Points scepter before descending angular projectiles; throne shadows partition movement lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc2-10"></a>
### DLC2-10 — The Last Masquerade

**Stage style:** Vast multi-hall ballroom complex, moonlit mirrors, crimson drapery, rotating spectral effects.  
**Existing native families:** Mask spirits and elite court nobles.  
**Mission reference:** Survive the final encounter

#### IG-BEAST-DLC2-10-01 — Mask spirits
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny ivory and gold masquerade masks with wispy black ribbon trails.
- **Animation / attack behavior:** Spin and gather in crescent formations.

#### IG-BEAST-DLC2-10-02 — Elite court nobles
- **Role / representation:** Elite; 3D.
- **Render brief:** Tall exquisitely dressed pale duelists with dark silk, fine rapiers and decorative silver masks.
- **Animation / attack behavior:** Bows precede sweeping lunges.

#### IG-BOSS-DLC2-10 — The Unmasked Sovereign (final boss)
- **Render brief:** Unmasked sovereign in extravagant dark court costume, shattered masks hovering around a featureless face.
- **Encounter / telegraph:** Masks flash one by one before alternating radial and diagonal attacks; no compulsory aiming..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

## DLC 3 — Forest of Hollow Saints

<a id="stage-dlc3-01"></a>
### DLC3-01 — The Grove That Whispers Names

**Stage style:** Moss, forest loam, white trees, wood shrines, winding paths.  
**Existing native families:** Leaf spirits, insects, tree wraiths.  
**Mission reference:** Recover a carved name tablet

#### IG-BEAST-DLC3-01-01 — Leaf spirits
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Pale leaf-shaped sprites with delicate vein patterns and tiny amber faces.
- **Animation / attack behavior:** Float then coalesce into fast packs.

#### IG-BEAST-DLC3-01-02 — Insects
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny dark-green glossy beetles and woodland flying insects, clear silhouettes.
- **Animation / attack behavior:** Swarm around mossy stones.

#### IG-BEAST-DLC3-01-03 — Tree wraiths
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** White translucent bark skeletons with leaves hanging like hair.
- **Animation / attack behavior:** Spread ghostly branches before slow seed volleys.

#### IG-BOSS-DLC3-01 — The Whispering Oak (final boss)
- **Render brief:** Ancient oak with mournful face, roots moving like legs, carved names in every knotted branch.
- **Encounter / telegraph:** Names glow before roots strike along exposed corridors..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-02"></a>
### DLC3-02 — The Thorn Cottage Labyrinth

**Stage style:** Brambles, cottage fragments, wild ivy, dark wood and tangled pathways.  
**Existing native families:** Thorn witches, spiderlings.  
**Mission reference:** Release a trapped herbalist

#### IG-BEAST-DLC3-02-01 — Thorn witches
- **Role / representation:** Caster; 3D.
- **Render brief:** Hunched herbalist witches in thorn-covered brown cloaks, baskets and twisted branch staves.
- **Animation / attack behavior:** Cast after lifting staff, launching bramble-shaped slow arcs.

#### IG-BEAST-DLC3-02-02 — Spiderlings
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny black-green spiderlings with pale round abdomens.
- **Animation / attack behavior:** Spill out beneath cottage roofs.

#### IG-BOSS-DLC3-02 — The Witch of Thousand Thorns (final boss)
- **Render brief:** Witch with towering thorn crown and thorn-covered layered skirt, crooked wooden staff and long gray hair.
- **Encounter / telegraph:** Draws bright circles before bramble growth and swing attacks..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-03"></a>
### DLC3-03 — The Fields of Midnight Moths

**Stage style:** Purple flowers, lunar light, fog and rolling open grassy chunks.  
**Existing native families:** Moth swarms, glow beetles.  
**Mission reference:** Capture the marked pale moth

#### IG-BEAST-DLC3-03-01 — Moth swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Lavender and midnight-purple moths with pale lunar markings.
- **Animation / attack behavior:** Form flowing flocks then dive into pockets.

#### IG-BEAST-DLC3-03-02 — Glow beetles
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small glossy midnight-green shells with icy violet light under wing cases.
- **Animation / attack behavior:** Skitter in soft glowing trails.

#### IG-BOSS-DLC3-03 — The Moonwing Colossus (final boss)
- **Render brief:** Enormous lunar moth with elaborate purple-silver eyespots and softly translucent wings.
- **Encounter / telegraph:** Wings lift and brighten before sweeping wind lanes and patterned moth releases..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-04"></a>
### DLC3-04 — The Cursed Orchard of Ash

**Stage style:** Scorched wood, fallen fruit, dark soil, ash layers and twisted trees.  
**Existing native families:** Ash sprites, rotten-fruit monsters.  
**Mission reference:** Locate the living seed

#### IG-BEAST-DLC3-04-01 — Ash sprites
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Ash-gray motes with rotted leaf shapes and tiny orange sparks.
- **Animation / attack behavior:** Flutter from collapsed trees then drift toward survivor.

#### IG-BEAST-DLC3-04-02 — Rotten-fruit monsters
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Dark mottled apple and pear bodies opening as jagged grotesque mouths, twisted branch limbs.
- **Animation / attack behavior:** Roll, pause and hop toward the player.

#### IG-BOSS-DLC3-04 — The Orchard Heart (final boss)
- **Render brief:** Huge rotten orchard heart suspended within blackened roots, crimson sap and fallen fruit clusters.
- **Encounter / telegraph:** Heartbeat signals ring hazards; roots pulse before reaching lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-05"></a>
### DLC3-05 — The Wolfwood of the Last Hunt

**Stage style:** Cold pines, roots, muddy paths, rocks, snow in shadow.  
**Existing native families:** Wolves, feral spirits and ravens.  
**Mission reference:** Capture a marked beast rather than defeat it

#### IG-BEAST-DLC3-05-01 — Wolves
- **Role / representation:** Charger; 3D.
- **Render brief:** Winter-gray wolves with frost in shaggy coats and pale orange eyes.
- **Animation / attack behavior:** Circle across snowy clearings then charge with a crouch.

#### IG-BEAST-DLC3-05-02 — Feral spirits
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Transparent antlered silhouettes with tattered hides and cold breath.
- **Animation / attack behavior:** Move erratically then stalk along clear ground.

#### IG-BEAST-DLC3-05-03 — Ravens
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Dark winter ravens, white frost flecks on feathers.
- **Animation / attack behavior:** Flock from pine tops in low arcs.

#### IG-BOSS-DLC3-05 — The Hollow Stag King (final boss)
- **Render brief:** Towering spectral stag with hollow rib cage, enormous icy twig antlers and regal moss-grown neck armor.
- **Encounter / telegraph:** Antlers dip before charging, followed by outlined frost-root bursts..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-06"></a>
### DLC3-06 — The Fungal Crypt Beneath the Roots

**Stage style:** Rough wet stone, bioluminescent fungus, roots threaded through caves.  
**Existing native families:** Fungal swarms, walking mushrooms.  
**Mission reference:** —

#### IG-BEAST-DLC3-06-01 — Fungal swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny translucent spore clusters with green-violet gills and glowing pinpoints.
- **Animation / attack behavior:** Spread from caves in pulsing clouds.

#### IG-BEAST-DLC3-06-02 — Walking mushrooms
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Tall fungi on thick rootlike feet, broad ragged caps and luminescent gills.
- **Animation / attack behavior:** Caps swell before short spore bursts.

#### IG-BOSS-DLC3-06 — The Mycelial Titan (final boss)
- **Render brief:** Enormous mycelial titan assembled from root masses, broad stacked mushroom caps and magenta luminous threads.
- **Encounter / telegraph:** Caps flash before drops of spores; underground lines glow before root strikes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-07"></a>
### DLC3-07 — The Flooded Grove of Rainbells

**Stage style:** Shallow water, mossy reeds, mud, rain ripples, bridges and stepping stones.  
**Existing native families:** Marsh creatures, rain wisps.  
**Mission reference:** Recover a sunken bell

#### IG-BEAST-DLC3-07-01 — Marsh creatures
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Mud-covered amphibious beasts with long digits, reed-covered backs and bronze eyes.
- **Animation / attack behavior:** Emerge in shallow-water ripples before advancing.

#### IG-BEAST-DLC3-07-02 — Rain wisps
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Silver translucent teardrops with cool green light and thin rainy streaks.
- **Animation / attack behavior:** Flow around bridge chunks in clusters.

#### IG-BOSS-DLC3-07 — The Rainbell Serpent (final boss)
- **Render brief:** Long serpent with water-slick moss scales, bells hung beneath frilled neck and rain halos.
- **Encounter / telegraph:** Bells visibly swing before winding water arcs travel along marked floor paths..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-08"></a>
### DLC3-08 — The Maze of Singing Thorns

**Stage style:** Tall thorn arches, green-black soil, purple flowers and repeating garden nooks.  
**Existing native families:** Vine spirits and poisonous insects.  
**Mission reference:** Reach the central singing tree

#### IG-BEAST-DLC3-08-01 — Vine spirits
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Long-limbed translucent bramble figures with lilac buds and twisted root fingers.
- **Animation / attack behavior:** Curl limbs before a thrust.

#### IG-BEAST-DLC3-08-02 — Poisonous insects
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Violet-black wasp and beetle silhouettes with bright chartreuse identifying marks.
- **Animation / attack behavior:** Spill from thorn arches in fast groups.

#### IG-BOSS-DLC3-08 — The Briar Cantor (final boss)
- **Render brief:** Giant briar singer formed of interlocked thorn rings and purple blossom growths around a luminous face.
- **Encounter / telegraph:** Green-violet flowers open before sweeping vine bands..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-09"></a>
### DLC3-09 — The Charred Willow Pact

**Stage style:** Burned tree bark, coal, glowing roots, amber fog, fire pockets.  
**Existing native families:** Cinder fae, ash moths, cursed beasts.  
**Mission reference:** —

#### IG-BEAST-DLC3-09-01 — Cinder fae
- **Role / representation:** Caster; raster sprites.
- **Render brief:** Tiny scorched winged fae, copper-red wings and black ash-streaked faces.
- **Animation / attack behavior:** Hover, glow, then launch small fire motes.

#### IG-BEAST-DLC3-09-02 — Ash moths
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Gray ember-flecked moths with burnt wing edges.
- **Animation / attack behavior:** Sweep around smoking trunks.

#### IG-BEAST-DLC3-09-03 — Cursed beasts
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Large burned forest quadrupeds with ember patches under cracked bark armor.
- **Animation / attack behavior:** Lean back before a broad paw strike.

#### IG-BOSS-DLC3-09 — The Burning Willow Warden (final boss)
- **Render brief:** Massive willow guardian with drooping burned branches, coal-black trunk face and orange root channels.
- **Encounter / telegraph:** Branches lift before swinging; glowing roots signal waves of fire..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc3-10"></a>
### DLC3-10 — The Sanctuary of the Hollow Saint

**Stage style:** Vast root temple, lunar and green light, flower-carved stone and ancient tree architecture.  
**Existing native families:** Forest guardian elites and glowing spirits.  
**Mission reference:** Survive the final encounter

#### IG-BEAST-DLC3-10-01 — Forest guardian elites
- **Role / representation:** Elite; 3D.
- **Render brief:** Ancient root-armored towering druids and plant knights, gold-green shrine marks.
- **Animation / attack behavior:** Charge or sweep after recognizable held poses.

#### IG-BEAST-DLC3-10-02 — Glowing spirits
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Luminous green and silver echoes of forest dwellers, flowing vine ribbons.
- **Animation / attack behavior:** Drift through the open temple and converge.

#### IG-BOSS-DLC3-10 — The Verdant Nightmare (final boss)
- **Render brief:** Huge antlered floral nightmare, moss-coated limbs, dark root rib cage and a crown of luminous flowers.
- **Encounter / telegraph:** Crown blossoms before radial lanes; branches transform the arena in clearly marked pulses..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

## DLC 4 — Throne of Ashes

<a id="stage-dlc4-01"></a>
### DLC4-01 — The Caravan of Forgotten Embers

**Stage style:** Dark sand and ocher ruins, burned wagon fragments, torn banners, smoky sunset.  
**Existing native families:** Sand sprites, ash wolves.  
**Mission reference:** Rescue a trapped traveler

#### IG-BEAST-DLC4-01-01 — Sand sprites
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small ocher sand forms with blackened ember eyes and drifting grains.
- **Animation / attack behavior:** Gather near wagon wrecks and stream toward survivors.

#### IG-BEAST-DLC4-01-02 — Ash wolves
- **Role / representation:** Charger; 3D.
- **Render brief:** Lean desert canines with rough charcoal fur, ocher dust and faint glowing paws.
- **Animation / attack behavior:** Stalk in pairs and charge after crouching.

#### IG-BOSS-DLC4-01 — The Ember Caravan Leviathan (final boss)
- **Render brief:** Massive wormlike leviathan carrying charred caravan remains on its ash-plated back.
- **Encounter / telegraph:** Sand rises ahead of its movement; wreckage tips before wide sweep attacks..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-02"></a>
### DLC4-02 — The Kiln That Swallows Souls

**Stage style:** Blackened brick, copper furnace gates, hot pipes and warm pools of light.  
**Existing native families:** Animated slag, fire gobbets.  
**Mission reference:** Recover an ancient crucible

#### IG-BEAST-DLC4-02-01 — Animated slag
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Knotted furnace slag, dark metallic crust and orange molten joints.
- **Animation / attack behavior:** Raises heavy arm before slamming.

#### IG-BEAST-DLC4-02-02 — Fire gobbets
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small glowing blobs of molten orange and black furnace debris.
- **Animation / attack behavior:** Bounce toward survivors with bright contact silhouettes.

#### IG-BOSS-DLC4-02 — The Kiln-Eater (final boss)
- **Render brief:** Giant kiln-bodied demon with black brick teeth, iron doors and a fiery belly.
- **Encounter / telegraph:** Doors open before channels of flame; ember vents brighten before local ground bursts..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-03"></a>
### DLC4-03 — The Buried Spindle Altar

**Stage style:** Sandstone spirals, weathered mosaic, buried doors and torn curtains.  
**Existing native families:** Sand spirits, thread horrors.  
**Mission reference:** Find a hidden ritual spindle

#### IG-BEAST-DLC4-03-01 — Sand spirits
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Tall transparent spiraling sand figures, faded ritual cloth and veiled sandstone masks.
- **Animation / attack behavior:** Drift in twisting tracks then pursue.

#### IG-BEAST-DLC4-03-02 — Thread horrors
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Twisted thread bodies with dark bronze needle-like fingers and sand-dusted wrappings.
- **Animation / attack behavior:** Stretch limbs before snapping forward.

#### IG-BOSS-DLC4-03 — The Spindle Serpent (final boss)
- **Render brief:** Long coiling creature composed of interwoven ritual threads and sandstone spindle rings.
- **Encounter / telegraph:** Spindle rotates before sweeping threads across visible lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-04"></a>
### DLC4-04 — The Glass Plains of Scorched Noon

**Stage style:** Obsidian glass fields, salt, hot reflections, fractured mineral pillars.  
**Existing native families:** Glass beetles, heat apparitions.  
**Mission reference:** Capture a marked glass beetle

#### IG-BEAST-DLC4-04-01 — Glass beetles
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small faceted obsidian beetles with bright refractive orange edges.
- **Animation / attack behavior:** Skitter over glass flats in darting packs.

#### IG-BEAST-DLC4-04-02 — Heat apparitions
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Hazy humanoid silhouettes in orange-silver air distortions and crystalline outlines.
- **Animation / attack behavior:** Condense before sending a short radiant heat wave.

#### IG-BOSS-DLC4-04 — The Prism-Fanged Colossus (final boss)
- **Render brief:** Massive jagged obsidian predator with prismatic fangs and glinting crystal plates.
- **Encounter / telegraph:** Fangs light before refracted rays and sweeping strikes; strong readable edges never disappear in effects..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-05"></a>
### DLC4-05 — The Cathedral of the Shattered Sun

**Stage style:** Gilded sandstone, black glass, fiery stained-glass windows and scorched arches.  
**Existing native families:** Sun phantoms, demonic choir.  
**Mission reference:** —

#### IG-BEAST-DLC4-05-01 — Sun phantoms
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Bright golden translucent figures in tattered sunburst robes and black glass masks.
- **Animation / attack behavior:** Glow intensely before targeted sunbeams along the floor.

#### IG-BEAST-DLC4-05-02 — Demonic choir
- **Role / representation:** Caster; 3D.
- **Render brief:** Horned choristers in charred amber ceremonial robes with small glowing hymn tablets.
- **Animation / attack behavior:** Chant together before cone-shaped radiant pulses.

#### IG-BOSS-DLC4-05 — The Solar Ossuary (final boss)
- **Render brief:** Huge golden bone assembly shaped like an inverted sunburst, dark glass wings and molten central eye.
- **Encounter / telegraph:** Solar spokes flash then sweep, with dark safe sectors between them..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-06"></a>
### DLC4-06 — The Infernal Forge of Nine Chains

**Stage style:** Forged iron, massive chains, grated catwalks, lava paths, molten effects.  
**Existing native families:** Cinder automatons, forge spirits.  
**Mission reference:** Free an imprisoned smith

#### IG-BEAST-DLC4-06-01 — Cinder automatons
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Jointed iron machines, glowing furnace eyes, rivets, chains and ash-coated plates.
- **Animation / attack behavior:** Latch arms before heavy deliberate blows.

#### IG-BEAST-DLC4-06-02 — Forge spirits
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Orange-white spectral smiths in smoke, bronze anvils and glowing hammer shapes.
- **Animation / attack behavior:** Hold hammer overhead before short radiant strikes.

#### IG-BOSS-DLC4-06 — The Chain-Furnace Giant (final boss)
- **Render brief:** Enormous chain-furnace giant with iron belly grate, nine heavy chain loops and molten shoulders.
- **Encounter / telegraph:** Chains lift then fall in distinct marked paths; grate opens before fire pulse..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-07"></a>
### DLC4-07 — The Last Oasis Before Hell

**Stage style:** Turquoise pools, black sand, cracked marble pavilions, withered palms.  
**Existing native families:** Water and fire spirits, dusk scorpions.  
**Mission reference:** Recover the oasis heart

#### IG-BEAST-DLC4-07-01 — Water and fire spirits
- **Role / representation:** Caster; alpha 3D, two palette/material variants.
- **Render brief:** Paired turquoise water wisps and amber fire apparitions with contrasting transparent trailing bodies.
- **Animation / attack behavior:** Alternate clearly marked wave and flare casts.

#### IG-BEAST-DLC4-07-02 — Dusk scorpions
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Black sand scorpions with dusk-violet stingers and pale mineral markings.
- **Animation / attack behavior:** Run sideways then pivot toward player.

#### IG-BOSS-DLC4-07 — The Mirage Leviathan (final boss)
- **Render brief:** Immense serpentine mirage with alternating glassy scales, turquoise water and amber fire ripples.
- **Encounter / telegraph:** Mirage condenses before alternating wave and fire lanes; illusion edges visibly dissolve..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-08"></a>
### DLC4-08 — The Riftway of Glowing Fissures

**Stage style:** Broken basalt shelves, magical rifts, red-orange glow, precarious paths.  
**Existing native families:** Rift wisps, small infernal creatures.  
**Mission reference:** —

#### IG-BEAST-DLC4-08-01 — Rift wisps
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny violet spirits split by molten luminous fissures.
- **Animation / attack behavior:** Drift between basalt shelves and converge.

#### IG-BEAST-DLC4-08-02 — Small infernal creatures
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Little horned imps with obsidian hides and bright eyes, squat angular silhouettes.
- **Animation / attack behavior:** Clamber from rifts in sudden groups.

#### IG-BOSS-DLC4-08 — The Rift-Mawed Herald (final boss)
- **Render brief:** Towering rift-born herald with wide dark maw full of violet fire, basalt plates and torn glowing mantle.
- **Encounter / telegraph:** Maw glows before opening a marked rift cone; successive rifts spawn small enemies..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-09"></a>
### DLC4-09 — The Palace of the Black Furnace

**Stage style:** Obsidian walls, brass fixtures, smoke columns, throne antechambers.  
**Existing native families:** Furnace sentinels and charred revenants.  
**Mission reference:** Find the furnace seal

#### IG-BEAST-DLC4-09-01 — Furnace sentinels
- **Role / representation:** Elite; 3D.
- **Render brief:** Tall polished obsidian warriors with brass helmets, smoky valve joints and dark glowing blades.
- **Animation / attack behavior:** Raise blade with visible pause before wide arcs.

#### IG-BEAST-DLC4-09-02 — Charred revenants
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Burnt ceremonial guards with soot-black rags and cracked glowing ribs.
- **Animation / attack behavior:** March toward survivors and briefly flare on attack.

#### IG-BOSS-DLC4-09 — The Living Furnace (final boss)
- **Render brief:** Walking obsidian furnace with bronze doors, vent pipes and arms shaped like massive bellows.
- **Encounter / telegraph:** Vents whistle and illuminate floor sectors before streams of fire emerge..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc4-10"></a>
### DLC4-10 — The Infernal Crown's Descent

**Stage style:** Layered basalt throne city, fiery sigils, immense demonic architecture and many fires.  
**Existing native families:** Elite infernal monsters.  
**Mission reference:** Survive the final encounter

#### IG-BEAST-DLC4-10-01 — Elite infernal monsters
- **Role / representation:** Elite; 3D, three approved silhouette variants.
- **Render brief:** Large horned black-and-bronze demons in scarred obsidian armor, varied beast and knight silhouettes.
- **Animation / attack behavior:** Alternate clear charge, caster and bruiser behaviors.

#### IG-BOSS-DLC4-10 — The Crown Beneath the Flames (final boss)
- **Render brief:** Enormous infernal lord framed by a broken basalt crown, roaring lava seams and molten gold regalia.
- **Encounter / telegraph:** Crown rotates and illuminates segments before sweeping floor sigils; final phase visibly changes silhouette..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

## DLC 5 — The Abyss Beyond the Veil

<a id="stage-dlc5-01"></a>
### DLC5-01 — The Drowned Observatory

**Stage style:** Flooded marble, turquoise reflections, cracked brass instruments and star charts.  
**Existing native families:** Jelly spirits, spectral fish.  
**Mission reference:** Recover a drowned star chart

#### IG-BEAST-DLC5-01-01 — Jelly spirits
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny transparent turquoise jellyfish ghosts with softly glowing tentacles.
- **Animation / attack behavior:** Pulse slowly upward and drift in clustered waves.

#### IG-BEAST-DLC5-01-02 — Spectral fish
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Slim ghost fish with luminescent skeletal fin outlines.
- **Animation / attack behavior:** School in gentle curves then accelerate along a path.

#### IG-BOSS-DLC5-01 — The Astral Nautilus (final boss)
- **Render brief:** Immense spectral nautilus patterned with spiral star maps, luminous shell and translucent tentacles.
- **Encounter / telegraph:** Shell lights up before directional astral jets and spiraling tentacle sweeps..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-02"></a>
### DLC5-02 — The Archive Beneath Blackwater

**Stage style:** Submerged shelves, coral marble, wet parchment props, spectral lamps.  
**Existing native families:** Ink wraiths, drowned librarians.  
**Mission reference:** Find the sealed tome

#### IG-BEAST-DLC5-02-01 — Ink wraiths
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Black ink silhouettes with wavering turquoise transparency and torn parchment shadows.
- **Animation / attack behavior:** Coalesce before casting a narrow ink stream.

#### IG-BEAST-DLC5-02-02 — Drowned librarians
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Coral-encrusted library robes, soaked scrolls and bronze spectral lamps.
- **Animation / attack behavior:** Rise from submerged shelves and advance with floating tomes.

#### IG-BOSS-DLC5-02 — The Librarian of the Deep (final boss)
- **Render brief:** Towering drowned scholar suspended in dark ink with coral crown and huge waterlogged books chained to arms.
- **Encounter / telegraph:** Books open before waves of ink spread through marked aisles..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-03"></a>
### DLC5-03 — The Shipwreck Theater

**Stage style:** Rotten timber, algae, barnacles, velvet remnants and ruined stage sections.  
**Existing native families:** Ghost sailors and floating masks.  
**Mission reference:** Release an imprisoned spirit

#### IG-BEAST-DLC5-03-01 — Ghost sailors
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Faded sea-blue and gray pirate/sailor uniforms, barnacle-crusted equipment and translucent hands.
- **Animation / attack behavior:** Advance in ragged crews with visible swinging motions.

#### IG-BEAST-DLC5-03-02 — Floating masks
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Salt-stained theatrical masks with barnacle rims and fraying ribbons.
- **Animation / attack behavior:** Spiral off the wrecked stage.

#### IG-BOSS-DLC5-03 — The Wrecked Maestro (final boss)
- **Render brief:** Immense wrecked conductor in soaked velvet tailcoat with shell-covered baton and broken ship's wheel halo.
- **Encounter / telegraph:** Baton gestures signal sweeps of spectral rigging and rotating water lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-04"></a>
### DLC5-04 — The Mirror Lagoon of Unremembered Dreams

**Stage style:** Still violet water, immaculate mirror slabs, silver mist and islands.  
**Existing native families:** Reflections, jelly swarms.  
**Mission reference:** Capture a marked mirror spirit

#### IG-BEAST-DLC5-04-01 — Reflections
- **Role / representation:** Pursuer; alpha 3D.
- **Render brief:** Pale violet mirror images with irregular waterlike silhouettes and silver ripples.
- **Animation / attack behavior:** Glide over mirror planes before closing.

#### IG-BEAST-DLC5-04-02 — Jelly swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small violet translucent jellies with pearl-white cores and fine glowing tentacles.
- **Animation / attack behavior:** Pulse in slow floating groups.

#### IG-BOSS-DLC5-04 — The Dream Without a Dreamer (final boss)
- **Render brief:** Immense dream-form with blank silver face, layered reflective water ribbons and violet translucent wings.
- **Encounter / telegraph:** Changes reflections before every attack; glowing islands mark safe positions..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-05"></a>
### DLC5-05 — The Vault of Mother-of-Pearl

**Stage style:** Pearl inlay, marine stone, pastel spectral light, shell pillars.  
**Existing native families:** Coral guardians, shell spirits.  
**Mission reference:** Restore the shell heart

#### IG-BEAST-DLC5-05-01 — Coral guardians
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Broad monstrous humanoids formed of branching coral, pale shells and worn marine stone.
- **Animation / attack behavior:** Raise coral arms before heavy sweeps.

#### IG-BEAST-DLC5-05-02 — Shell spirits
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Pearlescent translucent beings emerging from spiral shells with pastel glows.
- **Animation / attack behavior:** Drift then dart along short paths, predictable pauses.

#### IG-BOSS-DLC5-05 — The Pearl Colossus (final boss)
- **Render brief:** Towering mother-of-pearl construct, giant shell plates, coral joints and luminous pastel heart.
- **Encounter / telegraph:** Shell plates open then shut into marked radial lanes, exposing the visible central core..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-06"></a>
### DLC5-06 — The Drowned Garden of Glass Anemones

**Stage style:** Glasslike reefs, rippling water, luminous plants, dark seabed.  
**Existing native families:** Anemone beasts, spore swarms.  
**Mission reference:** —

#### IG-BEAST-DLC5-06-01 — Anemone beasts
- **Role / representation:** Bruiser; 3D.
- **Render brief:** Large glassy anemones with translucent tendril manes and dark stone walking bases.
- **Animation / attack behavior:** Tendrils retract before broad sweeps.

#### IG-BEAST-DLC5-06-02 — Spore swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny glowing marine spores resembling translucent seeds in turquoise glass.
- **Animation / attack behavior:** Drift upward and converge in clusters.

#### IG-BOSS-DLC5-06 — The Cathedral Anemone (final boss)
- **Render brief:** Vast cathedral-shaped anemone, crystalline spires of translucent tentacles radiating around bright central body.
- **Encounter / telegraph:** Tentacles light in readable groups before striking floor arcs..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-07"></a>
### DLC5-07 — The Starweb Caverns

**Stage style:** Rough black cave texture, translucent giant webs, glowing star dust, crystals.  
**Existing native families:** Spectral spiders, crawling astral shapes.  
**Mission reference:** Capture the marked star spider

#### IG-BEAST-DLC5-07-01 — Spectral spiders
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Transparent midnight-blue spiders with tiny star points at their joints.
- **Animation / attack behavior:** Skitter along translucent webs in compact clusters.

#### IG-BEAST-DLC5-07-02 — Crawling astral shapes
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Six-limbed irregular black crystalline creatures with pinprick starlight cores.
- **Animation / attack behavior:** Crawl along cave floor and lunge after a pause.

#### IG-BOSS-DLC5-07 — The Astral Widowmother (final boss)
- **Render brief:** Immense stellar spider matriarch, translucent starweb abdomen, many luminous joint segments and dark crystallized legs.
- **Encounter / telegraph:** Legs lift and illuminate marked points before landing; thin starweb lanes form temporary obstacles..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-08"></a>
### DLC5-08 — The Hall of the Unmoored

**Stage style:** Black floating stone platforms, blue mist, impossible arches and no visible horizon.  
**Existing native families:** Shadow spirits, drifting eyes.  
**Mission reference:** Reach the black lantern

#### IG-BEAST-DLC5-08-01 — Shadow spirits
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Near-black translucent humanoids with blue rim light and trailing cloth.
- **Animation / attack behavior:** Flow off floating platforms then drift toward survivors.

#### IG-BEAST-DLC5-08-02 — Drifting eyes
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small unblinking blue-violet spectral eyeballs with short shimmering tails.
- **Animation / attack behavior:** Move in orbiting groups then converge.

#### IG-BOSS-DLC5-08 — The Unmoored Watcher (final boss)
- **Render brief:** Enormous floating watcher with suspended eye rings, a black stone mask and trailing spectral hands.
- **Encounter / telegraph:** Eye rings orient then fire clearly marked beams; phase changes rotate the visible rings..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-09"></a>
### DLC5-09 — The Observatory of Impossible Stars

**Stage style:** Dark crystalline stone, silver constellations, suspended rings and luminous glyphs.  
**Existing native families:** Eldritch eyes, star swarms.  
**Mission reference:** Recover an impossibly shaped relic

#### IG-BEAST-DLC5-09-01 — Eldritch eyes
- **Role / representation:** Caster; alpha 3D.
- **Render brief:** Large floating eyes surrounded by faceted silver-black fragments and luminous constellations.
- **Animation / attack behavior:** Pupil narrows before short beams.

#### IG-BEAST-DLC5-09-02 — Star swarms
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny moving star-shaped entities with cold white centers and violet aura.
- **Animation / attack behavior:** Travel like constellations that break into fast clusters.

#### IG-BOSS-DLC5-09 — The Eye Outside the Sky (final boss)
- **Render brief:** Huge impossible constellation eye framed by tilted crystalline rings and luminous geometric spikes.
- **Encounter / telegraph:** Rings rotate into alignment before distinct sector sweeps..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc5-10"></a>
### DLC5-10 — Beyond the Veil of Midnight

**Stage style:** Elaborate otherworldly temple of translucent glyphs, obsidian marble, cosmic light and violet energy.  
**Existing native families:** Strange eldritch elites and abyssal spirits.  
**Mission reference:** Survive the final encounter

#### IG-BEAST-DLC5-10-01 — Strange eldritch elites
- **Role / representation:** Elite; 3D, three approved variants.
- **Render brief:** Large asymmetrical abyssal beings with black crystal plates, angular limbs and luminous violet markings.
- **Animation / attack behavior:** Distinct silhouettes telegraph heavy sweeps or radiant casts.

#### IG-BEAST-DLC5-10-02 — Abyssal spirits
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Long translucent void spectres with ghostly blue edges and trailing glyph-like fragments.
- **Animation / attack behavior:** Circle open temple spaces before converging.

#### IG-BOSS-DLC5-10 — The Sovereign Beyond the Veil (final boss)
- **Render brief:** Colossal otherworldly sovereign with obsidian-marble body, faceted crown, luminous translucent glyph rings and impossible drapery.
- **Encounter / telegraph:** Glyph rings converge and flash before floor sectors erupt; controlled visual escalation preserves visibility..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

## DLC 6 — The Wyrmking’s Last Flight

<a id="stage-dlc6-01"></a>
### DLC6-01 — The Cliff of First Wings

**Stage style:** Wind-cut chalk nests and silk windsocks.  
**Existing native families:** Kite eels.  
**Mission reference:** Rescue the last hatchling

#### IG-BEAST-DLC6-01-01 — Kite eels
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Slim sky-blue and white flying eels with broad folded kite fins and windsock-like tails, tiny eel heads.
- **Animation / attack behavior:** Drift on gusts then angle downward in packs.

#### IG-BOSS-DLC6-01 — The Egg Thief (final boss)
- **Render brief:** Lean winged thief-drake wearing leather nesting straps, chalk-dusted wings and a stolen shell-shaped pack.
- **Encounter / telegraph:** Drops marked shell decoys and swoops through predictable wind lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-02"></a>
### DLC6-02 — The Brass Molting House

**Stage style:** Copper vats and translucent scale curtains.  
**Existing native families:** Acid mites.  
**Mission reference:** Free the chained drake

#### IG-BEAST-DLC6-02-01 — Acid mites
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny copper-green insectoid creatures with yellow acid sacs and translucent shed-scale wings.
- **Animation / attack behavior:** Skitter among vats then swarm the floor.

#### IG-BOSS-DLC6-02 — Grand Flayer Olt (final boss)
- **Render brief:** Grand Flayer Olt, a tall molting-house drake artisan in stained copper apron armor with layered shed dragon scales and ornate ceremonial blades.
- **Encounter / telegraph:** Raises segmented scale cloak before sweeping strikes; vats vent marked corrosive puddles..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-03"></a>
### DLC6-03 — A Glacier Full of Fire

**Stage style:** Blue ice over pulsing magma tubes.  
**Existing native families:** Steam wraiths.  
**Mission reference:** Recover the frozen spark

#### IG-BEAST-DLC6-03-01 — Steam wraiths
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Translucent vapor silhouettes with frost-blue outlines and orange coals visible inside chest.
- **Animation / attack behavior:** Condense before floating toward nearest survivor.

#### IG-BOSS-DLC6-03 — The Furnace Below (final boss)
- **Render brief:** Vast frozen serpent furnace under ice, black magma coils, blue ice plates and vents spewing warm vapor.
- **Encounter / telegraph:** Ice lights along a visible fracture before flame or steam bursts; exposed channels create safe lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-04"></a>
### DLC6-04 — The Sky Whalers’ Graveyard

**Stage style:** Suspended hulls and torn scarlet sails.  
**Existing native families:** Hook gulls.  
**Mission reference:** Cut the flagship loose

#### IG-BEAST-DLC6-04-01 — Hook gulls
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Scarlet-feathered seabirds with natural hook-shaped beaks and worn metal rings.
- **Animation / attack behavior:** Orbit suspended wrecks then dive toward open deck zones.

#### IG-BOSS-DLC6-04 — Commodore Nine Harpoons (final boss)
- **Render brief:** Huge draconic corsair commodore with torn scarlet sails as cloak, nine decorative harpoons bundled across armor and skywhale bone plates.
- **Encounter / telegraph:** Signals wide line attacks with lifted arms and deck-marked sweeps; waves of gulls follow phase changes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-05"></a>
### DLC6-05 — The Choir of Glass Peaks

**Stage style:** Amethyst spires and singing bridges.  
**Existing native families:** Crystal moths.  
**Mission reference:** Restore the three tuning forks

#### IG-BEAST-DLC6-05-01 — Crystal moths
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small amethyst moths with crystalline symmetrical wings and bright pale veins.
- **Animation / attack behavior:** Flock between spires, pause before synchronized dives.

#### IG-BOSS-DLC6-05 — Mother Resonance (final boss)
- **Render brief:** Immense amethyst moth-dragon hybrid with layered crystal wings and resonating bell-like organs.
- **Encounter / telegraph:** Wings resonate in visible numbered sequences before jewel-colored floor sectors pulse..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-06"></a>
### DLC6-06 — The Orchard of Thunder

**Stage style:** Copper trees and rain-filled terraces.  
**Existing native families:** Ball lightning sprites.  
**Mission reference:** Gather the storm fruit

#### IG-BEAST-DLC6-06-01 — Ball lightning sprites
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Copper-blue electrical spheres with short curling arcs and tiny luminous centers.
- **Animation / attack behavior:** Roll erratically, then form slow lines that are visible before crossing.

#### IG-BOSS-DLC6-06 — Old Forked Sky (final boss)
- **Render brief:** Ancient fork-horned storm dragon with copper branches along his long back, rain-slick scales and lightning-lit antlers.
- **Encounter / telegraph:** Forked horn glows before lightning strikes at clearly marked ground positions..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-07"></a>
### DLC6-07 — The Salt Sea Aflame

**Stage style:** White flats and burning oil channels.  
**Existing native families:** Brine serpents.  
**Mission reference:** Escort the water carrier

#### IG-BEAST-DLC6-07-01 — Brine serpents
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Salt-white long-bodied serpents with oily orange stripes and black eyes.
- **Animation / attack behavior:** Curve over the flats in narrow swarms.

#### IG-BOSS-DLC6-07 — Admiral Blackfin (final boss)
- **Render brief:** Massive seawyrm admiral with black fin crest, oil-black scales, gold officer's fittings and scorched naval banners.
- **Encounter / telegraph:** Fins tilt before long sweeping passes; burning oil streaks are preceded by floor warnings..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-08"></a>
### DLC6-08 — The Mint of Hungry Kings

**Stage style:** Gold presses and coin waterfalls.  
**Existing native families:** Gilt mimics.  
**Mission reference:** Steal the royal die

#### IG-BEAST-DLC6-08-01 — Gilt mimics
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Tiny gold coin-shaped creatures with polished teeth, bent legs and bright reflections.
- **Animation / attack behavior:** Gather around coin piles then spring toward survivors.

#### IG-BOSS-DLC6-08 — The Collector of Teeth (final boss)
- **Render brief:** Gluttonous gold-armored dragon collector with coin pressed scales, open treasure chest-like jaw and a collar of ornamental teeth.
- **Encounter / telegraph:** Jaw opens wide before gold waves; floor depressions are marked before coin cascades..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-09"></a>
### DLC6-09 — The Parliament of Bones

**Stage style:** Rib vaults and fossil thrones.  
**Existing native families:** Marrow knights.  
**Mission reference:** Return the missing skull

#### IG-BEAST-DLC6-09-01 — Marrow knights
- **Role / representation:** Elite; 3D.
- **Render brief:** Tall fossilized dragon knight skeletons wearing ribbed ivory armor, bronze insignia and bone blade silhouettes.
- **Animation / attack behavior:** Slow disciplined advance, raise blade before strike.

#### IG-BOSS-DLC6-09 — Speaker of Extinct Houses (final boss)
- **Render brief:** Regal ancient fossil dragon speaker, bone throne fused to body, ornamental skulls and dusty banners representing extinct houses.
- **Encounter / telegraph:** Rib crown lights before bone walls emerge; alternate lanes stay navigable..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc6-10"></a>
### DLC6-10 — Where the Sun Was Eaten

**Stage style:** Eclipsed caldera and basalt launch ramps.  
**Existing native families:** Sunless wyverns.  
**Mission reference:** Rekindle the crown beacon

#### IG-BEAST-DLC6-10-01 — Sunless wyverns
- **Role / representation:** Charger; 3D.
- **Render brief:** Lean charcoal-black wyverns with pale eclipse wing edges, emberless eyes and sharp hooked silhouettes.
- **Animation / attack behavior:** Circle at distance, pause and dive across marked lanes.

#### IG-BOSS-DLC6-10 — The Hollow Wyrmking (final boss)
- **Render brief:** Colossal hollow wyrmking, basalt scales and empty chest cavity around a dark eclipsed sun, broken royal crest and enormous tattered wings.
- **Encounter / telegraph:** Crown and chest eclipse brighten in sequence before ground shadow and wing sweeps..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

## DLC 7 — The Onyx Matriarchy

<a id="stage-dlc7-01"></a>
### DLC7-01 — The Stairs That Drink the Moon

**Stage style:** Silver spillways in polished obsidian.  
**Existing native families:** Blind cave rays.  
**Mission reference:** Retrieve the moon mirror

#### IG-BEAST-DLC7-01-01 — Blind cave rays
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Small smooth midnight cave rays, pale sensory frills and gently luminous silver underbellies.
- **Animation / attack behavior:** Glide in the moonlike spillways and stream in loose schools.

#### IG-BOSS-DLC7-01 — The Stairkeeper (final boss)
- **Render brief:** Tall stone-armored drow sentinel with onyx skin, white hair, red eyes, moon-silver armor and an immense ritual polearm.
- **Encounter / telegraph:** Spillways glow where a sweeping strike is about to land..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-02"></a>
### DLC7-02 — The Indigo Silk Exchange

**Stage style:** Suspended looms and violet market stalls.  
**Existing native families:** Thread thieves.  
**Mission reference:** Extract the disguised envoy

#### IG-BEAST-DLC7-02-01 — Thread thieves
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Lean drow cutpurses with onyx skin, white hair tied under indigo scarves, red eyes, silk cords and thin hooked gloves.
- **Animation / attack behavior:** Skitter along market edges, then dart and pause.

#### IG-BOSS-DLC7-02 — The Unraveller (final boss)
- **Render brief:** Tall drow weaver in elaborate indigo layered robes, onyx complexion, red eyes and white threadlike hair winding around a giant spindle.
- **Encounter / telegraph:** Silk lines tighten and glow before sweeping along marked lanes..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-03"></a>
### DLC7-03 — The Reservoir of Names

**Stage style:** Still black pools and floating name tablets.  
**Existing native families:** Ink leeches.  
**Mission reference:** Recover the stolen name

#### IG-BEAST-DLC7-03-01 — Ink leeches
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Black glossy leech bodies with silver glyph-marked backs and faint violet tips.
- **Animation / attack behavior:** Slide over wet stone toward the player.

#### IG-BOSS-DLC7-03 — The Forgetful Queen (final boss)
- **Render brief:** Dignified spectral drow queen with onyx skin and red eyes, long white hair merging with black pool reflections, gown of floating name tablets.
- **Encounter / telegraph:** Tablets rotate before ink rings expand and fade..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-04"></a>
### DLC7-04 — Opera of the Poisoned Kiss

**Stage style:** Malachite balconies and velvet fly towers.  
**Existing native families:** Masked understudies.  
**Mission reference:** Find the antidote

#### IG-BEAST-DLC7-04-01 — Masked understudies
- **Role / representation:** Caster; 3D.
- **Render brief:** Drow opera performers in malachite and dark velvet, onyx skin, white hair, red eyes, elaborate half masks.
- **Animation / attack behavior:** Hold theatrical poses before releasing narrow sound or poison effects.

#### IG-BOSS-DLC7-04 — The Last Soprano (final boss)
- **Render brief:** Tall gothic drow soprano with deep onyx skin, red eyes, long white hair, sweeping green-black gown and a shattered emerald mask.
- **Encounter / telegraph:** Stage floor lights before poison arias spread along readable paths..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-05"></a>
### DLC7-05 — The Pale Root Warrens

**Stage style:** Ivory root tunnels and luminous bulb gardens.  
**Existing native families:** Burrowing mantises.  
**Mission reference:** Rescue the root tender

#### IG-BEAST-DLC7-05-01 — Burrowing mantises
- **Role / representation:** Swarm; raster sprites.
- **Render brief:** Ivory-root colored mantises with pale green arm segments, elongated bodies and luminous bulb-like eyes.
- **Animation / attack behavior:** Dive under loose root soil and emerge at visible mounds.

#### IG-BOSS-DLC7-05 — The Walking Orchard (final boss)
- **Render brief:** Enormous walking orchard composed of ivory root trunks and glowing subterranean bulb gardens, facelike root cavity and many legs.
- **Encounter / telegraph:** Root network pulses before raising branches in marked zones..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-06"></a>
### DLC7-06 — The House of Unlit Mirrors

**Stage style:** Silverless frames and rotating lacquer walls.  
**Existing native families:** Reflection doubles.  
**Mission reference:** Identify the true heir

#### IG-BEAST-DLC7-06-01 — Reflection doubles
- **Role / representation:** Pursuer; 3D.
- **Render brief:** Dark mirror-drow replicas, white hair, red eyes and silverless lacquer surfaces despite their opaque onyx skin.
- **Animation / attack behavior:** Change direction after a reflective shimmer and pursue.

#### IG-BOSS-DLC7-06 — Lady Otherhand (final boss)
- **Render brief:** Lady Otherhand, elegant drow in silverless lacquer armor and long asymmetric white hair, red eyes and onyx complexion, one hand reflected in a floating empty frame.
- **Encounter / telegraph:** Frames line up and glint before projected sweep lanes, true boss remains readable..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-07"></a>
### DLC7-07 — The Gallows of White Silk

**Stage style:** Bone gantries and knotted banners.  
**Existing native families:** Noose phantoms.  
**Mission reference:** Free the condemned duelist

#### IG-BEAST-DLC7-07-01 — Noose phantoms
- **Role / representation:** Homing; alpha 3D.
- **Render brief:** Translucent shadow spirits wrapped in knotted white silk, glowing red inner eyes and torn banners.
- **Animation / attack behavior:** Float down from bone gantries then turn toward survivors.

#### IG-BOSS-DLC7-07 — The Mercy Widow (final boss)
- **Render brief:** Mercy Widow, solemn drow spectral matron in black mourning robes with long white silk veil, onyx skin and red eyes.
- **Encounter / telegraph:** Silk veil tightens before sweeping; clearly visible knots trace the affected paths..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-08"></a>
### DLC7-08 — The City Beneath the City

**Stage style:** Inverted towers and bronze lift cages.  
**Existing native families:** Ceiling hunters.  
**Mission reference:** Escort the liftwright

#### IG-BEAST-DLC7-08-01 — Ceiling hunters
- **Role / representation:** Charger; 3D.
- **Render brief:** Long-limbed black cave predators with pale silver claw shapes and red luminous sensory spots, draped in dust.
- **Animation / attack behavior:** Approach from above then cast visible shadows before dropping.

#### IG-BOSS-DLC7-08 — The Upside-Down Duke (final boss)
- **Render brief:** Inverted noble drow with onyx skin, white hair and red eyes, richly decorated bronze harness and suspended tower fragments.
- **Encounter / telegraph:** Suspended fragments cast unmistakable ground shadows before falling in timed patterns..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-09"></a>
### DLC7-09 — The War of Seven Veils

**Stage style:** Fortified pavilions and torn heraldry.  
**Existing native families:** House assassins.  
**Mission reference:** Capture the false herald

#### IG-BEAST-DLC7-09-01 — House assassins
- **Role / representation:** Elite; 3D.
- **Render brief:** Drow stealth figures in tailored dark veils and distinctive house insignia; white hair and red eyes remain visible against onyx skin.
- **Animation / attack behavior:** Held stance and glint precede short flanking lunges, never instantaneous unseen strikes.

#### IG-BOSS-DLC7-09 — The Seventh Sister (final boss)
- **Render brief:** Seventh Sister, imposing drow assassin patron wearing seven torn heraldic veils, onyx skin, white hair and red eyes.
- **Encounter / telegraph:** Veils lift in succession before directional strikes; a remaining veil signals the safe lane..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.

<a id="stage-dlc7-10"></a>
### DLC7-10 — The Throne Without a Shadow

**Stage style:** Lightless dais rings and cold ruby inlays.  
**Existing native families:** Crown revenants.  
**Mission reference:** Return the exile’s signet

#### IG-BEAST-DLC7-10-01 — Crown revenants
- **Role / representation:** Elite; 3D.
- **Render brief:** Onyx-skinned undead drow guards with white hair, red eyes, cold ruby armor crests and tattered dynasty cloaks.
- **Animation / attack behavior:** Advance from ringed dais perimeter, announce attacks with held weapon positions.

#### IG-BOSS-DLC7-10 — The First Matriarch (final boss)
- **Render brief:** First Matriarch, ancient regal drow with onyx skin, elaborate white hair, radiant red eyes, black ruby regalia and a crown that casts no shadow.
- **Encounter / telegraph:** Ruby inlays illuminate rings and sectors before sweeping attacks; final phase reveals a bright crown silhouette..
- **Representation:** Full 3D boss model and separate effect assets. A large, clearly readable silhouette with rigging reference and an obvious animation windup. No additional required player control.


## Rendering order
1. Base game library: ghost librarians, bookworms, silhouette bats and The Thousand-Page Abbot. Approve silhouettes and test at actual gameplay camera distance.
2. Finish base game native families and bosses before building later expansion models.
3. Work stage by stage in CSV order; small raster swarms can share rig/sprite pipeline but must retain unique stage palettes and shapes. Separate larger boss concepts and animations.
4. Record approved reference, model/sprite filename, material set, license/provenance and status for each ID. Preserve exact reference art. No render is automatically marked complete.
