# Karn's Chronicles

A small demo project for a **2D pixel art RPG**, built with **Godot 4.7**.

The goal is to build, step by step, the beginning of an old-school RPG: a village to explore, characters to talk to, quests that chain together based on what the player has already done, a first dangerous zone outside the village, and turn-based combat.

## The Story

**Zylrak** is an Ashwarden, a member of the Order of Ashes. He's a bit too confident and repeats his name to anyone who will listen. When he arrives at the village of Eclatvin, he finds it in distress:
- for weeks, **ghouls** have been lurking around the village and the roads are cut off;
- the **merchant** who was supposed to bring supplies and medicine never arrived.

At the inn, Oswin confides the matter to him. The regulars speak of cries heard near the **ruins of the Yrenn**, to the east—an ancient people whose writing no one has ever fully deciphered.

In the village, Brenna also asks him to find her brother **Aldric**. He went to cut wood near the lake, in the forest to the south, and never came back.

In the forest, Zylrak finds the merchant's cart overturned, covered in claw marks. The tracks lead toward the ruins.

At the foot of the ruins, an archer, **Ysolde**, takes him for the merchant's attacker and aims at him. Once the misunderstanding clears up, they team up: she's been hunting ghouls for days. The trail of blood leads to a temple carved into the mountain, its door sealed...

## Running the Game

