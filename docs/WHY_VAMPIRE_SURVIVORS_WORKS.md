# Why Vampire Survivors works
## The gameplay we must preserve in Infernal Gothic

This document is a design reference, not a proposal to copy another game's assets. It explains what to retain when moving from a 2D survivors game to a more beautiful 3D game. It is based on the owner's actual play observations, poncle's official description and tips, and interviews with the developers. A recorded hands-on reference session is still required before the first implementation is accepted.

### 1. The interface disappears

Movement is enough. The player chooses where to stand, when to retreat, and how to circle or escape the horde. Equipment attacks on its own. Instead of memorizing buttons, aiming, or coordinating a dodge and three powers, the player reads the battlefield. The decisions are immediate and spatial.

That is intentional simplicity, not missing functionality. In [Nintendo's January 2024 interview](https://www.nintendo.com/jp/topics/article/3f3d9c44-6cc5-4197-a31b-1397f229c03b), creator Luca Galante explains that a simple system was an efficient foundation that let him spend more time making enjoyable content.

**Infernal Gothic rule:** one continuous combat input. On a phone drag anywhere. No fixed aim pad, attack, dodge, combo, spell or special-ability controls. A real menu choice is not a combat input. If players need instructions on how to use a complicated fighting combination, the design has already drifted.

### 2. The environment, not a menu, is the puzzle

An automatic weapon still has a direction, cadence, range and coverage. Walking toward a dangerous enemy with the right attack timing or making a loop around a crowd is a genuine skill. Positioning becomes more meaningful as enemy patterns change. Multiple attacks overlap; surviving requires anticipation, not button speed.

Choose a weapon with weak local coverage and movement becomes risky. Choose complementary area and ranged attacks and your safe space grows. These differences create distinct play styles while retaining one input. Design the enemy and attack patterns together.

The player should be able to glance at the screen and know where the immediate threats are. Dense waves must remain visually legible. Health, level, experience and timer belong at the perimeter. Let action effects, attack animations, and pickups communicate what happened. Text boxes that report every event are the opposite of this design.

### 3. A deliberate power curve changes the feeling of each run

The early game starts small and vulnerable. A single modest weapon and a few enemies teach the system through play. As enemies die, XP becomes available on the battlefield. The player chooses whether to take the risk of collecting now or loop back later.

New weapons, quicker attacks, stronger coverage and powerful combinations change what the player can do. The growing horde responds to this growth. A good late run should feel dramatically different from its beginning: from fleeing, to controlling space, to cutting a path through a huge swarm.

The key is *change in behavior*, not simply higher numbers. If the same one projectile becomes 10% stronger over and over, it feels less exciting than a new attack angle, extra projectiles, larger coverage or a satisfying evolution. Preserve a measured escalation in the wave schedule so the player can see progress.

### 4. Frequent, meaningful build decisions

Automatic combat doesn't mean the game makes every decision for you. Upgrade selections provide the other half of the game. Players weigh alternatives: expand coverage, improve a weapon, strengthen survivability or aim for a useful combination. An imperfect offer creates interesting adaptation rather than a required optimal build every run.

The [official game listing](https://store.steampowered.com/app/1794680/Vampire_Survivors/) explicitly encourages collecting experience and focusing upgrades on a few weapons rather than spreading upgrades too thin. Infernal Gothic should have original weapon recipes and well-defined data; not every combination needs to work, but good combinations should feel discoverable and worthwhile. Avoid choice screens filled with indistinguishable percentages.

Pause for an actual decision in solo play. Use short effect descriptions and clear icons. In co-op, synchronize the decision policy. After a choice, return immediately to the fight.

### 5. Reward anticipation and audiovisual satisfaction

The feedback from an enemy hit, a defeat, an experience pickup, and a major upgrade should be unmistakable. Layer small satisfying feedback with larger, occasional reveal animations. Excellent effects reward an earned achievement, not a delay.

Galante describes the treasure-reveal animation and audio inspiration in the Nintendo interview. For Infernal Gothic this translates to original dark magical sounds, short distinctive level-up cues, satisfying item effects, boss music and the skeletal hand revealing actual tarot cards. Do not reuse Vampire Survivors music, assets, jingles or other protected material. Avoid real-money randomness, manipulative purchase prompts or excessive interruptions.

### 6. Pressure must grow, and runs must have a conclusion

A timed run provides a visible direction: survive the next pressure increase, then overcome the climax. A player has a useful sense of whether this build is improving. A natural finish makes a run feel complete and sets up the next one.

Galante explains in the Nintendo interview that the time limit was introduced after prolonged play became less interesting, and that an approximately thirty-minute structure helped keep play fresh. That does NOT require Infernal Gothic to copy the exact length. We should test pacing in our own levels before finalizing time limits. Endless generated terrain is not the same thing as forcing an endless-duration mode.

Death should naturally end the match, with a readable results screen and any earned progress. Do not force additional chores before starting another run.

### 7. Reusable geography that supports movement

The owner identifies the library level's recurring halls, small alcoves and nooks as a particularly good model. Repetition can work because it gives recognizable spaces to navigate, while changes in enemy pressure and build state make revisiting those spaces a different problem.

In a 3D adaptation, elaborate authored environment pieces should connect in an endless procedural world. Don't substitute generic algorithmic rectangles, cluttered dungeon rooms, or decorative pillars that cover the character. The modular system lets one carefully made alcove or hall be useful in dozens of maps. Keep open routes, visual landmarks, and sensible collision.

Camera distance is essential. Keep the player and most creatures small enough that modest model details are not visible, while silhouettes remain recognizable. Detail belongs in approved materials, scenery, animation and clear shape language. Let the battlefield take up the screen, not a giant close-up model.

### 8. Replayability through characters, maps and evolving content

Distinct characters change the opening conditions; varied weapons and upgrades make builds different; new levels change environment and enemies. Unlocks give the player reasons to try a new approach. These systems layer interaction complexity without adding input complexity.

Galante discusses character, stage, weapon and upgrade variety as reasons runs can remain fresh in the creator interview. Content variety must be based on real mechanics. New characters are not just skins, and new weapons are not simply an identical projectile with a new color. Each should have an identity and tactical purpose. Infernal Gothic should use its own fighting-game-like roster, with racial/class archetypes, names, distinctive personalities, and automatic signature powers.

### 9. Cooperative play should preserve the fun

Friends make a good run more social. The official [poncle local co-op FAQ](https://poncle.games/coop-faq) documents cooperative adaptations, including player highlighting and shared reward ideas; this is historical local-co-op documentation, not a claim about the game's latest online availability.

Infernal Gothic is designed with online co-op and EOS from day one. The shared simulation must give each player a clear identity and genuine opportunities to make build decisions. Voice and text chat belong out of the way of combat. Don't require manual attacks, giant chat windows or intrusive reports simply because friends are present. In-game decisions and network synchronization must not turn into friction.

### 10. Content and performance are the product

A feature-rich 3D game with low frame rate, hidden enemies, or buttons that don't work is worse than a small, smooth game. The developers' [Xbox engine migration interview](https://news.xbox.com/en-us/2023/04/13/vampire-survivors-dlc-2-launch/) emphasizes preserving the player experience and parity while changing underlying technology.

We should develop toward dense encounters and excellent phone performance from the start: pool and batch small entities, use raster sprite swarms, author visible world detail at the gameplay scale, and preserve the simplicity of the camera and controls.

### Acceptance rubric: does it still feel like VS?

| Criterion | Pass condition |
|---|---|
| Understandable in seconds | New player touches/drags, sees automatic attack, understands survival without a report or tutorial overlay. |
| Active decisions | Player must route around waves and choose where to collect XP. |
| Changing build | An upgrade changes actual attack timing, coverage, defense or meaningful capability. |
| Escalation | Enemy density and pressure grow; the early and late game feel distinct. |
| Readability | Player and threats remain clear; HUD never dominates the view. |
| Reward | Hits, pickups and earned upgrades have satisfying original feedback without stopping play unnecessarily. |
| Repeatability | A different character, tarot bonus or upgrade route makes another run interesting. |
| Mobile | Both orientations work; rotation keeps current state; one-finger movement remains responsive at real enemy density. |
| Co-op | Same survival loop and clear player identity; chat stays optional and unobtrusive. |
| World | Explore authored nooks and halls assembled procedurally, not empty squares. |

**Reject any build that passes a compilation test but fails the first two criteria.** An attractive action RPG with four controls is not the intended game.

See [IMPROVEMENTS.md](IMPROVEMENTS.md) for the ten ways Infernal Gothic will improve on its reference, and [TEST_PLAN.md](TEST_PLAN.md) for executable and phone acceptance checks.

