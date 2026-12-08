# SkinnyMcSkin – Minecraft Datapack for Spawning Mannequins with Player Skins

SkinnyMcSkin is a lightweight Minecraft Java Edition datapack that lets you summon a minecraft:mannequin entity wearing any player skin texture at your current location, using a single macro function command. Instead of manually writing long summon commands with NBT data, you simply run /function skiny:spawn {file:"skin_name"} and the datapack's macro function, spawn.mcfunction, builds the full summon command for you: it spawns a non-moving, persistent mannequin with a gold-colored custom name and a profile texture that points to a skin file you placed in a resource pack. This is ideal for map makers, server builders, shop displays, NPC showcases, or anyone who wants to display character skins as standing mannequins in the world without needing a plugin or mods.

## Install

1. Download or clone this repository to get the `pack.mcmeta` file and the `data/skiny/function/spawn.mcfunction` file.
2. Place both files into a folder named `SkinnyMcSkin` so the structure looks like this:
   - `SkinnyMcSkin/pack.mcmeta`
   - `SkinnyMcSkin/data/skiny/function/spawn.mcfunction`
3. Copy the `SkinnyMcSkin` folder into the `datapacks` folder of the world where you want to use it:
   - Single player: `.minecraft/saves/<your_world>/datapacks/SkinnyMcSkin`
   - Server: `<server_folder>/<world_name>/datapacks/SkinnyMcSkin`
4. In game, run `/reload` (or rejoin the world) and confirm the datapack loaded with `/datapack list`. It should appear as `file/SkinnyMcSkin`.
5. The pack uses `pack_format 81`, so it targets the Minecraft version that uses pack format 81. If your game reports an incompatible pack, update the `pack_format` value in `pack.mcmeta` to match your version.

## Use

1. Prepare your skin textures (see the section below for where to put the .png files in a resource pack).
2. Stand where you want the mannequin to appear.
3. Run the command:

   /function skiny:spawn {file:"skin_name"}

   Replace `skin_name` with the name of your texture file (without the `.png` extension). For example, if your file is `assets/minecraft/textures/entity/player/hero.png`, use:

   /function skiny:spawn {file:"hero"}

4. A mannequin is summoned at your location with:
   - the skin texture resolved from the resource pack path `minecraft:entity/player/$(file)`,
   - `NoAI:1b` so it never moves or acts,
   - `PersistenceRequired:1b` so it does not despawn,
   - a gold custom name showing `Mannequin: <file>` so you can identify it.
5. Repeat the command with different file names to spawn different skinned mannequins.
6. To remove a mannequin, use a selector such as `/kill @e[type=minecraft:mannequin,limit=1,sort=nearest]` while looking at it.

### Where to put the .png files in a Resource Pack

The function references the texture as `minecraft:entity/player/$(file)`. For that path to resolve, the .png files must be placed in a resource pack at:

- `<resource_pack>/assets/minecraft/textures/entity/player/<file>.png`

For example, for `hero.png`:

- `assets/minecraft/textures/entity/player/hero.png`

Steps:

1. Create a resource pack folder with a `pack.mcmeta` (this datapack does not include one for the resource pack; make a standard one).
2. Inside it, create the folders `assets/minecraft/textures/entity/player/`.
3. Copy your skin `.png` files (standard 64x64 player skin format) into that `player` folder.
4. Load the resource pack in game (Options > Resource Packs, or place the folder/zip in `.minecraft/resourcepacks` and enable it).
5. With both the datapack and the resource pack active, `/function skiny:spawn {file:"hero"}` will spawn a mannequin wearing the `hero.png` skin.

Note: the macro argument `file` is substituted as raw text into the NBT, so always pass a simple file name without quotes or special characters inside the value.

---

More Minecraft plugin projects by EnderDevelopment: https://github.com/EnderDevelopment

Project page: https://dash.enderdevelopment.com/community/d6473d94-8a23-4f0f-ae26-97c0fb589fa3?utm_source=github&utm_medium=readme&utm_campaign=auto_publish&utm_content=d6473d94-8a23-4f0f-ae26-97c0fb589fa3
