![Image of Pokémon Mended Crystal Title Screen](screenshots/title-screen.webp)

Mended Crystal is inspired by **UberMedic7's Patched-Crystal**.

While differences are notable, both projects enhance Pokémon Crystal while preserving the essence of Generation 2.

This ROM hack includes numerous quality of life changes without altering the original story. 

<table align="center">
  <tr>
    <td align="center" colspan="2" width="33%"><img src="screenshots/catch.webp" width="260" alt="Throwing a Love Ball and catching Eevee"><br>Quick ball throw and catch effect</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/type-chart.webp" width="260" alt="The type chart opened during a battle"><br>Hold Select for type chart in battle</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/overworld.webp" width="260" alt="Walking down a beach and surfing on Lapras"><br>60fps overworld + custom Lapras</td>
  </tr>
  <tr>
    <td align="center" colspan="2" width="33%"><img src="screenshots/shiny-berry.webp" width="260" alt="Dragonite turning shiny after using a Shiny Berry"><br>Shiny Berry</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/party-icons.webp" width="260" alt="The party menu with custom icons in their own colors"><br>Custom and colored party icons</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/ditto.webp" width="260" alt="A wild Ditto turning into Typhlosion as the battle starts"><br>Ditto transforms automatically</td>
  </tr>
  <tr>
    <td align="center" colspan="2" width="33%"><img src="screenshots/safari-zone.webp" width="260" alt="Walking in the Safari Zone and catching Chansey"><br>Safari Zone</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/celebi.webp" width="260" alt="Celebi appearing at the Ilex Forest shrine"><br>Celebi event</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/rock-smash.webp" width="260" alt="Finding a Pearl by smashing a rock"><br>Items from smashed rocks</td>
  </tr>
  <tr>
    <td align="center" colspan="2" width="33%"><img src="screenshots/effectiveness.webp" width="260" alt="The move menu showing how well each move works against Scizor"><br>Move effectiveness</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/weather-icons.webp" width="260" alt="The rain icon showing in battle after using Rain Dance"><br>Weather and time of day icons</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/shiny-dex.webp" width="260" alt="Switching Gyarados between normal and shiny colors in the Pokédex"><br>Shiny colors in the Pokédex</td>
  </tr>
  <tr>
    <td align="center" colspan="2" width="33%"><img src="screenshots/stats-page.webp" width="260" alt="Flipping to the stats page with where Dragonite was met, its DVs and Hidden Power type"><br>4th stats page</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/badges.webp" width="260" alt="The Trainer Card showing the Johto and Kanto badges"><br>Colored Johto and Kanto badges</td>
    <td align="center" colspan="2" width="33%"><img src="screenshots/party-swap.webp" width="260" alt="Moving Dragonite to the front of the party with Select"><br>Press Select to move Pokémon</td>
  </tr>
  <tr>
    <td align="center" colspan="3" width="50%"><img src="screenshots/field-moves.webp" width="320" alt="Cutting a tree with a Typhlosion that does not know Cut"><br>Use HM moves without teaching them</td>
    <td align="center" colspan="3" width="50%"><img src="screenshots/legendary-birds.webp" width="320" alt="Finding Articuno, Zapdos and Moltres"><br>Kanto Legendary Birds</td>
  </tr>
  <tr>
    <td align="center" colspan="3" width="50%"><img src="screenshots/trainer-sprites.webp" width="320" alt="Beauty, Fisher, Medium, Sage and Swimmer with their original Japanese sprites"><br>Restored Japanese trainer sprites</td>
    <td align="center" colspan="3" width="50%"><img src="screenshots/jynx.webp" width="320" alt="A battle between two Jynx showing the front and back sprites"><br>Restored Japanese Jynx sprites</td>
  </tr>
  <tr>
    <td align="center" colspan="6"><img src="screenshots/battle-speed.webp" width="656" alt="The same wild battle at 1× and 2× speed, from walking in the grass to being back on the map"><br>Battle sequence at 1× (left) and 2× (right)<br><sub>Really about 1.5× overall, since move animations and sounds stay at normal speed to keep them complete and in pitch.</sub></td>
  </tr>