1. Install [Godot 4.7](https://godotengine.org/download) (standard version, not .NET).
2. Open Godot, click **Import**, and select the `project.godot` file from this repository.
3. Press **F5**: the game opens on the title screen (Continue, New Game, Load, Quit). To test a map directly, open it and press **F6**.

The game displays in fullscreen at 1920×1080 (stretched to fit your screen size).

### Web Version (Browser, Desktop and Mobile)

1. Install Godot 4.7.2 export templates (in the editor: **Editor > Manage Export Templates**). Only the `web_*` files are used here.
2. Export with the **Web** preset (`export_presets.cfg`) from the editor, or via command line:
   ```bash
   godot --headless --path . --export-release "Web" build/web/index.html
   ```
3. Serve the `build/web/` folder (opening `index.html` directly from disk won't work):
   ```bash
   python3 -m http.server 8060 --directory build/web
   ```
   then open http://localhost:8060.

### The Online Site

The game is playable at **https://sarahbocognano.github.io/karns-chronicles/**, with its presentation page (the world, characters, screenshots, keyboard and touch controls).

- The page comes from the `site/` folder (`index.html`, `style.css`, `img/`); a `.gdignore` file prevents Godot from importing it.
- Each push to `main` triggers the `.github/workflows/site-web.yml` workflow, which exports the game to `jeu/`, adds the page, and publishes everything to GitHub Pages (a few minutes). You can also run it manually from the **Actions** tab.
- To preview the site locally before pushing:
  ```bash
  rm -rf build/site && mkdir -p build/site && cp -R site/. build/site/ && cp -R build/web/. build/site/jeu/
  ```
  ```bash
  python3 -m http.server 8061 --directory build/site
  ```

The build runs on a single thread: it needs no special server headers and can be dropped as-is on itch.io or static hosting. It weighs about 80 MB to download (compressed). On the web, the screen keeps a 16:9 aspect ratio (black bars on the sides if the window is wider), rendering automatically switches to *Compatibility* (WebGL 2), and the title screen has no Quit option. Sound is mixed by the game like on desktop (`audio/general/default_playback_type.web` in *Stream*): the *Sample* mode, default on the web, doesn't follow the music and ambiance fades, and the game remained silent. Unused portrait sheets `assets/portrait/1.png`, `2.png` and `3.png` are not exported. Recommended browsers: Chrome or Firefox; Safari has known issues with WebGL 2.

## Controls

| Key | Action |
| --- | --- |
| Arrow keys | Move Zylrak |
| Enter | Talk, read next line |
| M | Show / hide minimap |
| Esc | Open grimoire (Team, Equipment, Items, Treasures, Journal, System); in a menu: go back |
| Speaker icon (top right) | Mute / unmute music |

**On phone or tablet** (web version), touch controls appear (`scripts/tactile.gd`): a cross on the left to move and navigate menus, **A** (Enter), **B** (go back, close a menu), **Grimoire** (Esc) and **Map** (M) on the right. Each button sends the game the same key as the keyboard; B sends Esc marked "back only" to never open the grimoire. On-screen hints then say A and B instead of Enter and Esc. Controls hide as soon as you use the keyboard and return on first touch. The game is played in landscape: in portrait, a message asks you to turn your device.

## Current Content

### The Village
Aelis, Brenna, Oswin, Mirabelle, Godric, Pépin, the Blacksmith, and Mother Margot (at her farm-bakery, at the end of the northeast path).

- **Signs** distinguish buildings: a mug for the inn, an anvil for the smithy.
- **The signpost** at the village entrance from the forest road can be read with Enter.
- **The game's village is recentered** (`scenes/maps/VillageV2Map.tscn`, generated by `tools/make_village_v2.gd`): the inn opens onto the well square, facing the road from the forest, the smithy is in the west street. The original village, hand-drawn (`scenes/maps/VillageMap.tscn`), remains in the repository as reference. The generator also fixes two flaws in the original map: the smithy steps no longer pass over Zylrak's head, and the firs regain their pointed tops (they were cut flat).

### Chests
Six chests are hidden in the village, forest, and ruins (wooden chest with iron bands for items, golden chest for equipment). Open them with Enter: potions, mana vials, and equipment (Braided Quiver, Chain Mail, Talisman of the Ashes). An open chest stays open, even after saving.

### Contracts and Shop
- **The contract board**, right of the inn: once Oswin's quest is accepted, it displays two contracts (a golden "!" floats above it while there are any to accept). Read and accept them with Enter; accepted contracts go to the journal.
- **Contract "The Thief of Eclatvin"** (for Margot): shortly after accepting, Pépin bumps into Zylrak on the square and steals his purse (all his coins). The investigation: Margot (child footprints in the flour; she gives jerky), the peddler and old fortune-teller on the inn's upper floor, Aelis (her embroidered cushion; dog hair at her window), and Godric. With five clues, Zylrak understands: Pépin hides a dog in the tall grass at the forest edge. At the hideout, jerky tames Stone, ghouls attack (Stone fights alongside Zylrak), Pépin returns the purse, and you must choose:
  - **keep Stone**: he follows Zylrak on all maps and **sniffs out buried objects** (he runs and stops to bark; press Enter to dig);
  - **leave him with Pépin**: they sleep in Margot's barn, and Pépin gives his treasure, the **Lucky Stone**.

  Margot pays 40 coins either way. Scenes and scripts: `scenes/maps/voleur/`, `scripts/characters/chien_compagnon.gd`, `scenes/maps/flair_chien.gd`; choice in dialogues: `Cutscene.choose`.
- **Contract "In the Dark of the Cave"**: the Blacksmith entrusts his torch; at the back of the cart cave, the giant spider guards the fire-stone vein. Brought to the smithy, the stone becomes the **Flame Blade** (+3 attack), with 30 coins. Steps appear in the journal, and the objective on the minimap.
- **Poison**: spiders poison; a poisoned hero loses HP at the start of each of their turns, and poison doesn't go away on its own: it still gnaws in later battles until the hero drinks an **antidote** (in battle or from the grimoire; sold by Myrtille, two in a cave chest). The grimoire shows who is poisoned.
- **Bosses** (the temple guardian, the giant spider) enter **rage** when well wounded: they then attack twice per turn (`MonsterData.enrage_below`).
- **Coins**: Zylrak starts with 30 and earns them each victory; they appear at the bottom of the grimoire.
- **New Interiors** (`tools/make_interieurs.gd`): Margot's farm-bakery (oven, kneading trough, flour sacks) and the room Aelis rents.
- **The twins' house** (Mirabelle's door): Myrtille, her twin, sells potions (15 coins), mana vials (20 coins) and antidotes (12 coins).

### The Inn
Torvald, Théobald Moonbright, Barnaby and the hooded stranger.

On the upper floor, a bed Oswin rents for **5 coins a night** (`scenes/maps/lit_auberge.gd`): Zylrak (and Ysolde) sleep there and wake with all HP and MP, healed of poison. No need to pay when everyone is already in top shape.

### The Forest (south of the village)
Three small maps, linked by roads (music continues from one to the next):
- **The Edge**: the path down from the village, a crossroads and a meadow of tall grass.
- **The Waterfall** (west): a stream falling from the cliff, a pond and a log bridge (the lake water: `eau_lac.gdshader`, and the fall `chute_lac.gdshader`, which connect via a foam lip); the west path leads down to the lake, once Brenna asks to find Aldric.
- **The Misty Lake** (west of the waterfall, generated by `tools/make_lac.gd`): a large lake surrounded by forest, an island and its dead tree, a dock and boat, reeds, water lilies and mist drifting across the water; to the west, the glade where Aldric was cutting wood. A sign at the entrance, and a wolf head carved below...
- **Brenna's Quest** (`scenes/maps/lac/`): at the lake, Aldric's glade is ransacked (ghoul tracks, his trail to the shore). The dock's boat leads to the island, where Aldric took refuge, wounded: he saw hooded men on the shore talking of a temple under water and the black moon. **Mist Ghouls** emerge from the water (battle, can't flee); Zylrak brings Aldric home. Brenna gives the **Brenna's Ribbon** (and finally remembers Zylrak's name), Godric gives 30 coins.
- **The Cart** (east): **the merchant's cart**, overturned on the road. Once Oswin's quest is accepted, Zylrak finds clues leading to the ruins. A trail climbs from the road to **a cave**, carved into the north wall; you need the Blacksmith's torch to enter. East, the road leads to the ruins (once the cart is found).
- Wind gently sways trees, bushes and grass on all outdoor maps (forest, lake, ruins, village): shader `vent.gdshader`, placed in forest maps and added to others on arrival via autoload `scripts/vent.gd` (village trees, painted as tiles, have their own version: `vent_tuiles.gdshader`).
- **Random encounter zones** everywhere outside the entrance.

