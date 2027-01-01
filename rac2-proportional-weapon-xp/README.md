# RAC2 XP Mod

OpenRAC script mod for all three disc releases of Ratchet & Clank: Going Commando supported by the native port.

| OpenRAC disc | Version |
| --- | --- |
| NTSC-U | USA v1.01 |
| NTSC-U (Greatest Hits) | USA v2.00 |
| PAL | Europe/Australia v1.00 (Locked and Loaded) |

## Installation

1. In the OpenRAC launcher, select Going Commando and your disc release.
2. Open **Mods**, choose **Add from a link**, and paste the repository URL below. Alternatively, download the ZIP from the [latest release](https://github.com/SavedbyBlood9/rac2-proportional-weapon-xp/releases/latest) and select it with **Add a mod**.
3. Enable **RAC2 XP Mod**, turn on the Mods switch under Play, and start the game.

```text
https://github.com/SavedbyBlood9/rac2-proportional-weapon-xp
```

The mod works at the game's next start. To update a previous version, add the new ZIP with the same mod ID. To disable it, switch it off and restart the game.

## Payout

Normal enemies and bosses award weapon and Nanotech XP as soon as a confirmed hit reduces their health. Each hit awards the corresponding fraction of the enemy's current scaled base XP, using its maximum health as the denominator. For instance, against a 100-HP enemy worth 100 XP, a 60-damage Lancer hit immediately earns both the Lancer and Ratchet 60 XP. A subsequent 40-damage Gravity Bomb hit earns both that weapon and Ratchet 40 XP. That completes the base XP award even before the death routine runs.

Damage is tracked in the game's fixed-point units (32 per point). Fractional raw weapon XP carries across hits from the same weapon on the same enemy, and each weapon's final total uses integer rounding. Ratchet has a separate, shared fractional balance across all weapons, so independent weapon rounding does not reduce his Nanotech XP. Overkill is capped at the enemy's remaining health, and healing cannot refresh the damage budget on an existing enemy instance. The reward rate is evaluated with the live kill counter and arena scaling at the time of each hit, so later changes in the arena counter can change the value of subsequent hits.

The game's existing death routine grants XP, bolts and bestiary counts. For an observed ordinary enemy, the mod reconciles the duplicate base weapon and Nanotech awards at death, allowing an XP share for any damage it could not observe. Registered bosses, such as Chainblade and B2 Brawler, use their individually scaled base rewards even during arena challenges. Their original proportional death reward is reconciled across all weapon slots and Ratchet's Nanotech XP to prevent duplicate hit XP, using the stock boss damage weights for any damage the mod did not observe. The pending XP reserve is consumed at death. Ratchet receives the full reserve bonus, while weapons share it according to damage. Ratchet's Nanotech level, weapon upgrades and Challenge Mode purchases follow the game's existing progression logic.

## XP options

The launcher's mod settings include these options, based on [Item Randomizer](https://github.com/OpenRAC/openrac-mods/tree/master/item-randomizer).

| Setting | Default | Effect |
| --- | --- | --- |
| Remove Revisit Rewards Change (XP) | Off | Uses the placed enemy's first-visit XP value and the first-visit scaling curve on revisits. Enemies that only appear on revisits keep their own XP value. |
| Remove Kill Rewards Degradation (XP) | Off | Uses 100% of the selected XP value after repeat kills. Can be combined with the revisit option. |
| Remove Arena Rewards Degradation (XP) | Off | Ordinary arena enemies pay a flat reward derived from the local arena's first-visit enemy data and the challenge. Registered bosses use their individual XP values. |
| Nanotech XP Multiplier | 100% | 20–600%. Adjusts the XP cost of Nanotech levels. |
| Weapon XP Multiplier | 100% | 30–600%. Adjusts the XP cost of weapon upgrades. |
| Shared Weapon XP Recipients | Off | Shares bonus XP among other owned weapons in the game's eight Quick Select slots or Ratchet's full inventory. |
| Shared Weapon XP Percentage | 0% | 0–100%. Controls the size of the bonus pool divided among the selected weapons. |

The reward options affect both weapon and Nanotech XP. Bolt values, bolt scaling and saved kill counters follow the game's normal rules. If Item Randomizer is also active, use the XP-only toggles here and leave its corresponding bolt-and-XP toggles off to retain normal bolts. Like Item Randomizer, the multipliers change the XP requirements. At 200%, a requirement costs half as much XP. The multipliers apply to the requirements in memory when the mod runs after level load. A changed requirement can affect progression in an existing save.

With sharing set to 25%, a 100-XP weapon award gives the source weapon its full 100 XP and adds 25 bonus XP split as evenly as possible among the other eligible weapons. With two recipients, their bonuses are 13 and 12. Fractional bonus XP carries over between awards in the current session, and extra whole points rotate among the recipients. A weapon gets at most one share even if it occupies more than one Quick Select slot. Gadgets and unowned items are excluded. Sharing applies to hit XP and any weapon XP still granted at death.

## Debugging

Enable **XP distribution log** in the mod's settings to record hit damage, the current base XP, and the raw XP awarded to each weapon slot and Ratchet, plus any remaining payout at death. OpenRAC's game log can be viewed in the launcher under Help or Logs.

To try the behavior, damage a durable normal enemy or a boss with two unupgraded weapons and check their experience progress and Ratchet's Nanotech progress while the enemy is still alive. Choose a target with enough XP for a visible increase on each hit.

## Compatibility and validation

The mod selects the correct guest memory layout from the OpenRAC disc ID at startup. It uses the script SDK's `rac2.combat.get_hit`, `rac2.moby.record_death`, and `rac2.level.load` hooks, available for all three releases. Weapon XP, Ratchet XP, the current level index, scaling tables, arena indices and counters, hero mode, both boss registrations and their damage-weight tables were verified against the retail death routines in each boot executable and all 81 level programs (27 per release). The Moby, hit and health record offsets are shared across these versions.

Enemy placement rewards, arena starting rewards and caps, XP scaling, and progression costs are read from the player's installed game at runtime. The mod package contains the script, disc-specific memory addresses, manifest, and this guide.

The script passed 57 simulated hit-XP integration cases per release, plus tests of the reward toggles, both sharing modes, and the progression multipliers. The tests cover Challenge Mode revisit XP, repeat kills, high arena kill counts, and progression tables for all 81 level programs. Native OpenRAC smoke tests confirmed hit payouts and death reconciliation on Oozla and both progression multipliers on each disc release. Boss payouts were verified in simulated tests. Enemies or bosses with bespoke damage logic may award some or all of their XP at death when the mod cannot confirm their hit damage through the shared health record. If another mod changes the game's death XP in an incompatible manner, weapon reconciliation may also be bypassed.

Technical references:

- [OpenRAC SDK - Going Commando hooks](https://github.com/OpenRAC/OpenRAC/blob/develop/sdk/docs/reference/hooks-rac2.md)
- [OpenRAC script mod SDK](https://openrac.dev/mods/docs/scripts)
- [OpenRAC RAC2 decompilation](https://git.openrac.dev/OpenRAC/rac2-decomp), `SetDeathBits`, `part_find_owned_effect_slot`, `moby_update_aim_target_strength`, and `moby_apply_damage_to_object`.