</table>

Here’s a summary of the features and improvements:

**Jump to:** [Bug Fixes](#1-bug-fixes) · [Gameplay](#2-gameplay-improvements) · [Cosmetic](#3-cosmetic-changes) · [Balance](#4-balance-adjustments) · [Events & Encounters](#5-special-events--encounters) · [Questions](#questions)

## 1. Bug Fixes

- All documented bugs from the pret repo fixed, except: [↗](https://github.com/pret/pokecrystal/blob/master/docs/bugs_and_glitches.md)
  - Saves corrupted by mid-save shutoff are not handled. (No simple fix, it would require redesigning parts of the save system.) [↗](https://github.com/pret/pokecrystal/blob/master/docs/bugs_and_glitches.md#saves-corrupted-by-mid-save-shutoff-are-not-handled)
  - Some trainer NPCs have inconsistent overworld sprites. (Left as is, some of these may be intentional.) [↗](https://github.com/pret/pokecrystal/blob/master/docs/bugs_and_glitches.md#some-trainer-npcs-have-inconsistent-overworld-sprites)
- The Youngster on Route 40 next to Olivine City no longer pops into view as you walk in.

## 2. Gameplay Improvements

### Battle

- Generation 6 Experience System implemented. [↗](https://github.com/pret/pokecrystal/wiki/Generation-6-Experience-System#1-rework-the-exp-share-item)
- Gain experience from catching Pokémon. [↗](https://github.com/pret/pokecrystal/wiki/Gain-experience-from-catching-Pok%C3%A9mon)
- New battle text to clarify status move misses and fails. [↗](https://github.com/pret/pokecrystal/wiki/Make-new-battle-text-to-distinguish-status-move-misses-and-fails)
- Opponents now taunt you after a white out in any battle.
- Short beeping noise for low HP. [↗](https://github.com/pret/pokecrystal/wiki/Short-beeping-noise-for-low-HP)
- Gym Leader rematches after you gain access to Mt. Silver. [↗](https://github.com/UberMedic7/patched-crystal/blob/Version3.0/data/trainers/parties.asm)
- Press B on the FIGHT / PKMN / PACK / RUN menu to move the cursor straight to RUN.
- You can't run from a wild shiny Pokémon.
- Optional 2× battle sequence speed setting (1× or 2×), configurable in the Options menu.
  - Speeds up wild battles, trainer battles and Safari Zone battles.
  - All battle text shows quickly in 2×, even with the text speed set to MID or SLOW.
  - HP bars drain and refill twice as fast in 2×.
  - Move animations and their sounds always play at normal speed.
- Type chart in battle (hold Select on the FIGHT / PKMN / PACK / RUN menu).
  - Shows every type matchup, with attacking types as rows and defending types as columns.
  - The opponent's types are highlighted as yellow columns.
  - Your Pokémon's types are highlighted as orange rows.
  - Where your row meets the opponent's column, any 2×, ½× or 0× cell flashes with a red outline.
  - Let go of Select to close the chart and return to the battle menu.
- Quick ball throw in wild battles (press Start on the FIGHT / PKMN / PACK / RUN menu).
  - After you throw a ball, it appears in the bottom-left box with how many you have left.
  - Press Start to throw another of the same ball without opening the Pack.
  - If you run out of Poké Balls, Great Balls or Ultra Balls, it moves up to the next better one you have, and never back down or to a Master Ball.
  - Kurt's balls and the Master Ball are only repeated while you have them; once they run out, the icon goes away until you throw another ball.
  - The ball is forgotten when the battle ends.
- Move effectiveness on the move menu.
  - The move info box shows ×4, ×2, ×1, ×½, ×¼ or ×0 against the opponent, colored green for good, black for neutral and red for bad.
  - Hidden Power uses its real type.
  - Fixed-damage moves (Seismic Toss, Night Shade, Dragon Rage, Sonic Boom, Super Fang, Psywave, OHKO moves) show ×1, or ×0 if the opponent is immune.
  - Nothing is shown for status moves, Counter, Mirror Coat, Future Sight or Beat Up.

### Pokémon and Eggs

- Obtain all 251 Pokémon without trading.
- Modify existing gender formula. [↗](https://github.com/pret/pokecrystal/wiki/Modify-existing-gender-formula)
- Move Relearner NPC. [↗](https://github.com/pret/pokecrystal/wiki/Add-a-Move-Reminder)
- The Move Relearner can also teach moves from a Pokémon's earlier evolutions.
- The Goldenrod Move Tutor also appears on Mondays, not just Wednesdays and Saturdays.
- Reviving Pokémon from Fossils. [↗](https://github.com/pret/pokecrystal/wiki/Reviving-Pok%C3%A9mon-from-Fossils-(Gen-I))
- The Eevee you receive in Goldenrod is now level 15 instead of 20.
- Shiny Pokémon can now be either gender.
- Raikou and Entei are registered as seen in the Pokédex after the Burned Tower.
- Fishing gets a bite 75% of the time instead of 50%.
- Change the speed of healing at a Pokémon Center. [↗](https://github.com/pret/pokecrystal/wiki/Speed-up-Pok%C3%A9mon-Center-Healing#2-speed-up-pok%C3%A9ball-animation)
- Make ALL eggs 30% easier to hatch.
- Talking to a Pokémon in the Day-Care yard tells you how many levels it has grown.
- The Day-Care man now says when two Pokémon are too similar to ever make an Egg.
- Altered evolution methods for version exclusives and trade evolutions.
  - Use the Link Cord, King's Rock, Metal Coat, Dragon Scale or Up-Grade from the Pack to evolve Pokémon that used to need a trade.
  - Eevee evolves into Espeon with a Sun Stone and Umbreon with a Moon Stone.
  - See the [Encounters &amp; Evolutions guide](Encounters%20%26%20Evolutions.md#evolutions) for the full list.
- The Day Care finds eggs faster, with odds based on later generations (Ditto counts as a different species).
  - Same species, different trainer: 70% per check (was 31%), about 260 steps per egg (was ~485).
  - Same species, same trainer, or different species, different trainer: 50% (was 16% / 12%), about 335 steps (was ~895 / ~1,170).
  - Different species, same trainer: 30% (was 4%), about 505 steps (was ~3,365).
- Shuckle Berry Juice alert.
  - When Shuckle turns its held Berry into Berry Juice, you're told once the battle and any event after it are over.
  - If you have a Berry in the Pack, you're asked whether to give Shuckle another one (the Berry Juice goes to the Pack).
  - Not shown after beating Lance or Red, since those go to the credits.
- Headbutt trees no longer depend on your Trainer ID.
  - Every tree now has a 60% chance of an encounter, and 1 in 5 encounters use the tree's rare table.
  - Previously each tree's odds were hidden and set by its location and your Trainer ID, so half of all trees almost never had anything.
  - See the [Encounters &amp; Evolutions guide](Encounters%20%26%20Evolutions.md#headbutt-trees) for every tree's Pokémon and chances.
- Pokémon can now use Field moves without learning them. [↗](https://github.com/pret/pokecrystal/wiki/Allow-using-a-field-move-if-the-Pokemon-can-learn-it)
  - Requires you to have the HM or TM + the required badge and situation to use field moves.
  - Requires you to have a Pokémon in the party that can learn the TM or HM.
  - Do not worry if they do not show up in your Pokémon submenu. Only field moves you manually have to call, with no physical interactive object, will show up in the submenu, and only when allowed (like Fly, Flash, Sweet Scent, etc.).
  - For example, Fly will only show up when outside and will NOT appear in the submenu if inside a cave or building.
  - For example, Surf, Whirlpool, and Waterfall will never show up in the submenu but will work as long as you have the HM, the required badge, and a Pokémon in the party that can learn it. Simply press 'A' at the object and it will work.
  - For example, Headbutt will not show up in the Pokémon submenu and only requires you to have the TM and a Pokémon in the party that can learn it. Simply go up to a tree and press 'A'.
  - You are still free to teach your Pokémon any TM or HM field move you want! This feature is simply a nice way to avoid wasting a move slot or keeping an HM slave in your team.

### Items and Shops

- Unlimited TM usage. [↗](https://github.com/pret/pokecrystal/wiki/Infinitely-reusable-TMs)
- Link Cord for trade evolutions available at Goldenrod Dept. Store. [↗](https://github.com/UberMedic7/patched-crystal/blob/c0f43e61025627343a8153f11653817ebd9623cc/data/items/marts.asm#L127)
- New battle rewards from Battle Tower and Buena’s Password. [↗](https://github.com/UberMedic7/patched-crystal/blob/Version3.0/maps/BattleTower1F.asm)
- Lottery Corner generates a lucky number daily instead of weekly. [↗](https://github.com/pret/pokecrystal/wiki/Make-the-Lottery-Corner-generate-a-lucky-number-daily-instead-of-weekly)
- New Berry Pocket for Berries and Apricorns. [↗](https://github.com/pret/pokecrystal/wiki/Add-a-new-Pack-pocket#10-update-the-crystal-only-pack-engine)
- Smashing rocks now yields items, including fossils. [↗](https://github.com/pret/pokecrystal/wiki/Smashing-rocks-has-a-chance-to-contain-items)
- Every smashed rock gives either a wild Pokémon or an item. [See the chance table.](Encounters%20%26%20Evolutions.md#rock-smash)
- Show move names when you receive or buy a TM or HM. [↗](https://github.com/pret/pokecrystal/wiki/Show-move-names-for-TMs-and-HMs-when-receiving-or-buying)
- Kurt makes Poké Balls instantly. [↗](https://github.com/pret/pokecrystal/wiki/Kurt-Makes-Pokeballs-Instantly)
- Automatically reuse Repel. [↗](https://github.com/pret/pokecrystal/wiki/Automatically-reuse-Repel)
- More items sold in shops.
  - Goldenrod Dept. Store 4F: Sun Stone, Moon Stone, Water Stone, Fire Stone, Thunderstone and Leaf Stone.
  - Celadon Dept. Store 3F: TM09 (Psych Up).
  - Saffron Mart: Twisted Spoon and Up-Grade.
- New item: Shiny Berry.
  - 1 in 256 chance to find one when picking Berries or Apricorns (empty tree never gives one).
  - Use it on a party Pokémon to make it shiny.
  - A Pokémon that's asleep, frozen or fainted won't move or cry during the Shiny Berry scene (it still turns shiny and sparkles), the same as on its stats screen.
  - The Pokémon keeps its gender, its HP DV becomes 8, and its Attack DV stays as close as possible to what it was.
  - Has no effect on eggs, Unown or Pokémon that are already shiny.
  - Can't be sold.

### Menus and Text

- Instant text scrolling speed set as new default. [↗](https://github.com/pret/pokecrystal/wiki/Add-a-new-text-scrolling-speed)
- Correct grammar for plural trainers like Twins. [↗](https://github.com/pret/pokecrystal/wiki/Correct-grammar-for-plural-trainers-like-Twins)
- Simplified clock reset (Down + B at title screen). [↗](https://github.com/pret/pokecrystal/wiki/Simplify-the-Clock-Reset-Procedure)
- Removed save delay (overwrite confirmation retained). [↗](https://github.com/pret/pokecrystal/wiki/Remove-the-artificial-save-delay)
- Removed the blank pause after choosing CONTINUE.
- Teaching a TM, HM or Move Tutor move, Pokémon that already know it show "LEARNED" instead of "ABLE".
- The Pack opens on the last item you received, as do the menus for selling, depositing and giving items.
- Press Select on a Pokémon in the party menu to move it.
- Display more information on the move screen. [↗](https://github.com/pret/pokecrystal/wiki/Display-more-information-on-the-move-screen)
- Add 4th Stats Page [Met, DVs, Hidden Power] Thanks getkosiorekt. [↗](https://github.com/pret/pokecrystal/wiki/Add-a-fourth-stats-page)

## 3. Cosmetic Changes

- The overworld runs at 60fps instead of 30fps, so walking and scrolling are smoother.
- Altered title screen.
- Updated generic Pokémon sprites (indoor and outdoor).
- Color Pokémon pictures shown in overworld. [↗](https://github.com/pret/pokecrystal/wiki/Color-Pok%C3%A9mon-pictures-shown-in-overworld)
- Party menu icons colored by species. [↗](https://github.com/pret/pokecrystal/wiki/Color-party-menu-icons-by-species)
- New Lapras surfing sprite by DamienDoury. [↗](https://github.com/DamienDoury/pokecrystal/blob/master/gfx/sprites/surf.png)
- Unique colors for each Poké Ball thrown. [↗](https://github.com/pret/pokecrystal/wiki/Use-unique-colors-for-each-thrown-Pok%C3%A9-Ball)
- When catching, balls have new colors to better match each one, with a new animation and sound.
- Current weather icons shown in battle. [↗](https://github.com/pret/pokecrystal/wiki/Show-an-icon-for-the-current-weather)
- Time of day icons shown in battle. [↗](https://github.com/pret/pokecrystal/wiki/Show-an-icon-for-the-current-Time-of-Day)
- Added a third trainer card page for Kanto badges. [↗](https://github.com/pret/pokecrystal/wiki/Add-a-third-trainer-card-page-for-Kanto-badges)
- Colored trainer card badges for both Johto and Kanto. [↗](https://github.com/pret/pokecrystal/wiki/Colored-trainer-card-badges)
- Show the tops of leaders heads on the trainer card for Johto and Kanto. [↗](https://github.com/pret/pokecrystal/wiki/Show-the-tops-of-leaders-heads-on-the-trainer-card)
- Option to show shiny colors in Pokedex. (press select) [↗](https://github.com/pret/pokecrystal/wiki/Option-to-show-shiny-colors-in-Pok%C3%A9dex)
- [Most shiny Pokémon now have colors closer to HeartGold and SoulSilver.](docs/shiny_colors.md)
- Tiles are now still animated even if a text box is open. [↗](https://github.com/pret/pokecrystal/wiki/Tips-and-tricks#animate-tiles-even-when-textboxes-are-open)
- Restored the original Japanese sprites for Beauty, Fisher, Medium, Sage, and Swimmer♀.
- Restored the original Japanese Jynx sprites and shiny colors.
- New party menu icons. [↗](https://github.com/pret/pokecrystal/wiki/Add-a-new-party-menu-icon)
  - Icons from SoupPotato's Sour Crystal. [↗](https://github.com/SoupPotato/Sourcrystal/tree/master/gfx/icons)

## 4. Balance Adjustments

### Type and stats

- Ghost type attacks are now special and Dark type attacks are now physical. [↗](https://github.com/UberMedic7/patched-crystal/blob/Version3.0/constants/type_constants.asm)
- Chikorita, Bayleef and Meganium all got very minor buffs to defense and special defense.

### Moves

- Chikorita, Bayleef and Meganium all got revised evolution movesets and egg moves.
- Lugia and Ho-Oh now have signature moves instead of Gust. [↗](https://github.com/UberMedic7/patched-crystal/blob/Version3.0/data/pokemon/evos_attacks.asm)
- Tri-Attack can no longer inflict BRN on FIRE types and FRZ on ICE types. [↗](https://github.com/pret/pokecrystal/wiki/Prevent-Steel%E2%80%90types-from-being-poisoned-by-Twineedle)
- Entei and Raikou both now learn Roar at 41.
- Gyarados can learn Fly. [↗](https://i.imgur.com/5t4irK1.jpeg)
- Lapras can learn Waterfall.
- Quagsire can learn Waterfall
- Ditto now transforms automatically when it enters battle instead of wasting a turn using Transform.
  - Works for your Ditto and for wild and trainer Ditto.
  - Ditto transforms whenever it enters battle: as your lead, when switched in, when replacing a fainted Pokémon, when dragged out by Roar or Whirlwind, or when receiving a Baton Pass.
  - When receiving a Baton Pass, Ditto copies the opponent's stat changes instead of keeping the passed ones. Other passed effects like Substitute, Focus Energy, and confusion are still kept.
  - Transformed Pokémon now get each copied move's normal PP instead of only 5 PP per move. This also applies to other Pokémon that use Transform, like Mew.
  - Ditto will not transform if the opponent is already transformed or is in the middle of Fly or Dig. It stays as Ditto and can still use Transform manually.
  - Two Dittos cannot transform into each other. Using Transform will fail until it runs out of PP, and then Ditto is forced to use Struggle.

### Wild Levels

- Lapras wild level is now 30.

<dl><dd>

<details>
  <summary>Johto Grass Mons.</summary>
  <table>
    <thead>
      <tr>
        <th>Level Range</th>
        <th>% Increase</th>
        <th>New Range Rounded</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>01 - 02</td>
        <td>+ 85%</td>
        <td>02 - 04</td>
      </tr>
      <tr>
        <td>03 - 03</td>
        <td>+ 55%</td>
        <td>05 - 05</td>
      </tr>
      <tr>
        <td>04 - 06</td>
        <td>+ 0%</td>
        <td>04 - 06</td>
      </tr>
      <tr>
        <td>07 - 10</td>
        <td>+ 10%</td>
        <td>08 - 11</td>
      </tr>
      <tr>
        <td>11 - 15</td>
        <td>+ 12%</td>
        <td>12 - 17</td>
      </tr>
      <tr>
        <td>16 - 20</td>
        <td>+ 15%</td>
        <td>18 - 23</td>
      </tr>
      <tr>
        <td>21 - 25</td>
        <td>+ 18%</td>
        <td>25 - 30</td>
      </tr>
      <tr>
        <td>26 - 30</td>
        <td>+ 21%</td>
        <td>31 - 36</td>
      </tr>
      <tr>
        <td>31 - 35</td>
        <td>+ 24%</td>
        <td>38 - 43</td>
      </tr>
      <tr>
        <td>36 - 40</td>
        <td>+ 20%</td>
        <td>43 - 48</td>
      </tr>
    </tbody>
  </table>
</details>

<details>
  <summary>Johto Water Mons.</summary>
  <table>
    <thead>
      <tr>
        <th>Level Range</th>
        <th>New Range</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>05 - 10</td>
        <td>20 - 30</td>
      </tr>
      <tr>
        <td>15 - 15</td>
        <td>18 - 32</td>
      </tr>
      <tr>
        <td>20 - 20</td>
        <td>24 - 36</td>
      </tr>
      <tr>
        <td>25 - 25</td>
        <td>24 - 32</td>
      </tr>
      <tr>
        <td>35 - 35</td>
        <td>44 - 50</td>
      </tr>
      <tr>
        <td>40 - 40</td>
        <td>52 - 52</td>
      </tr>
    </tbody>
  </table>
</details>

<details>
  <summary>Kanto Grass Mons.</summary>
  <table>
    <thead>
      <tr>
        <th>Level Range</th>
        <th>New Range</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>01 - 15</td>
        <td>36 - 38</td>
      </tr>
      <tr>
        <td>16 - 20</td>
        <td>38 - 42</td>
      </tr>
      <tr>
        <td>21 - 25</td>
        <td>38 - 42</td>
      </tr>
      <tr>
        <td>26 - 30</td>
        <td>42 - 44</td>
      </tr>
      <tr>
        <td>31 - 35</td>
        <td>42 - 44</td>
      </tr>
      <tr>
        <td>36 - 40</td>
        <td>44 - 46</td>
      </tr>
      <tr>
        <td>41 - 45</td>
        <td>44 - 46</td>
      </tr>
    </tbody>
  </table>
</details>

<details>
  <summary>Kanto Water Mons.</summary>
  <table>
    <thead>
      <tr>
        <th>Level Range</th>
        <th>New Range</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>05 - 15</td>
        <td>36 - 38</td>
      </tr>
      <tr>
        <td>20 - 20</td>
        <td>40 - 42</td>
      </tr>
      <tr>
        <td>30 - 35</td>
        <td>42 - 44</td>
      </tr>
    </tbody>
  </table>
</details>

<details>
  <summary>Johto Grass Swarm Mons.</summary>
  <table>
    <thead>
      <tr>
        <th>Level Range</th>
        <th>New Range</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>01 - 04</td>
        <td>05 - 05</td>
      </tr>
      <tr>
        <td>10 - 14</td>
        <td>16 - 18</td>
      </tr>
    </tbody>
  </table>
</details>

<details>
  <summary>Johto Tree &amp; Rock Smash Mons.</summary>
  <table>
    <thead>
      <tr>
        <th>Level</th>
        <th>New</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>10 (trees)</td>
        <td>15</td>
      </tr>
      <tr>
        <td>15 (Rock Smash)</td>
        <td>20</td>
      </tr>
    </tbody>
  </table>
</details>

</dd></dl>

### Trainer Levels

- Johto & Kanto Gyms, Rival, E4, & Red All got level increases, smaller teams were given a new addition to make it more consistent. [↗](/data/trainers/parties.asm)

<dl><dd>

<details>
  <summary>All random trainers.</summary>
  <table>
    <thead>
      <tr>
        <th>Level Range</th>
        <th>% Increase</th>
        <th>New Range Rounded</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>01 - 05</td>
        <td>+ 10%</td>
        <td>01 - 06</td>
      </tr>
      <tr>
        <td>06 - 10</td>
        <td>+ 10%</td>
        <td>07 - 11</td>
      </tr>
      <tr>
        <td>11 - 15</td>
        <td>+ 12%</td>
        <td>12 - 17</td>
      </tr>
      <tr>
        <td>16 - 20</td>
        <td>+ 15%</td>
        <td>18 - 23</td>
      </tr>
      <tr>
        <td>21 - 25</td>
        <td>+ 18%</td>
        <td>25 - 30</td>
      </tr>
      <tr>
        <td>26 - 30</td>
        <td>+ 21%</td>
        <td>31 - 36</td>
      </tr>
      <tr>
        <td>31 - 35</td>
        <td>+ 24%</td>
        <td>38 - 43</td>
      </tr>
      <tr>
        <td>36 - 40</td>
        <td>+ 20%</td>
        <td>43 - 48</td>
      </tr>
    </tbody>
  </table>
</details>

</dd></dl>

## 5. Special Events & Encounters

- Celebi event restored with new dialogue. [↗](https://github.com/pret/pokecrystal/wiki/Restore-the-GS-Ball-Celebi-Event)
- Kanto Legendary Birds. [↗](https://github.com/UberMedic7/patched-crystal/blob/Version3.0/data/wild/flee_mons.asm)
- Reduced flee chance for Entei and Raikou (100% ~> 10% per turn).
- All legendary Pokémon now use the battle music that Suicune, Raikou and Entei have.
- Mewtwo appears in Silver Cave after you beat Red, and Mew is hidden somewhere in the game.
- The Safari Zone is open again, with all four areas from Red and Blue.
  - The entrance is at the north end of Fuchsia City, and it's open as soon as you get there.
  - Pay ¥500 for 500 steps and 30 Safari Balls, or ¥1000 for 999 steps and 60 Safari Balls.
  - The wild Pokémon are mostly fully evolved, many aren't found in the wild anywhere else, and they change between day and night. Each area has a rare one with a 1% chance.
  - See the [Encounters &amp; Evolutions guide](Encounters%20%26%20Evolutions.md#safari-zone) for every area's Pokémon and chances.
  - There are items to pick up in every area, rest houses where people share tips, and a prize for finding the Secret House.
- How Safari Zone battles work.
  - You throw Safari Balls, bait and rocks yourself, like in Red and Blue, but the odds are kinder.
  - Safari Balls catch as well as Great Balls (1.5×).
  - Bait halves the chance of the Pokémon running away for a few turns, and it doesn't make it harder to catch.
  - A rock doubles the catch rate for the rest of the battle, but the Pokémon is more likely to run for a few turns. Throwing more rocks doesn't raise it further.
  - Bait calms down an angry Pokémon and keeps the rock's bonus, so a rock followed by bait works well.
  - Faster Pokémon run away more often.
  - The game ends when you run out of steps or Safari Balls. Press Start to see how many you have left.

## Additional Information

### Questions

<dl><dd>

<details>
  <summary>Where do I find fossil Pokémon?</summary>
  <p>You can find fossils by smashing rocks with Rock Smash! You can then revive said fossils using an NPC inside the Ruins of Alph Research Center!</p>
</details>

<details>
  <summary>Is it possible to Trade & Battle in this?</summary>
  <p>Yes! But it requires 2 copies of Mended Crystal to work properly, it will not work with vanilla copies or other ROM hacks.</p>
</details>

<details>
  <summary>Are you planning to add more to this ROM hack?</summary>
  <p>I plan to add more features as the pret wiki updates with additional quality of life improvements, but only if they seem worthwhile.</p>
  <p>If you encounter any bugs or have suggestions, feel free to submit a pull request, and I will review it.</p>
  <p>As long as the changes maintain the overall feel of Generation 2, I’m open to adding more!</p>
</details>

<details>
  <summary>What items are found from smashing rocks?</summary>
  <ul>
    <li>Hard Stone</li>
    <li>Everstone</li>
    <li>Stardust</li>
    <li>Pearl</li>
    <li>Brick Piece</li>
    <li>Dome Fossil</li>
    <li>Helix Fossil</li>
    <li>Old Amber</li>
    <li>Thick Club</li>
    <li>Metal Coat</li>
    <li>Nugget</li>
    <li>Star Piece</li>
    <li>Big Pearl</li>
  </ul>
</details>

<details>
  <summary>What rewards can I get from the Battle Tower?</summary>
  <ul>
    <li>Master Ball x1</li>
    <li>Max Revive x5</li>
    <li>HP Up x5</li>
    <li>Protein x5</li>
    <li>Iron x5</li>
    <li>Carbos x5</li>
    <li>Calcium x5</li>
    <li>Rare Candy x5</li>
    <li>Nugget x5</li>
    <li>PP Up x5</li>
    <li>Dire Hit x5</li>
    <li>Guard Spec x5</li>
    <li>Berserk Gene x1</li>
    <li>Scope Lens x1</li>
    <li>Lucky Punch x1</li>
    <li>Light Ball x1</li>
    <li>Twisted Spoon x1</li>
    <li>Normal Box x1</li>
    <li>Gorgeous Box x1</li>
  </ul>
</details>

<details>
  <summary>What are Buena's Password Rewards?</summary>
  <ul>
    <li>2 Blue Card points: Ultra Ball, Full Restore</li>
    <li>3 Blue Card points: Nugget, Rare Candy</li>
    <li>5 Blue Card points: Protein, Iron, Carbos, Calcium, HP Up</li>
    <li>6 Blue Card points: PP Up</li>
    <li>7 Blue Card points: Gold Leaf</li>
    <li>8 Blue Card points: Silver Leaf</li>
    <li>9 Blue Card points: Mysteryberry, Gold Berry, Berry Juice, Lucky Punch, Mirage Mail</li>
  </ul>
</details>

</dd></dl>

### Guides

- [Pokémon location and Evolution Guide.](Encounters%20&%20Evolutions.md)
- [Build Instructions.](INSTALL.md) 