### Sounds
Sound effects everywhere (autoload `Sons`, `scripts/sons.gd`, files in `assets/audio/sons/`): menus and dialogues, Zylrak's footsteps (depending on ground: earth, wood, stone), looping ambiance under music (forest, cave, interior, waterfall), house doors, chests and finds, purchases and coins, the dog barking, the boat; in combat, sword strikes (the same sound when a monster hits), arrows, Signs, potions, monster cries (depending on the monster: `MonsterData.cri`), poison, rage, victory, defeat, leveling up. Battles without fleeing (guardians, bosses) have their own music, and the cave has its own. The sound button mutes music and sound effects.

### Lighting
Each map has its light (`scripts/eclairage.gd`, placed on arrival): Eclatvin at dusk with lanterns lit, the forest green and dim (darker around the attacked cart), the ruins at sunset; interiors in warm shadow, lit by their torches, candles, fireplaces, Margot's oven, smithy embers and window light. Flames flicker (`scenes/maps/lueur.gd`). The cave, temple and lake keep their own lighting. No day/night cycle for now.

### Menus
- **Title screen** on launch: Continue (last save), New Game, Load, Quit.
- **New Game**: an old-school intro (prologue written letter-by-letter over game maps; press Enter to skip), then Zylrak arrives at the village from the forest road and walks alone to the inn; fade to black, and Oswin ambushes him.
- **Minimap** (key M): Zylrak (gold arrow), Ysolde (blue dot), NPCs with quests to give (gold diamond), and quest objectives: a green dot that pulses when on the map, otherwise a green arrow on the exit leading there (`scripts/objectifs.gd`).
- **Grimoire** (Esc, on maps, outside battle and dialogue; the game pauses), in *Dark Ages UI* colors: ornate frame, tabs, parchments, inventory cases.
  - ← → to change tabs, Enter to enter a tab, Esc to go back then close.
  - **Team**: one card per hero (portrait, level, HP/MP/XP bars, stats, Signs or talents).
  - **Equipment**: weapon, armor and accessory for Zylrak and Ysolde; see the effect on stats before equipping. Zylrak finds the *Merchant's Ring* under the cart crates.
  - **Items**: inventory grid with icons, description, and who to give potions and vials to.
  - **Treasures**: the engraved fragments of the Yrenn.
  - **Journal**: current quests and their steps.
  - **System**: save anywhere in one of **3 slots** (place, level, playtime, date), load, return to title screen.

### Combat
- Turn-based, triggered randomly in dangerous zones.
- **Zylrak**: Attack, Signs (Fire, Rampart of Ashes, Phoenix…), Items, Flee.
- **Ysolde**, once she's joined: Attack (a bow shot), Talents (Piercing Arrow, Arrow Rain, **Pillage**: she steals a potion or mana vial from a monster), Items, Flee.
- Potions and vials go to the ally of your choice; a downed hero revives at victory; defeat only happens if the whole team falls.
- Leveling: Ysolde progresses with Zylrak; each has their own announcement ("Level N!" above them, then their gains).

### The Cave Trail (above the cart)
Three rooms plunged in darkness (generated by `tools/make_grotte.gd`, tiles from *Caves* pack), lit by the torch Zylrak holds (`scenes/maps/torche_joueur.gd`):
- **The Entrance**: stalactites, blue crystals, and daylight entering behind you.
- **The Web Corridor**: webs and mummified prey; spiders attack.
- **The Ore Chamber**, lit red by fire-stone, where the giant spider waits (battle, can't flee, `scenes/maps/grotte_scenario.gd`).

### The Ruins of the Yrenn (east of the forest)
- **The Ascent**: a glade scattered with ruins, a rock face and its stone staircase (a sign at the entrance warns of dangers). Ysolde waits for Zylrak here, then follows him everywhere.
- **The Temple Courtyard**: a facade carved at the foot of a ridge, its door sealed with blue stone, and dawn sky above the peaks.
- **The Door Puzzle**: arriving at the courtyard, Zylrak follows blood trails to the sealed door, locked by magical light. Four slots await engraved stones: find the **four fragments** that shine in the ruins (two on the ascent, two on the courtyard), then place them in the right order (they're offered shuffled). Théobald at the inn gives the hint.

### The Temple of the Yrenn (behind the sealed door)
Three rooms, deeper and deeper (generated by `tools/make_temple.gd`):
- **The Vestibule**: four murals tell of the Beast (read them with Enter at the wall base). In the middle, a circle traced in ash: the flame of the Order of Ashes, inverted, painted with the merchant's blood.
- **The Gallery**: a long corridor haunted by ghouls, zombies and skeletons, with an alcove on each side (the Amulet of the Yrenn, potions).
- **The Guardian's Chamber**: the great ritual circle, seals on the floor, statues of Yrenn mages, torches and braziers. At the back, before the altar, stands the guardian, and the merchant's body lies beside it.

**The Guardians and Soul Fragments.** The Yrenn shattered the Beast's soul into four shards, one per temple, and bound their own souls to the seals to guard them. Under the black moon, the shard devoured the Yrenn guarding it and took his armor; the cult (renegade Order of Ashes members) broke the seal with the merchant's blood. Zylrak must defeat the corrupted guardian (you can't flee this battle), then lock the black ember escaping from it in ash: that was the Ashwardens' role, heirs to the Yrenn. He gets the **soul fragment**; on the altar, the **Scroll of the Yrenn** explains he must gather all four and return them together to the flame to reseal the Beast, and shows the next temple (the Wolf, beneath the lake). Zylrak examines the merchant's body, then returns to tell Oswin, who rewards him: the merchant's quest ends there. Ysolde stays: ghouls will keep rising from the earth while the Beast stirs, and she swore never to let anyone disappear before her eyes again; she joins Zylrak to the Wolf Temple.

## Project Organization

```
assets/
  fonts/        Cinzel font
  portrait/     NPC portraits (expression sheets + AtlasTexture per expression)
  sprites/      characters and tilesets (Szadi art)
  ui/           dialogue box
resources/
  dialogues/    one conversation per .tres file, sorted by NPC
  shaders/      animated water, wind in vegetation, forest ambiance
  tilesets/     forest tilesets
scenes/
  characters/   Player.tscn (Zylrak)
  Dialog/       dialogue box and dialogue resources
  maps/         maps (village, inn, floor, smithy, forest, ruins) and their scripts
scripts/
  player_data.gd       autoload: HP, inventory, quest flags
  scene_transition.gd  autoload: map change with fade to black
```

## Credits

- Tilesets and decor: **Szadi art** (RPG Worlds packs, including *Caves*: see `assets/sprites/tilesets/Caves/LICENSE_szadiart.txt`).
  - ruins: *RPG Worlds Decorative Props* (https://szadiart.itch.io/rpg-worlds-decorative-props);
  - temple and stairs: *RPG Buildings and Interriors – CASTLE* (https://szadiart.itch.io/rpg-buildings).
- Sky and peaks above the temple: painted for the project (`tools/paint_backdrop.gd`).
- **Title screen background**: *Landscape sketch* by **simonfetscher** (https://www.deviantart.com/simonfetscher/art/Landscape-sketch-593042330) — used with permission, credit required.
- Font: **Cinzel** (Google Fonts, SIL Open Font License).
- Undead monsters: **Fat Cat Games**, pack *10 FREE Undead fantasy JRPG pixelart characters* (https://fatcatgamesstudio.itch.io/10-jrpg-pixelart-battlers).
- Spiders: *LPC Spider* by **Stephen Challener (Redshrike)**, with **William.Thompsonj** — CC-BY 3.0 (https://opengameart.org/content/lpc-spider).
- Zombie: *[LPC] Zombie* by **Benjamin K. Smith (BenCreating)**, commissioned by castelonia, based on **Stephen Challener (Redshrike)**'s LPC base and **Johannes Sjölund (wulax)**'s animations — CC-BY-SA 3.0 (https://opengameart.org/content/lpc-zombie).
- Music:
  - **menu and village** (*Ashen Sanctuary - Bonfire Rest*): *Universal Pack: Dark Fantasy Crypts & Souls* — used with credit;
  - **spider dungeon** (*Gothic Crypt - Dungeon Exploration*): *Universal Pack: Dark Fantasy Crypts & Souls* — used with credit;
  - **temple of the Yrenn** (*Temple of Illas*): *Bonfires - Dark Fantasy Music* — used with credit;
  - **forest** (*Nightfall*): *Bonfires - Dark Fantasy Music* — used with credit;
  - village (*The Apothecary*), inn (*The Tavern Keeper*), smithy (*The Blacksmith*): *Exploration Fantasy Free Pack* by **EugeneDesMusic** — GameDev Market license (https://www.gamedevmarket.net/asset/exploration-fantasy-free-pack);
  - lake (*Place_Lake_Loop*), cave (*Atmosphere_Dark_Creepy_Loop*) and boss battles (*Theme_Decisive Battle_Loop*): *Music For Your RPG* by **The Sound Guild** — GameDev Market license (https://www.gamedevmarket.net/asset/music-for-your-rpg);
  - additional tracks from *Universal Pack: Dark Fantasy Crypts & Souls* and *Bonfires - Dark Fantasy Music* available for future areas.
  - ruins (*Sunrise Over the Ruins*): *Emotional And Cinematic Music Pack for RPGs* by **lullemusic** — GameDev Market license (https://www.gamedevmarket.net/asset/emotional-and-cinematic-music-pack-for-rpgs);
  - combat: *JRPG/RPG Combat Exploration Theme* (loop version) by **lardven** — GameDev Market license (https://www.gamedevmarket.net/asset/jrpgrpg-combat-exploration-theme).
- Sound effects and ambiances:
  - *Free Fantasy SFX Pack* by **TomMusic** (https://tommusic.itch.io): footsteps (earth, wood, stone), sword, bow, fire spells, chests, doors, torch, looping ambiances (forest, cave, interior, waterfall);
  - *400 Sounds Pack* and *96 Extra SFX* by **Chequered Ink** (https://ci.itch.io/400-sounds-pack): harpsichord jingles (victory, level, defeat, validation), interface, book, coins, shovel, potion;
  - CC0: *Interface Sounds* by **Kenney** (dialogue); *80 CC0 creature SFX* and *80 CC0 RPG SFX* by **rubberduck** (monster cries, barks; https://opengameart.org/content/80-cc0-rpg-sfx).
- Chests: generated with Copilot in Szadi art style, then cut up.
- Blood on ground: *Horror Fantasy Assets* by **Stealthix** — CC0 (https://opengameart.org/content/horror-fantasy-assets).
- Combat backgrounds: generated with Copilot, then pixelated.
- Lake: water, shores and scenery (reeds, water lilies, dock, boat, rocks, mist) generated with Copilot; shoreline grass made transparent (`tools/dev/draw_lac.gd`).
- Temple of the Yrenn: murals, floor seals, great ritual circle, engraved fragment stones, mage statues, bones, roots and moss, chamber battle background, generated with Copilot; torch and brazier animations, crystals, jars: Szadi art.
- Inn and smithy signs: generated with Copilot, then reduced and pixelated.
- Portraits of Margot, Myrtille, the peddler and old fortune-teller: generated with Copilot, background cut out by `tools/dev/import_portraits.gd`.
- Stone, the stray dog (walk, sit, sniff, bark): generated with Copilot.
- Aldric's portraits: generated with Copilot.
- Interface (combat and menus):
  - frames and bar outlines: *Tiny RPG – Mana Soul GUI* by **Gabriel « tiopalada » Lima** — CC0 (https://tiopalada.itch.io/tiny-rpg-mana-soul-gui);
  - bar fills: Pixel UI Fantasy Free by heyheythere - https://heyheythere.itch.io/pixel-ui-fantasy-free - CC BY 4.0;
  - grimoire (ornate frame, parchments, tabs, cases, bars): *Dark Ages UI* by **Hypnobius** — commercial use allowed (https://hypnobius.itch.io/dark-ages-ui);
  - menu hand: *Hand cursor* by **andreyin** — CC0 (https://opengameart.org/node/89568).

## Coming Soon

- The Wolf Temple, beneath the lake.
