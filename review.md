# Codex conversation

## User

Act as a senior software engineer performing an independent technical review of this repository.

First, familiarize yourself with the entire project, its architecture, dependencies, entry points, and intended functionality.

Do not modify any source files.

Evaluate architecture, logical correctness, edge cases, performance, security, reliability, maintainability, unnecessary complexity, and test coverage.

For each finding, provide severity, file path and line number, explanation, supporting evidence, recommended solution, and confidence.

Distinguish verified defects from speculative concerns. Do not recommend changes purely based on stylistic preferences. Ask me about intended functionality when requirements are ambiguous.

## Assistant

I’ll map the project and its entry points first, then trace the main gameplay flows and check the available tests. I’ll keep the review read-only and flag any behavior that depends on your design intent.

## Activity

    $ Get-Location; git status --short; Get-ChildItem -Force | Select-Object Mode,Name; git ls-files | Group-Object {[System.IO.Path]::GetExtension($_)} | Sort-Object Count -Descending | Format-Table Count,Name; rg --files -g '*.md' -g '*.gd' -g '*.cs' -g '*.gdextension' -g '*.godot' | Sort-Object
    
    Path
    ----
    C:\Dev\GameDev\Projects\godot\BasementDwellers
    
    Mode : d--h--
    Name : .git
    
    
    Mode : d-----
    Name : .godot
    
    
    Mode : d-----
    Name : .import
    
    
    Mode : d-----
    Name : .vscode
    
    
    Mode : d-----
    Name : addons
    
    
    Mode : d-----
    Name : Assets
    
    
    Mode : d-----
    Name : logs
    
    
    Mode : d-----
    Name : scripts
    
    
    Mode : d-----
    Name : Src
    
    
    Mode : -a----
    Name : .gitattributes
    
    
    Mode : -a----
    Name : .gitignore
    
    
    Mode : -a----
    Name : BDTempICCON-256.ico
    
    
    Mode : -a----
    Name : CLAUDE.md
    
    
    Mode : -a----
    Name : default_env.tres
    
    
    Mode : -a----
    Name : export_presets.cfg
    
    
    Mode : -a----
    Name : icon.ico
    
    
    Mode : -a----
    Name : project.godot
    
    
    Mode : -a----
    Name : README.md
    
    
    
    
    Count Name
    ----- ----
      526 .import
      272 .ogg
      121 .png
      109 .wav
      103 .md5
       96 .uid
       93 .gd
       84 .tscn
       58 .stex
       23 .json
       19 .mp3
       14 .sample
        9 .tres
        6 .py
        5 .ase
        3 .ttf
        3 .log
        3 .gdshader
        3 .oggstr
        2 .cfg
        2 .ico
        2 .md
        2 .sifz
        1 .godot
        1 .gitattributes
        1 .gitignore
        1 .aseprite
        1 .ini
    
    
    addons\GodotTIE\GodotTIE_plugin.gd
    addons\GodotTIE\text_interface_engine.gd
    Assets\PracAnim\Node2D.gd
    Assets\PracAnim\ShaderTester.gd
    CLAUDE.md
    project.godot
    README.md
    Src\Actors\Alex\Alex.gd
    Src\Actors\Alex\Attacks\Equalizer.gd
    Src\Actors\Alex\Attacks\MusicNote.gd
    Src\Actors\Alex\Attacks\NoteGem.gd
    Src\Actors\Alex\Attacks\SpaceBubble.gd
    Src\Actors\Alex\Attacks\Staff.gd
    Src\Actors\Alex\Attacks\Vinyl.gd
    Src\Actors\Alex\Confetti.gd
    Src\Actors\Alex\Phases\AlexStage.gd
    Src\Actors\Alex\Phases\Stage1.gd
    Src\Actors\Alex\Phases\Stage2.gd
    Src\Actors\Alex\Phases\Stage3.gd
    Src\Actors\ArenaStage.gd
    Src\Actors\Boss.gd
    Src\Actors\BossStage.gd
    Src\Actors\Gabe\Attacks\AppleLogo.gd
    Src\Actors\Gabe\Attacks\BeachBall.gd
    Src\Actors\Gabe\Attacks\CakeSlice.gd
    Src\Actors\Gabe\Attacks\Car.gd
    Src\Actors\Gabe\Attacks\FireLine.gd
    Src\Actors\Gabe\Attacks\Gerald.gd
    Src\Actors\Gabe\Attacks\IceCreamCake.gd
    Src\Actors\Gabe\Attacks\RoadRoller.gd
    Src\Actors\Gabe\Attacks\Tire.gd
    Src\Actors\Gabe\Attacks\Wrench.gd
    Src\Actors\Gabe\Blessing.gd
    Src\Actors\Gabe\Gabe.gd
    Src\Actors\Gabe\Halo.gd
    Src\Actors\Gabe\Menacing.gd
    Src\Actors\Gabe\Phases\GabeStage.gd
    Src\Actors\Gabe\Phases\Stage1.gd
    Src\Actors\Gabe\Phases\Stage2.gd
    Src\Actors\Gabe\Phases\Stage3.gd
    Src\Actors\Mike\Attacks\Cursor3D.gd
    Src\Actors\Mike\Attacks\EdgeWall.gd
    Src\Actors\Mike\Attacks\Extrude.gd
    Src\Actors\Mike\Attacks\LoopCut.gd
    Src\Actors\Mike\Attacks\RenderTile.gd
    Src\Actors\Mike\Attacks\Slash.gd
    Src\Actors\Mike\Attacks\Weapon.gd
    Src\Actors\Mike\Attacks\WireCube.gd
    Src\Actors\Mike\Mike.gd
    Src\Actors\Mike\Phases\MikeStage.gd
    Src\Actors\Mike\Phases\Stage1.gd
    Src\Actors\Mike\Phases\Stage2.gd
    Src\Actors\Mike\Phases\Stage3.gd
    Src\Actors\Mitch\Attacks\KidneyShard.gd
    Src\Actors\Mitch\Attacks\KidneyStone.gd
    Src\Actors\Mitch\Malocchio.gd
    Src\Actors\Mitch\MalocchioPath.gd
    Src\Actors\Mitch\Mitch.gd
    Src\Actors\Mitch\PaintBrushBullets\BoomerangBullet.gd
    Src\Actors\Mitch\PaintBrushBullets\BoomerangBulletRow.gd
    Src\Actors\Mitch\Phases\MitchStage.gd
    Src\Actors\Mitch\Phases\Stage1.gd
    Src\Actors\Mitch\Phases\Stage2.gd
    Src\Actors\Mitch\Phases\Stage3.gd
    Src\Actors\Player\Player.gd
    Src\Actors\Rafi\Phases\Stage1.gd
    Src\Actors\Rafi\Phases\Stage2.gd
    Src\Actors\Rafi\Phases\Stage3.gd
    Src\Actors\Rafi\Rafi.gd
    Src\CutScenes\Intro.gd
    Src\CutScenes\IntroAlex.gd
    Src\CutScenes\IntroGabe.gd
    Src\CutScenes\IntroMike.gd
    Src\CutScenes\IntroMitch.gd
    Src\CutScenes\IntroRafi.gd
    Src\Interface\AttackBar.gd
    Src\Interface\DialogueBox.gd
    Src\Interface\HitCamera.gd
    Src\Interface\Main.gd
    Src\Interface\Menus\BossSelect.gd
    Src\Interface\Menus\DeathMenu.gd
    Src\Interface\Menus\FireSprite.gd
    Src\Interface\Menus\MainMenu.gd
    Src\Interface\Menus\MenuButton.gd
    Src\Interface\Menus\OptionMenu.gd
    Src\Interface\PlayerUI\Interface.gd
    Src\Interface\RageEffect.gd
    Src\Interface\SpeechBubble.gd
    Src\objects\Bouncer.gd
    Src\objects\HitSpark.gd
    Src\objects\LaserBeam.gd
    Src\objects\PixelArt.gd
    Src\objects\Projectile.gd
    Src\objects\WarningZone.gd
    Src\Progress.gd
    Src\Settings.gd
    ✓ • 1.24s

## Activity

    $ Get-Content README.md,CLAUDE.md,project.godot; git ls-files scripts logs; git log -5 --oneline; Get-Command godot*; Get-ChildItem Src -Recurse -Filter *.gd | Sort-Object Length -Descending | Select-Object -First 25 Name,Length
    # BasementDwellers
    Personal Game for Friends
    # CLAUDE.md
    
    This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.
    
    ## Project
    
    BasementDwellers is a small Godot game made for friends: bullet-hell style boss fights (Mitch, Gabe, Mike, Rafi and finally Alex, three stages each) framed by typewriter-text cutscenes and dialogue. All game code is GDScript under `Src/`. There is no test suite, linter, or build script. You run and export the game through the Godot editor, or launch it from VS Code with the `godot-tools` launch config in `.vscode/launch.json`.
    
    ## Engine version and checking changes
    
    - The project targets **Godot 4.7** (editor path in `.vscode/settings.json`). It was ported from Godot 3 on the `godot4-port` branch, so write Godot 4 GDScript only: `@onready`, `await`, `Callable`, `instantiate()`, `change_scene_to_file()`.
    - Godot 3 habits that broke during the port and still matter:
      - `String.right(n)` now returns the last `n` characters. Use `substr(n)` for "from position n".
      - Godot 4 refuses `add_child` while the tree is adding or removing nodes. Connect `tree_exiting`-style signals with `CONNECT_DEFERRED` if the handler spawns nodes.
      - Camera2D has no `clear_current()`. `OnHitCamera` is `enabled = false` and gets toggled on for hits.
      - `AnimationPlayer.stop()` resets the animation visually. Use `pause()` to freeze one where it is.
    - Collision detection is one-way in Godot 4: a node only detects layers in its *own* mask. Godot 3 also matched when the *other* node's mask covered this node's layer, and the original scenes rely on that.
      - `Player/ProjectileDetector` mask is 5 (layer 1 + "Projectiles").
      - The `Player` body mask is 15, which includes the BattleSquare walls on layer 4 (value 8).
      - A new projectile must sit on a layer in the detector's mask and expose a `damage` property.
    - Fonts in Godot 4 carry no size. Fonts are `FontVariation` resources wrapping the `.ttf`, and each Control sets `theme_override_font_sizes/*`. The GodotTIE intro text uses the plugin's `FONT_SIZE` export.
    - The project-wide texture filter is Nearest (pixel art). Nodes that should be smoothed set `texture_filter = 2` (Linear). Shader samplers set filter and repeat hints on the uniform, e.g. `repeat_enable` for the scrolling fire noise.
    - Godot 3 â†’ 4 differences that changed visuals, in case more turn up:
      - **Animation tracks:** a *continuous* value track applies its first key's value even before that key's time; Godot 3 left the property alone until then. Don't animate one property with two tracks. Use one track, with transition 0 (constant) on keys that should hold.
      - **Shader screen coordinates:** `SCREEN_UV` starts at the top-left in Godot 4 and at the bottom-left in Godot 3. The summon shockwave's `center` is in Godot 4 coordinates.
      - **Shader texture sampling:** samplers have no import flags any more. Particle shaders repeat by default, so give `uniform sampler2D` explicit `repeat_disable`/`filter_*` hints.
    - The black combat background comes from `default_clear_color`. Main's background ColorRect runs the shockwave shader, which samples the screen.
    - Most `.tscn` files are still in the old text format (numeric `id=` values). Godot rewrites a file in the new format when you save it in the editor; both formats load fine.
    - When writing a `.tscn` by hand, a node-typed export (such as a boss's `mouth`) needs `node_paths=PackedStringArray("mouth")` in the node's header. Without it the `NodePath` is silently dropped.
    - Running `--import` from the command line can rewrite hundreds of `.import` files with LF line endings and no other change. Restore those with `git checkout` rather than committing them.
    - `.godot/` (Godot 4 cache) and `.import/` (old Godot 3 cache) are gitignored.
    - Audio uses the Music and SFX buses (`Assets/Sound/default_bus_layout.tres`); every AudioStreamPlayer belongs on one of them. The `Settings` autoload (`Src/Settings.gd`) applies the saved volumes at startup, and the options menu edits them.
      - The volumes are saved in `user://settings.cfg`.
      - Volumes are linear, 0 to 1.
    - There are no automated tests. To check changes headlessly, use the console binary: `Godot_v4.7.2-stable_win64_console.exe --headless --path . <scene.tscn> --quit-after <frames>` runs a scene and prints script errors. Run `--headless --import` first after adding a `class_name`, so it is registered. Scripts run with `-s` don't get autoloads, so code that uses `Settings` has to be tested from a scene.
    - Driving the fight end to end needs a throwaway `extends SceneTree` script run with `-s` and `--fixed-fps 60`, which makes runs deterministic. Inject `ui_accept` from a `process_frame` handler with `Input.parse_input_event` followed by `Input.flush_buffered_events()`. That is how real input arrives, at the start of a frame, and it reaches both polling code and `_unhandled_input`.
    - `Assets/PracAnim/ShaderTester.tscn` references a missing `boyz.png`. This was already broken in Godot 3, and the scene is scratch.
    
    ## Scene flow
    
    `Src/CutScenes/Intro.tscn` (main scene) â†’ `Src/Interface/Menus/MainMenu.tscn` â†’ `Src/CutScenes/IntroMitch.tscn` â†’ `Src/Interface/Main.tscn` (Mitch's fight) â†’ `Src/CutScenes/IntroGabe.tscn` â†’ `Src/Interface/GabeFight.tscn` â†’ `Src/CutScenes/IntroMike.tscn` â†’ `Src/Interface/MikeFight.tscn` â†’ `Src/CutScenes/IntroRafi.tscn` â†’ `Src/Interface/RafiFight.tscn` â†’ `Src/CutScenes/IntroAlex.tscn` â†’ `Src/Interface/AlexFight.tscn` â†’ `Src/Interface/Menus/TheEnd.tscn` after Alex's third stage.
    
    - The main menu's Load button opens `Src/Interface/Menus/BossSelect.tscn`, which starts at a boss's entrance instead of at Mitch. The story carries on from there as usual. A new boss needs a line in `BossSelect.gd`'s `BOSSES` table to show up there.
      - It only lists Mitch and the bosses the player has reached. When a boss dies, `Main._boss_dies()` unlocks its `next_scene` through the `Progress` autoload (`Src/Progress.gd`), saved in `user://progress.cfg`. Delete that file to lock them all again.
    - Each boss's `next_scene` export says where to go once it dies.
    - Dying in a fight goes to `DeathMenu.tscn`. Its Restart button returns to that same fight: every fight stores its own path in the static `DeathMenu.fight_scene` when it starts.
    
    Scenes switch with `get_tree().change_scene_to_file(...)` and hard-coded `res://` paths. Moving or renaming a scene file means updating those string literals.
    
    ## Boss fight architecture
    
    `Src/Interface/Main.gd` runs a fight against any `Boss` as a few coroutines. `Main.tscn` sets its `boss_scene` export to Mitch; `MikeFight.tscn`, `GabeFight.tscn`, `RafiFight.tscn` and `AlexFight.tscn` inherit `Main.tscn` and swap in the other bosses. Main adds the boss behind the arena when the fight starts.
    
    `Src/Actors/Boss.gd` (`class_name Boss`) owns the boss's health, banter and active stage. Everything boss-specific is an export on the boss's scene (`Mitch.tscn`, `Mike.tscn`, `Gabe.tscn`, `Rafi.tscn`, `Alex.tscn`):
    - `stages`, plus `stage_end_dialogues` and `stage_music`, one entry per stage. A null music entry keeps the previous stage's music playing. An `AudioStreamSynchronized` entry (such as `Gabe/GabeTheme.tres`) is a set of layers of one piece played in sync: Main starts it on its first layer and, as the fight starts, crossfades it into its last (`EVOLVE_DELAY`, `EVOLVE_SECONDS`), on a copy so the shared resource stays as it is.
    - `fight_*` and `dialogue_*` placement: where the boss stands while attacking, and while talking between stages.
    - `banter`, and the `mouth` node and offset that speech bubbles point at.
    - `death_texture`, `death_offset` and `death_scale` for the pixel-shatter death effect.
    
    A boss scene also needs an `AnimationPlayer` with `idle` and `hit` animations, and a `DeathSound` player.
    
    1. **Stages.** `boss.start_stage(index)` instances that stage as the boss's child, resets the boss's health and forwards the stage's `attacks_finished` signal. Every stage extends `Src/Actors/BossStage.gd` (`class_name BossStage`):
       - `start()` is the opening and `resume()` is one round of attacks. Both are linear coroutines that use `await wait(seconds)` and end with `attacks_finished.emit()`.
       - Use `wait()`, not `get_tree().create_timer()`. Its Timer is a child of the stage, so a freed stage drops the sequence cleanly.
       - Mitch's stages extend `MitchStage`, which has `spawn_boomerang`, `spawn_boomerang_row`, `spawn_boomerang_sweep` and `spawn_kidney_stone`. Projectiles are configured before `add_child` and live in Mitch's coordinate space, because the stage is his child. The exception is his kidney stones (`Mitch/Attacks/KidneyStone.gd`), drawn in pixel art like the other bosses' attacks: they are top-level and placed in arena space, so they don't get his 1.8x scale. A shadow grows where one will land as it falls; it sits there briefly after landing, and the ones in the second half of stage 2 shatter into `KidneyShard`s.
       - Mike's, Gabe's and Alex's stages extend `MikeStage`, `GabeStage` and `AlexStage`, which share `Src/Actors/ArenaStage.gd`. They spawn into `arena`, a top-level node at the arena's centre, so positions are in arena space (the inner walls are `ARENA_HALF_SIZE` away) and stay put when the boss moves.
       - Rafi's fight is a placeholder until he has a theme: his stage 1 extends `MikeStage` and his stages 2 and 3 extend `GabeStage`, reusing their attacks.
       - Alex's rounds keep time: `AlexStage.beats(n)` waits n beats at its `BPM`.
       - Mike's stage 1 uses the medieval weapons in `Assets/Sprites/Mike/weapons/`, redrawn in the game's black and white by `Assets/Shaders/Monochrome.gdshader` (`Monochrome.tres`): a white outline round the silhouette, with grey and black inside. `MikeStage` loads every PNG in that folder, so adding or removing a sprite needs no code change. The long narrow ones are used for slashes and the falling rows.
         - `Mike/Attacks/Weapon.gd` flies head first, and can hang first: tracking the player, rattling as a warning, wearing a Blender keyframe.
         - `Mike/Attacks/Slash.gd` swings one round a pivot after a dashed outline of the sector it will sweep. Its hitbox is the slice swept since the last physics frame, so the fast swing can't skip over the player.
         - The round avoids the thrown weapons and crossfire the other bosses use. It has a keyframe volley (weapons load on a slow beat, then play back as a rapid stream, each re-aimed), slashes, rings that close round the player and fire all at once, and rows of one blade arrayed across the arena.
       - Their other attacks are drawn in code as chunky pixels with `Src/objects/PixelArt.gd`, so they need no sprites. Rectangles that warn before they hurt (loop cuts, render tiles) extend `Src/objects/WarningZone.gd`, and projectiles that bounce round the arena (the tyres in Rafi's fight, Alex's records) extend `Src/objects/Bouncer.gd`. Pictures such as Gabe's apples and cars are drawn from strings with `PixelArt.bitmap()`. `GabeStage.spawn_apple_shot()` marks a path with a blinking line of fire (`Gabe/Attacks/FireLine.gd`, harmless), then fires a fast apple down it; stage 1 fires them in quick succession. Stage 2 is his garage: thrown wrenches (`Wrench`), a test drive and rush hour through the traffic lanes, and ice cream cakes (`IceCreamCake`, harmless) on the walls shooting `CakeSlice`s.
    2. **Player's turn.** `Main._player_turn()` hides the `"defense"` group and calls `stage.on_player_turn_started()`. It then spawns `AttackBar` and awaits its `struck(damage)` signal, awaits `boss.play_hit()`, and applies the damage.
       - `AttackBar.gd` draws the bar itself in pixel art and rates the hit. Its sweep (`PERIOD`, `FAST_PERIOD`) and damage bands (`BANDS`) are constants at the top; the damage falls linearly from 100 in the middle to 0 at the ends. The indicator starts at the right-hand end, so there is no free hit when the bar appears.
       - Each boss's `hit` animation drives its `Hit` node (`Src/objects/HitSpark.gd`) through frames 2 to 15, which draw the strike in white pixels: a ring with a slice through it, then a thick zigzag lightning bolt along the slice that flickers once, thins and throws off a few sparks. Its per-frame tables are at the top of the script. Mitch's is scaled to undo his 1.8x, so its pixels match the others'. The other bosses blink during the hit.
    3. **After the turn.** If the boss survives, Main calls `stage.on_player_turn_ended(health)` and then `stage.resume()`. At 50 health or less, both final stages get harder:
       - Mitch's stage 3 pauses Malocchio's laser during the turn and restarts it afterwards, switching to rapid fire.
       - Mike's stage 3 hides the 3D cursor during the turn. After it, cubes come more often and three tiles render at a time instead of two.
       - Gabe's stage 3 sends Gerald (his first car, an old Subaru Forester: `Gabe/Attacks/Gerald.gd`) away during the turn and has him drive back in after it. Gerald is his own thing, not a traffic car: drawn at twice the usual pixel size, with a side view (spinning wheels) and a head-on view that he switches to when he rises out of his summoning circle (headlights off, then blazing on), swings round, or revs before a charge (high beams flashing, shaking, steam). He hunts the player all over the screen, not just the arena, and hard: he chases with a car's momentum and every couple of seconds either revs and charges twice in a row to the edge of the screen, or (every other time) drives out away from the arena, does a burnout while a dashed tyre-track arc shows his path, and drifts along that arc through the middle of the arena, leaving skid marks. After either he cruises off briefly before hunting again. The round leaves stretches where it's just him, between the traffic and the apples. He drives off for the player's turn and is summoned again after it. When enraged he drives and charges harder, and the traffic and apples speed up.
       - Rafi's and Alex's stage 3 do the same with their tyres and records.
    4. **Power-up.** `Boss.on_stage_beaten()` calls `power_up()` once the second-to-last stage is beaten, so the boss shows its final look in that dialogue. Mitch switches to `stage3_idle`. Mike gets Blender's orange selection outline (`Assets/Shaders/SelectionOutline.gdshader`). Gabe turns menacing: JoJo's purple ã‚´ã‚´ã‚´ start popping up around him (`Gabe/Menacing.gd`). Rafi gets a red outline, from the same shader as Mike's. Alex's encore sets off confetti around him (`Alex/Confetti.gd`).
    5. **Stage beaten.** `_end_stage()` plays the boss's dialogue for the stage. Then `_next_stage()` runs the curtain transition and the next stage. After the last stage, `_boss_dies()` awaits `boss.die()` (the last hit and the pixel shatter) and changes to `next_scene`.
    
    **Node groups:**
    - `"defense"` (Player, BattleSquare): hidden and shown with the built-in `hide`/`show` around the player's turn.
    - `"environment"`: freed when the player dies.
    - `"player"`: lets Malocchio find the player without node paths.
    
    **Damage:** `Player.take_hit(damage)` is the only way to hurt the player. It respects the invincibility timer, and a hidden player (during their turn and the dialogue between stages) can't be hit.
    - Projectiles extend `Src/objects/Projectile.gd` (`class_name Projectile`, with a `damage` export) and sit on the "Projectiles" layer, which `ProjectileDetector` watches.
    - Malocchio's laser calls `take_hit` on whatever its RayCast2D touches.
    - The player emits `hit(health)`, which Main uses for camera shake and the HUD, and `died`.
    
    ## Dialogue and cutscenes
    
    - **Dialogue:** `Src/Interface/DialogueBox.tscn` (`class_name DialogueBox` on the root). Set `dialogue_path`, `add_child` it, and `await dialogue.finished`. It frees itself afterwards. The JSON is an array of `{"name", "image", "text", "time"}` entries:
      - `text` may contain BBCode, including the custom `[rage]` effect (`Src/Interface/RageEffect.gd`, installed on the box's text): letters slam in big and white-hot, then shake and flicker. Its parameters are documented at the top of the script;
      - `time` is the per-letter delay in seconds, stored as a string;
      - `image` is unused.
      - `event` is optional. The box emits `line_event(event)` as that line starts, so a scene can react to it (Gabe's intro starts its music on "VIDEO GAME DUNKEY!!"). In the dialogue between stages, a `music` event starts the next stage's music on that line instead of when the stage begins (Gabe's "I SUMMON" before Gerald).
    
      `ui_accept` finishes the current line, or advances to the next one.
    - Each boss's dialogue lives in `Src/CutScenes/dialogues/<Boss>/`.
    - **Mid-fight banter:** `boss.say(line)` shows a `Src/Interface/SpeechBubble.tscn` at the boss's `mouth`.
      - The bubble is top-level and follows the mouth in whole pixels. Its text is wrapped by hand, so the bubble's size is known before it is drawn.
      - While the boss is attacking, `start_talking()` picks a line from the exported `banter` array every `banter_interval` seconds. Main calls `stop_talking()` when the player's turn starts.
      - Mike's and Gabe's stages shout lines with `call_out(line)`, which uses `say(line, true)` to replace whatever bubble is already up.
    - **Intro crawl:** `Intro.gd` feeds its `PAGES` table to the bundled `addons/GodotTIE` text engine, and awaits `buff_end` after each page.
    - **Mitch's entrance:** `IntroMitch.tscn` is animation-driven. The `MitchEnter` animation calls `_start_dialogue()` at its end.
    - **Mike's entrance:** `IntroMike.gd` tweens Mike down from above the screen to where he is placed in `IntroMike.tscn`, then starts the dialogue. Accept skips the descent.
    - **Gabe's entrance:** `IntroGabe.gd` drifts Gabe in from the right to where he is placed in `IntroGabe.tscn`, then starts the dialogue. Accept skips the drift. After the dialogue, Dunkey blesses him (`Gabe/Blessing.tscn`): a pillar of golden light, his halo floating down (`Gabe/Halo.gd`), a flash and a "BLESSED BY DUNKEY" title. He wears the halo for the whole fight; `Gabe.start_stage(0)` puts it on. His music (General Snus Loop A) starts on the dialogue's `music` event, and `Main.carry_music()` hands it, and how far in it is, to the fight. His stage 1 music is `GabeTheme.tres`, whose first layer is that same loop, so it carries on and then evolves into Loop B, the fuller arrangement of the same piece.
    - **Alex's entrance:** `IntroAlex.gd` switches a spotlight on in the dark and fades Alex in under it, then starts the dialogue. Accept skips to the dialogue.
    - **Rafi's entrance:** `IntroRafi.gd` fades Rafi in out of the dark, then starts the dialogue. Accept skips the fade.
    - **Gabe's lines:** he quotes videogamedunkey a lot. The quotes in his dialogue and banter come from Dunkey's catchphrases as listed on All The Tropes, and are shown in orange.
    
    ## Misc
    
    - `export_presets.cfg` defines Windows Desktop and HTML5 exports. The HTML5 export goes into the author's GitHub Pages repo, using a relative path outside this repo.
    - `Assets/PracAnim/` and `scripts/ReflectCurve.py` are scratch or experimental files, not part of the game.
    - `Assets/Sprites/Mike/mike.png` is the Mike layer of `mike-boss.ase`, exported at full canvas size (96Ã—128). To re-export it, hide the Gabe layer and export the canvas. The Mike layer is set to 75 opacity in the `.ase`, so set it back to full first.
    - `Assets/Sprites/Alex/alex.png` is generated by `scripts/alex_sprite.py`: cap, round glasses, hoodie, shorts and a white electric guitar. It and `rafi_sprite.py` share their shape-and-outline code in `scripts/pixel_figure.py`.
    - `Assets/Sprites/Rafi/rafi.png` is generated by `scripts/rafi_sprite.py`, which draws him whole from shapes and detail pixels: arms crossed, quiff, round glasses, short beard. Rerun it after changing the drawing, and keep `Rafi.tscn`'s offsets in step if the figure moves.
    - `Assets/Sound/GabeFinalTheme.wav`, the music for Gabe's last stage, is generated by `scripts/gabe_final_theme.py`: an original chiptune boss theme in the style of a Eurobeat racing track, pushed hard: 168 BPM, harmonic minor, overdriven octave bass, syncopated power stabs, sixteenth hats with crashes and fills, and a gritty lead with sixteenth-note runs, doubled an octave up in the chorus. Only the standard library is used. It loops from the end of its intro: the script prints the sample to loop from, which is `edit/loop_begin` in the `.wav.import`, with `edit/loop_mode=2`. Rerun it after changing the song, and update the loop sample if the intro changes.
    - `Assets/Sprites/Gabe/gabe.png` is generated by `scripts/gabe_jojo_sprite.py`: Gabe's head (the Gabe layer of `gabe.ase`) on a muscly body in a JoJo pose, built from shapes in that script: weight on one leg with the other knee swung across, hips and shoulders tilted against each other, one hand clawed beside his face and the other arm pointing down at the player. Muscles and hands get black contour lines where they meet the rest of the arm (`CONTOURED`). It also writes `gabe_head.png`, the head alone (no raised hand), which the dialogue box uses as Gabe's portrait. Rerun it after changing the head or the pose, or repaint the PNG by hand (keep the 96Ã—128 canvas, and `Gabe.tscn`'s offsets assume the figure stays where it is).
    ; Engine configuration file.
    ; It's best edited using the editor UI and not directly,
    ; since the parameters that go here are not all obvious.
    ;
    ; Format:
    ;   [section] ; section goes between []
    ;   param=value ; assign values to parameters
    
    config_version=5
    
    [application]
    
    config/name="BasementDwellers"
    run/main_scene="res://Src/CutScenes/Intro.tscn"
    config/features=PackedStringArray("4.7")
    config/icon="res://icon.png"
    config/windows_native_icon="res://BDTempICCON-256.ico"
    
    [audio]
    
    buses/default_bus_layout="res://Assets/Sound/default_bus_layout.tres"
    
    [autoload]
    
    Settings="*res://Src/Settings.gd"
    Progress="*res://Src/Progress.gd"
    
    [display]
    
    window/size/viewport_width=1920
    window/size/viewport_height=1080
    window/size/mode=3
    window/size/window_width_override=960
    window/size/window_height_override=540
    window/stretch/mode="viewport"
    
    [editor_plugins]
    
    enabled=PackedStringArray("res://addons/GodotTIE/plugin.cfg")
    
    [input]
    
    left={
    "deadzone": 0.5,
    "events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":65,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    ]
    }
    right={
    "deadzone": 0.5,
    "events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":68,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    ]
    }
    up={
    "deadzone": 0.5,
    "events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":87,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    ]
    }
    down={
    "deadzone": 0.5,
    "events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":83,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    ]
    }
    dialogue_next={
    "deadzone": 0.5,
    "events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":4194309,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    , Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":32,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    ]
    }
    continue_dialogue={
    "deadzone": 0.5,
    "events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":32,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    ]
    }
    
    [layer_names]
    
    2d_physics/layer_1="Player"
    2d_physics/layer_2="Box"
    2d_physics/layer_3="Projectiles"
    
    [rendering]
    
    textures/canvas_textures/default_texture_filter=0
    environment/defaults/default_clear_color=Color(0, 0, 0, 1)
    2d/snap/snap_2d_transforms_to_pixel=true
    environment/defaults/default_environment="res://default_env.tres"
    logs/godot.log
    logs/godot_2021-01-09_13-40-02.log
    logs/godot_2021-01-11_15-22-51.log
    scripts/ReflectCurve.py
    scripts/alex_sprite.py
    scripts/gabe_final_theme.py
    scripts/gabe_jojo_sprite.py
    scripts/pixel_figure.py
    scripts/rafi_sprite.py
    adb1cc5 Merge pull request #5 from belousovd1/Mike
    f6ee444 Mike phase one complete
    5ca79cf Add KidneyStone attack and refactor Mitch's leg attacks
    311f240 progress load
    169f76e Merge pull request #4 from belousovd1/Mike
    
    Name            Length
    ----            ------
    Gerald.gd        20962
    MikeStage.gd      8152
    AttackBar.gd      6783
    Main.gd           6532
    Boss.gd           5890
    GabeStage.gd      5183
    KidneyStone.gd    4899
    AlexStage.gd      4897
    Slash.gd          4790
    Blessing.gd       4543
    HitSpark.gd       3683
    Intro.gd          3673
    BeachBall.gd      3603
    PixelArt.gd       3522
    Stage3.gd         3514
    IceCreamCake.gd   3487
    RoadRoller.gd     3331
    Equalizer.gd      3304
    DialogueBox.gd    3218
    Weapon.gd         2997
    RageEffect.gd     2967
    SpeechBubble.gd   2790
    BossSelect.gd     2770
    Car.gd            2683
    IntroGabe.gd      2518
    
    
    ✓ • 1.32s

## Activity

    $ rg --no-config -n --heading "^" --no-heading Src/Interface/Main.gd Src/Actors/Boss.gd Src/Actors/BossStage.gd Src/Actors/ArenaStage.gd Src/Actors/Player/Player.gd Src/Interface/AttackBar.gd Src/Interface/PlayerUI/Interface.gd
    Src/Interface/PlayerUI/Interface.gd:1:extends Control
    Src/Interface/PlayerUI/Interface.gd:2:## The player's health counter and bar. Both animate to each new value.
    Src/Interface/PlayerUI/Interface.gd:3:
    Src/Interface/PlayerUI/Interface.gd:4:const ANIMATION_TIME := 0.6
    Src/Interface/PlayerUI/Interface.gd:5:
    Src/Interface/PlayerUI/Interface.gd:6:var _tween: Tween
    Src/Interface/PlayerUI/Interface.gd:7:
    Src/Interface/PlayerUI/Interface.gd:8:@onready var _count: Label = $HealthBar/Counter/Count
    Src/Interface/PlayerUI/Interface.gd:9:@onready var _bar: TextureProgressBar = $HealthBar/TextureProgressBar
    Src/Interface/PlayerUI/Interface.gd:10:
    Src/Interface/PlayerUI/Interface.gd:11:
    Src/Interface/PlayerUI/Interface.gd:12:func set_max_health(value: int) -> void:
    Src/Interface/PlayerUI/Interface.gd:13:    _bar.max_value = value
    Src/Interface/PlayerUI/Interface.gd:14:    show_health(value)
    Src/Interface/PlayerUI/Interface.gd:15:
    Src/Interface/PlayerUI/Interface.gd:16:
    Src/Interface/PlayerUI/Interface.gd:17:func show_health(value: int) -> void:
    Src/Interface/PlayerUI/Interface.gd:18:    if _tween:
    Src/Interface/PlayerUI/Interface.gd:19:        _tween.kill()
    Src/Interface/PlayerUI/Interface.gd:20:    _tween = create_tween()
    Src/Interface/PlayerUI/Interface.gd:21:    _tween.tween_method(_display, _bar.value, float(value), ANIMATION_TIME)
    Src/Interface/PlayerUI/Interface.gd:22:
    Src/Interface/PlayerUI/Interface.gd:23:
    Src/Interface/PlayerUI/Interface.gd:24:func _display(value: float) -> void:
    Src/Interface/PlayerUI/Interface.gd:25:    _count.text = str(roundi(value))
    Src/Interface/PlayerUI/Interface.gd:26:    _bar.value = value
    Src/Actors/Player/Player.gd:1:extends CharacterBody2D
    Src/Actors/Player/Player.gd:2:## The heart the player steers around the arena.
    Src/Actors/Player/Player.gd:3:
    Src/Actors/Player/Player.gd:4:## Emitted after every hit that gets through, with the remaining health.
    Src/Actors/Player/Player.gd:5:signal hit(health: int)
    Src/Actors/Player/Player.gd:6:signal died
    Src/Actors/Player/Player.gd:7:## Emitted by the death animation when it ends.
    Src/Actors/Player/Player.gd:8:signal death_animation_finished
    Src/Actors/Player/Player.gd:9:
    Src/Actors/Player/Player.gd:10:@export var speed := 500.0
    Src/Actors/Player/Player.gd:11:@export var max_health := 140
    Src/Actors/Player/Player.gd:12:
    Src/Actors/Player/Player.gd:13:var health: int
    Src/Actors/Player/Player.gd:14:var alive := true
    Src/Actors/Player/Player.gd:15:var invincible := false
    Src/Actors/Player/Player.gd:16:
    Src/Actors/Player/Player.gd:17:@onready var _animation_player: AnimationPlayer = $AnimationPlayer
    Src/Actors/Player/Player.gd:18:@onready var _invincibility_timer: Timer = $InvTimer
    Src/Actors/Player/Player.gd:19:
    Src/Actors/Player/Player.gd:20:
    Src/Actors/Player/Player.gd:21:func _ready() -> void:
    Src/Actors/Player/Player.gd:22:    health = max_health
    Src/Actors/Player/Player.gd:23:
    Src/Actors/Player/Player.gd:24:
    Src/Actors/Player/Player.gd:25:func _physics_process(_delta: float) -> void:
    Src/Actors/Player/Player.gd:26:    if alive:
    Src/Actors/Player/Player.gd:27:        velocity = Input.get_vector("left", "right", "up", "down") * speed
    Src/Actors/Player/Player.gd:28:        move_and_slide()
    Src/Actors/Player/Player.gd:29:
    Src/Actors/Player/Player.gd:30:
    Src/Actors/Player/Player.gd:31:## Damages the player, unless they are still invincible from the last hit or
    Src/Actors/Player/Player.gd:32:## hidden (the arena is put away during the player's turn and dialogue).
    Src/Actors/Player/Player.gd:33:func take_hit(damage: int) -> void:
    Src/Actors/Player/Player.gd:34:    if invincible or not alive or not is_visible_in_tree():
    Src/Actors/Player/Player.gd:35:        return
    Src/Actors/Player/Player.gd:36:    health = maxi(health - damage, 0)
    Src/Actors/Player/Player.gd:37:    if health == 0:
    Src/Actors/Player/Player.gd:38:        _die()
    Src/Actors/Player/Player.gd:39:    else:
    Src/Actors/Player/Player.gd:40:        _animation_player.play("Hit")
    Src/Actors/Player/Player.gd:41:    invincible = true
    Src/Actors/Player/Player.gd:42:    _invincibility_timer.start()
    Src/Actors/Player/Player.gd:43:    hit.emit(health)
    Src/Actors/Player/Player.gd:44:
    Src/Actors/Player/Player.gd:45:
    Src/Actors/Player/Player.gd:46:func _die() -> void:
    Src/Actors/Player/Player.gd:47:    alive = false
    Src/Actors/Player/Player.gd:48:    died.emit()
    Src/Actors/Player/Player.gd:49:    _animation_player.play("death")
    Src/Actors/Player/Player.gd:50:
    Src/Actors/Player/Player.gd:51:
    Src/Actors/Player/Player.gd:52:func _on_ProjectileDetector_area_entered(area: Area2D) -> void:
    Src/Actors/Player/Player.gd:53:    take_hit(area.damage)
    Src/Actors/Player/Player.gd:54:
    Src/Actors/Player/Player.gd:55:
    Src/Actors/Player/Player.gd:56:func _on_InvTimer_timeout() -> void:
    Src/Actors/Player/Player.gd:57:    invincible = false
    Src/Actors/Player/Player.gd:58:
    Src/Actors/Player/Player.gd:59:
    Src/Actors/Player/Player.gd:60:# Called from the end of the "death" animation.
    Src/Actors/Player/Player.gd:61:func _on_death_animation_finished() -> void:
    Src/Actors/Player/Player.gd:62:    death_animation_finished.emit()
    Src/Actors/ArenaStage.gd:1:class_name ArenaStage
    Src/Actors/ArenaStage.gd:2:extends BossStage
    Src/Actors/ArenaStage.gd:3:## A stage whose attacks are placed in arena space rather than the boss's own:
    Src/Actors/ArenaStage.gd:4:## the origin is the middle of the arena, and its inner walls are
    Src/Actors/ArenaStage.gd:5:## [constant ARENA_HALF_SIZE] away. Attacks are children of [member arena],
    Src/Actors/ArenaStage.gd:6:## which stays put when the boss moves.
    Src/Actors/ArenaStage.gd:7:
    Src/Actors/ArenaStage.gd:8:## The middle of the arena on screen, and half its inner size. These match the
    Src/Actors/ArenaStage.gd:9:## BattleSquare in Main.tscn.
    Src/Actors/ArenaStage.gd:10:const ARENA_CENTER := Vector2(960, 800)
    Src/Actors/ArenaStage.gd:11:const ARENA_HALF_SIZE := Vector2(274, 230)
    Src/Actors/ArenaStage.gd:12:
    Src/Actors/ArenaStage.gd:13:var arena := Node2D.new()
    Src/Actors/ArenaStage.gd:14:
    Src/Actors/ArenaStage.gd:15:
    Src/Actors/ArenaStage.gd:16:func _ready() -> void:
    Src/Actors/ArenaStage.gd:17:    arena.top_level = true
    Src/Actors/ArenaStage.gd:18:    arena.position = ARENA_CENTER
    Src/Actors/ArenaStage.gd:19:    add_child(arena)
    Src/Actors/ArenaStage.gd:20:    super()
    Src/Actors/ArenaStage.gd:21:
    Src/Actors/ArenaStage.gd:22:
    Src/Actors/ArenaStage.gd:23:## Has the boss shout [param line], cutting off whatever it was saying.
    Src/Actors/ArenaStage.gd:24:func call_out(line: String) -> void:
    Src/Actors/ArenaStage.gd:25:    (get_parent() as Boss).say(line, true)
    Src/Actors/ArenaStage.gd:26:
    Src/Actors/ArenaStage.gd:27:
    Src/Actors/ArenaStage.gd:28:## Where the player is, in arena space.
    Src/Actors/ArenaStage.gd:29:func player_position() -> Vector2:
    Src/Actors/ArenaStage.gd:30:    var player := get_tree().get_first_node_in_group("player") as Node2D
    Src/Actors/ArenaStage.gd:31:    return arena.to_local(player.global_position)
    Src/Interface/AttackBar.gd:1:extends Node2D
    Src/Interface/AttackBar.gd:2:## The player's attack: an indicator sweeps back and forth across the bar and
    Src/Interface/AttackBar.gd:3:## the player presses accept to stop it. The closer to the centre, the more
    Src/Interface/AttackBar.gd:4:## damage the hit does. It starts at the right-hand end, so there is no free
    Src/Interface/AttackBar.gd:5:## hit in the middle.
    Src/Interface/AttackBar.gd:6:##
    Src/Interface/AttackBar.gd:7:## It is drawn in chunky pixels like the rest of the fight: bands that get
    Src/Interface/AttackBar.gd:8:## hotter towards the middle, a target marker over it, and an indicator that
    Src/Interface/AttackBar.gd:9:## moves a whole pixel at a time with a short trail. Where it stops, the
    Src/Interface/AttackBar.gd:10:## indicator and its band flash and the bar rates the hit.
    Src/Interface/AttackBar.gd:11:
    Src/Interface/AttackBar.gd:12:## Emitted once, when the player stops the indicator.
    Src/Interface/AttackBar.gd:13:signal struck(damage: int)
    Src/Interface/AttackBar.gd:14:
    Src/Interface/AttackBar.gd:15:const MAX_DAMAGE := 100
    Src/Interface/AttackBar.gd:16:## Half the width of the track, in art pixels; the damage falls to zero at its
    Src/Interface/AttackBar.gd:17:## ends. Its height, and the space round it inside the frame.
    Src/Interface/AttackBar.gd:18:const HALF_WIDTH := 206
    Src/Interface/AttackBar.gd:19:const TRACK_HEIGHT := 18
    Src/Interface/AttackBar.gd:20:const PADDING := 4
    Src/Interface/AttackBar.gd:21:const BORDER := 2
    Src/Interface/AttackBar.gd:22:## Seconds for the indicator to sweep from the right-hand end to the left and
    Src/Interface/AttackBar.gd:23:## back again: normally, and in a boss's final stage.
    Src/Interface/AttackBar.gd:24:const PERIOD := 4.0
    Src/Interface/AttackBar.gd:25:const FAST_PERIOD := 2.0
    Src/Interface/AttackBar.gd:26:const TRAIL := 3
    Src/Interface/AttackBar.gd:27:const OPEN_TIME := 0.12
    Src/Interface/AttackBar.gd:28:const FLASH := 0.08
    Src/Interface/AttackBar.gd:29:## The bands, from the middle out: the least damage a hit in each does, its
    Src/Interface/AttackBar.gd:30:## colour, and what a hit there is called.
    Src/Interface/AttackBar.gd:31:const BANDS: Array[Dictionary] = [
    Src/Interface/AttackBar.gd:32:    {"damage": 95, "color": Color("fff3b0"), "name": "CRITICAL!"},
    Src/Interface/AttackBar.gd:33:    {"damage": 80, "color": Color("ffe14d"), "name": "GREAT"},
    Src/Interface/AttackBar.gd:34:    {"damage": 55, "color": Color("ffa000"), "name": "GOOD"},
    Src/Interface/AttackBar.gd:35:    {"damage": 25, "color": Color("e8603c"), "name": "OK"},
    Src/Interface/AttackBar.gd:36:    {"damage": 0, "color": Color("7a2a3a"), "name": "WEAK"},
    Src/Interface/AttackBar.gd:37:]
    Src/Interface/AttackBar.gd:38:
    Src/Interface/AttackBar.gd:39:## Uses the faster sweep from the final stage.
    Src/Interface/AttackBar.gd:40:@export var fast := false
    Src/Interface/AttackBar.gd:41:
    Src/Interface/AttackBar.gd:42:var _time := 0.0
    Src/Interface/AttackBar.gd:43:var _struck := false
    Src/Interface/AttackBar.gd:44:var _strike_time := 0.0
    Src/Interface/AttackBar.gd:45:var _band := {}
    Src/Interface/AttackBar.gd:46:## The indicator's distance from the middle in pixels, a whole art pixel at a
    Src/Interface/AttackBar.gd:47:## time, and where it was over the last few frames.
    Src/Interface/AttackBar.gd:48:var _offset := 0.0
    Src/Interface/AttackBar.gd:49:var _trail: Array[float] = []
    Src/Interface/AttackBar.gd:50:
    Src/Interface/AttackBar.gd:51:@onready var _rating: Label = $Rating
    Src/Interface/AttackBar.gd:52:
    Src/Interface/AttackBar.gd:53:
    Src/Interface/AttackBar.gd:54:func _ready() -> void:
    Src/Interface/AttackBar.gd:55:    _rating.hide()
    Src/Interface/AttackBar.gd:56:    _offset = _sweep(0.0) * HALF_WIDTH * PixelArt.SIZE
    Src/Interface/AttackBar.gd:57:    # Open out from a line, like a window.
    Src/Interface/AttackBar.gd:58:    scale.y = 0.0
    Src/Interface/AttackBar.gd:59:    create_tween().tween_property(self, "scale:y", 1.0, OPEN_TIME)
    Src/Interface/AttackBar.gd:60:
    Src/Interface/AttackBar.gd:61:
    Src/Interface/AttackBar.gd:62:func _process(delta: float) -> void:
    Src/Interface/AttackBar.gd:63:    if _struck:
    Src/Interface/AttackBar.gd:64:        _strike_time += delta
    Src/Interface/AttackBar.gd:65:        queue_redraw()
    Src/Interface/AttackBar.gd:66:        return
    Src/Interface/AttackBar.gd:67:    if Input.is_action_pressed("ui_accept"):
    Src/Interface/AttackBar.gd:68:        _strike()
    Src/Interface/AttackBar.gd:69:        return
    Src/Interface/AttackBar.gd:70:    _time += delta
    Src/Interface/AttackBar.gd:71:    _trail.push_front(_offset)
    Src/Interface/AttackBar.gd:72:    _trail.resize(mini(_trail.size(), TRAIL))
    Src/Interface/AttackBar.gd:73:    var reach := HALF_WIDTH * PixelArt.SIZE
    Src/Interface/AttackBar.gd:74:    _offset = snappedf(_sweep(_time / (FAST_PERIOD if fast else PERIOD)) * reach, PixelArt.SIZE)
    Src/Interface/AttackBar.gd:75:    queue_redraw()
    Src/Interface/AttackBar.gd:76:
    Src/Interface/AttackBar.gd:77:
    Src/Interface/AttackBar.gd:78:func get_damage() -> int:
    Src/Interface/AttackBar.gd:79:    return roundi((1.0 - absf(_offset) / (HALF_WIDTH * PixelArt.SIZE)) * MAX_DAMAGE)
    Src/Interface/AttackBar.gd:80:
    Src/Interface/AttackBar.gd:81:
    Src/Interface/AttackBar.gd:82:func _strike() -> void:
    Src/Interface/AttackBar.gd:83:    _struck = true
    Src/Interface/AttackBar.gd:84:    _trail.clear()
    Src/Interface/AttackBar.gd:85:    var damage := get_damage()
    Src/Interface/AttackBar.gd:86:    _band = _band_for(damage)
    Src/Interface/AttackBar.gd:87:    _rating.text = "%s %d" % [_band.name, damage]
    Src/Interface/AttackBar.gd:88:    # A little lighter than the band, so even the darkest reads on black.
    Src/Interface/AttackBar.gd:89:    _rating.add_theme_color_override("font_color", _band.color.lightened(0.3))
    Src/Interface/AttackBar.gd:90:    _rating.reset_size()
    Src/Interface/AttackBar.gd:91:    var edge := (HALF_WIDTH + PADDING) * PixelArt.SIZE - _rating.size.x / 2
    Src/Interface/AttackBar.gd:92:    _rating.position.x = clampf(_offset, -edge, edge) - _rating.size.x / 2
    Src/Interface/AttackBar.gd:93:    _rating.show()
    Src/Interface/AttackBar.gd:94:    # Pop in, then settle.
    Src/Interface/AttackBar.gd:95:    _rating.pivot_offset = _rating.size / 2
    Src/Interface/AttackBar.gd:96:    _rating.scale = Vector2.ONE * 1.5
    Src/Interface/AttackBar.gd:97:    create_tween().tween_property(_rating, "scale", Vector2.ONE, 0.15)
    Src/Interface/AttackBar.gd:98:    queue_redraw()
    Src/Interface/AttackBar.gd:99:    struck.emit(damage)
    Src/Interface/AttackBar.gd:100:
    Src/Interface/AttackBar.gd:101:
    Src/Interface/AttackBar.gd:102:func _draw() -> void:
    Src/Interface/AttackBar.gd:103:    var pixel := PixelArt.SIZE
    Src/Interface/AttackBar.gd:104:    var track := Rect2(-HALF_WIDTH, -TRACK_HEIGHT / 2.0, HALF_WIDTH * 2, TRACK_HEIGHT)
    Src/Interface/AttackBar.gd:105:    var panel := track.grow(PADDING + BORDER)
    Src/Interface/AttackBar.gd:106:
    Src/Interface/AttackBar.gd:107:    # The frame: black, with a white border and its corners cut off.
    Src/Interface/AttackBar.gd:108:    _fill(panel, PixelArt.BLACK)
    Src/Interface/AttackBar.gd:109:    for ring in BORDER:
    Src/Interface/AttackBar.gd:110:        PixelArt.outline(self, _px(panel.grow(-ring)), PixelArt.WHITE)
    Src/Interface/AttackBar.gd:111:    for corner in [panel.position, Vector2(panel.end.x - 1, panel.position.y),
    Src/Interface/AttackBar.gd:112:            Vector2(panel.position.x, panel.end.y - 1), panel.end - Vector2.ONE]:
    Src/Interface/AttackBar.gd:113:        _clear(corner)
    Src/Interface/AttackBar.gd:114:
    Src/Interface/AttackBar.gd:115:    # The bands, outermost first, each lit on top and shaded underneath, with a
    Src/Interface/AttackBar.gd:116:    # notch between neighbours.
    Src/Interface/AttackBar.gd:117:    for i in range(BANDS.size() - 1, -1, -1):
    Src/Interface/AttackBar.gd:118:        var band: Dictionary = BANDS[i]
    Src/Interface/AttackBar.gd:119:        var half := roundi((1.0 - band.damage / float(MAX_DAMAGE)) * HALF_WIDTH) if i < BANDS.size() - 1 else HALF_WIDTH
    Src/Interface/AttackBar.gd:120:        var rect := Rect2(-half, track.position.y, half * 2, TRACK_HEIGHT)
    Src/Interface/AttackBar.gd:121:        var color: Color = band.color
    Src/Interface/AttackBar.gd:122:        if _struck and band == _band and fmod(_strike_time, FLASH * 2) < FLASH:
    Src/Interface/AttackBar.gd:123:            color = color.lightened(0.35)
    Src/Interface/AttackBar.gd:124:        _fill(rect, color)
    Src/Interface/AttackBar.gd:125:        _fill(Rect2(rect.position, Vector2(rect.size.x, 2)), color.lightened(0.3))
    Src/Interface/AttackBar.gd:126:        _fill(Rect2(rect.position + Vector2(0, TRACK_HEIGHT - 3), Vector2(rect.size.x, 3)), color.darkened(0.35))
    Src/Interface/AttackBar.gd:127:        if i < BANDS.size() - 1:
    Src/Interface/AttackBar.gd:128:            for side in [-1, 1]:
    Src/Interface/AttackBar.gd:129:                _fill(Rect2(side * half - (1 if side > 0 else 0), track.position.y, 1, TRACK_HEIGHT), PixelArt.BLACK)
    Src/Interface/AttackBar.gd:130:                # Ticks above and below the track.
    Src/Interface/AttackBar.gd:131:                _fill(Rect2(side * half - (1 if side > 0 else 0), track.position.y - 2, 1, 1), PixelArt.WHITE)
    Src/Interface/AttackBar.gd:132:                _fill(Rect2(side * half - (1 if side > 0 else 0), track.end.y + 1, 1, 1), PixelArt.WHITE)
    Src/Interface/AttackBar.gd:133:
    Src/Interface/AttackBar.gd:134:    # Target arrows pointing at the middle from above and below.
    Src/Interface/AttackBar.gd:135:    for row in 3:
    Src/Interface/AttackBar.gd:136:        _fill(Rect2(-(3 - row), track.position.y - 4 + row, (3 - row) * 2, 1), PixelArt.WHITE)
    Src/Interface/AttackBar.gd:137:        _fill(Rect2(-(3 - row), track.end.y + 3 - row, (3 - row) * 2, 1), PixelArt.WHITE)
    Src/Interface/AttackBar.gd:138:
    Src/Interface/AttackBar.gd:139:    # The indicator's trail, then the indicator: a white bar outlined in black,
    Src/Interface/AttackBar.gd:140:    # reaching past the track, flashing once it has stopped.
    Src/Interface/AttackBar.gd:141:    for i in _trail.size():
    Src/Interface/AttackBar.gd:142:        var shade := Color(PixelArt.WHITE, 0.45 - 0.13 * i)
    Src/Interface/AttackBar.gd:143:        _fill(Rect2(_trail[i] / pixel - 1, track.position.y, 2, TRACK_HEIGHT), shade)
    Src/Interface/AttackBar.gd:144:    var x := _offset / pixel
    Src/Interface/AttackBar.gd:145:    var bar := Rect2(x - 1, track.position.y - 3, 2, TRACK_HEIGHT + 6)
    Src/Interface/AttackBar.gd:146:    _fill(bar.grow(1), PixelArt.BLACK)
    Src/Interface/AttackBar.gd:147:    var bar_color := PixelArt.WHITE
    Src/Interface/AttackBar.gd:148:    if _struck and fmod(_strike_time, FLASH * 2) >= FLASH:
    Src/Interface/AttackBar.gd:149:        bar_color = _band.color
    Src/Interface/AttackBar.gd:150:    _fill(bar, bar_color)
    Src/Interface/AttackBar.gd:151:
    Src/Interface/AttackBar.gd:152:
    Src/Interface/AttackBar.gd:153:## Goes 1 → -1 → 1 as [param t] goes from 0 to 1, in straight lines: from the
    Src/Interface/AttackBar.gd:154:## right-hand end to the left and back.
    Src/Interface/AttackBar.gd:155:func _sweep(t: float) -> float:
    Src/Interface/AttackBar.gd:156:    var phase := fposmod(t, 1.0)
    Src/Interface/AttackBar.gd:157:    if phase < 0.5:
    Src/Interface/AttackBar.gd:158:        return 1 - phase * 4
    Src/Interface/AttackBar.gd:159:    return -1 + (phase - 0.5) * 4
    Src/Interface/AttackBar.gd:160:
    Src/Interface/AttackBar.gd:161:
    Src/Interface/AttackBar.gd:162:func _band_for(damage: int) -> Dictionary:
    Src/Interface/AttackBar.gd:163:    for band in BANDS:
    Src/Interface/AttackBar.gd:164:        if damage >= band.damage:
    Src/Interface/AttackBar.gd:165:            return band
    Src/Interface/AttackBar.gd:166:    return BANDS[-1]
    Src/Interface/AttackBar.gd:167:
    Src/Interface/AttackBar.gd:168:
    Src/Interface/AttackBar.gd:169:## Fills [param rect], given in art pixels.
    Src/Interface/AttackBar.gd:170:func _fill(rect: Rect2, color: Color) -> void:
    Src/Interface/AttackBar.gd:171:    draw_rect(_px(rect), color)
    Src/Interface/AttackBar.gd:172:
    Src/Interface/AttackBar.gd:173:
    Src/Interface/AttackBar.gd:174:## Cuts the art pixel at [param cell] out of the frame, back to the background.
    Src/Interface/AttackBar.gd:175:func _clear(cell: Vector2) -> void:
    Src/Interface/AttackBar.gd:176:    draw_rect(_px(Rect2(cell, Vector2.ONE)), PixelArt.BLACK)
    Src/Interface/AttackBar.gd:177:
    Src/Interface/AttackBar.gd:178:
    Src/Interface/AttackBar.gd:179:func _px(rect: Rect2) -> Rect2:
    Src/Interface/AttackBar.gd:180:    return Rect2(rect.position * PixelArt.SIZE, rect.size * PixelArt.SIZE)
    Src/Actors/BossStage.gd:1:class_name BossStage
    Src/Actors/BossStage.gd:2:extends Node2D
    Src/Actors/BossStage.gd:3:## One phase of a boss fight.
    Src/Actors/BossStage.gd:4:##
    Src/Actors/BossStage.gd:5:## A stage plays a scripted round of attacks and then emits
    Src/Actors/BossStage.gd:6:## [signal attacks_finished] so the player can take their turn. Main calls
    Src/Actors/BossStage.gd:7:## [method resume] afterwards to start the next round.
    Src/Actors/BossStage.gd:8:##
    Src/Actors/BossStage.gd:9:## Projectiles are spawned as children of the stage, which is a child of the
    Src/Actors/BossStage.gd:10:## boss, so their positions are in the boss's coordinate space.
    Src/Actors/BossStage.gd:11:
    Src/Actors/BossStage.gd:12:signal attacks_finished
    Src/Actors/BossStage.gd:13:
    Src/Actors/BossStage.gd:14:
    Src/Actors/BossStage.gd:15:func _ready() -> void:
    Src/Actors/BossStage.gd:16:    start()
    Src/Actors/BossStage.gd:17:
    Src/Actors/BossStage.gd:18:
    Src/Actors/BossStage.gd:19:## The stage's opening. By default it is just the first round of attacks.
    Src/Actors/BossStage.gd:20:func start() -> void:
    Src/Actors/BossStage.gd:21:    resume()
    Src/Actors/BossStage.gd:22:
    Src/Actors/BossStage.gd:23:
    Src/Actors/BossStage.gd:24:## Plays one round of attacks, ending with [signal attacks_finished].
    Src/Actors/BossStage.gd:25:func resume() -> void:
    Src/Actors/BossStage.gd:26:    pass
    Src/Actors/BossStage.gd:27:
    Src/Actors/BossStage.gd:28:
    Src/Actors/BossStage.gd:29:## Called when the player's attack bar appears.
    Src/Actors/BossStage.gd:30:func on_player_turn_started() -> void:
    Src/Actors/BossStage.gd:31:    pass
    Src/Actors/BossStage.gd:32:
    Src/Actors/BossStage.gd:33:
    Src/Actors/BossStage.gd:34:## Called after the player's attack, before [method resume], if the boss survived.
    Src/Actors/BossStage.gd:35:func on_player_turn_ended(_boss_health: int) -> void:
    Src/Actors/BossStage.gd:36:    pass
    Src/Actors/BossStage.gd:37:
    Src/Actors/BossStage.gd:38:
    Src/Actors/BossStage.gd:39:## Waits [param seconds]. The timer is a child of the stage, so if the stage is
    Src/Actors/BossStage.gd:40:## freed mid-round the waiting attack sequence is simply dropped.
    Src/Actors/BossStage.gd:41:##
    Src/Actors/BossStage.gd:42:## With [param before_update], the timer ticks in the physics step, so the wait
    Src/Actors/BossStage.gd:43:## ends before nodes update that frame and anything spawned next moves and spins
    Src/Actors/BossStage.gd:44:## in that same frame. The row volleys were tuned to that timing: without it
    Src/Actors/BossStage.gd:45:## their spinning paintbrushes cross the arena a frame behind, visibly tilted.
    Src/Actors/BossStage.gd:46:func wait(seconds: float, before_update := false) -> void:
    Src/Actors/BossStage.gd:47:    var timer := Timer.new()
    Src/Actors/BossStage.gd:48:    timer.one_shot = true
    Src/Actors/BossStage.gd:49:    timer.wait_time = seconds
    Src/Actors/BossStage.gd:50:    if before_update:
    Src/Actors/BossStage.gd:51:        timer.process_callback = Timer.TIMER_PROCESS_PHYSICS
    Src/Actors/BossStage.gd:52:    add_child(timer)
    Src/Actors/BossStage.gd:53:    timer.start()
    Src/Actors/BossStage.gd:54:    await timer.timeout
    Src/Actors/BossStage.gd:55:    timer.queue_free()
    Src/Actors/Boss.gd:1:class_name Boss
    Src/Actors/Boss.gd:2:extends Node2D
    Src/Actors/Boss.gd:3:## A boss for Main to fight. Owns its health, its animations, its banter and
    Src/Actors/Boss.gd:4:## the active [BossStage]; Main takes it through its stages one after another.
    Src/Actors/Boss.gd:5:##
    Src/Actors/Boss.gd:6:## A boss scene needs an AnimationPlayer with "idle" and "hit" animations, and
    Src/Actors/Boss.gd:7:## an AudioStreamPlayer named DeathSound.
    Src/Actors/Boss.gd:8:
    Src/Actors/Boss.gd:9:## Emitted whenever the current stage finishes a round of attacks.
    Src/Actors/Boss.gd:10:signal attacks_finished
    Src/Actors/Boss.gd:11:
    Src/Actors/Boss.gd:12:const MAX_HEALTH := 100
    Src/Actors/Boss.gd:13:const SpeechBubbleScene := preload("res://Src/Interface/SpeechBubble.tscn")
    Src/Actors/Boss.gd:14:const DeathEffectScene := preload("res://Assets/Shaders/BodySprites.tscn")
    Src/Actors/Boss.gd:15:const DEATH_SECONDS := 4.0
    Src/Actors/Boss.gd:16:
    Src/Actors/Boss.gd:17:## The stages, in the order they are fought.
    Src/Actors/Boss.gd:18:@export var stages: Array[PackedScene] = []
    Src/Actors/Boss.gd:19:## Dialogue played when each stage is beaten, one per stage.
    Src/Actors/Boss.gd:20:@export_file("*.json") var stage_end_dialogues: Array[String] = []
    Src/Actors/Boss.gd:21:## Music for each stage. A stage without any keeps the previous music playing.
    Src/Actors/Boss.gd:22:@export var stage_music: Array[AudioStream] = []
    Src/Actors/Boss.gd:23:## Scene shown once the boss is dead.
    Src/Actors/Boss.gd:24:@export_file("*.tscn") var next_scene := "res://Src/Interface/Menus/ToBeContinued.tscn"
    Src/Actors/Boss.gd:25:
    Src/Actors/Boss.gd:26:@export_group("Placement")
    Src/Actors/Boss.gd:27:## Where the boss is, and how big, while it attacks.
    Src/Actors/Boss.gd:28:@export var fight_position := Vector2(960, 336)
    Src/Actors/Boss.gd:29:@export var fight_scale := Vector2.ONE
    Src/Actors/Boss.gd:30:## Where the boss is, and how big, while it talks between stages.
    Src/Actors/Boss.gd:31:@export var dialogue_position := Vector2(960, 540)
    Src/Actors/Boss.gd:32:@export var dialogue_scale := Vector2.ONE
    Src/Actors/Boss.gd:33:
    Src/Actors/Boss.gd:34:@export_group("Banter")
    Src/Actors/Boss.gd:35:## Lines said mid-fight.
    Src/Actors/Boss.gd:36:@export var banter: Array[String] = []
    Src/Actors/Boss.gd:37:## Seconds between lines, picked at random in this range.
    Src/Actors/Boss.gd:38:@export var banter_interval := Vector2(5.0, 9.0)
    Src/Actors/Boss.gd:39:## Node the speech bubble's tail points at, and the offset from it in that
    Src/Actors/Boss.gd:40:## node's own space.
    Src/Actors/Boss.gd:41:@export var mouth: Node2D
    Src/Actors/Boss.gd:42:@export var mouth_offset := Vector2.ZERO
    Src/Actors/Boss.gd:43:
    Src/Actors/Boss.gd:44:@export_group("Death")
    Src/Actors/Boss.gd:45:## Image the boss shatters into. Leave empty to keep the effect's own image,
    Src/Actors/Boss.gd:46:## which is Mitch's sprite sheet.
    Src/Actors/Boss.gd:47:@export var death_texture: Texture2D
    Src/Actors/Boss.gd:48:## Centre and scale of the shattering image, in the boss's own space.
    Src/Actors/Boss.gd:49:@export var death_offset := Vector2.ZERO
    Src/Actors/Boss.gd:50:@export var death_scale := Vector2.ONE
    Src/Actors/Boss.gd:51:
    Src/Actors/Boss.gd:52:var health := MAX_HEALTH
    Src/Actors/Boss.gd:53:var stage_index := -1
    Src/Actors/Boss.gd:54:var stage: BossStage
    Src/Actors/Boss.gd:55:var idle_animation := "idle"
    Src/Actors/Boss.gd:56:var _bubble: SpeechBubble
    Src/Actors/Boss.gd:57:var _banter_timer := Timer.new()
    Src/Actors/Boss.gd:58:
    Src/Actors/Boss.gd:59:@onready var animation_player: AnimationPlayer = $AnimationPlayer
    Src/Actors/Boss.gd:60:@onready var _death_sound: AudioStreamPlayer = $DeathSound
    Src/Actors/Boss.gd:61:
    Src/Actors/Boss.gd:62:
    Src/Actors/Boss.gd:63:func _ready() -> void:
    Src/Actors/Boss.gd:64:    _banter_timer.one_shot = true
    Src/Actors/Boss.gd:65:    _banter_timer.timeout.connect(_on_banter_timer_timeout)
    Src/Actors/Boss.gd:66:    add_child(_banter_timer)
    Src/Actors/Boss.gd:67:    play_idle()
    Src/Actors/Boss.gd:68:
    Src/Actors/Boss.gd:69:
    Src/Actors/Boss.gd:70:## Replaces the current stage with stage [param index] (0-based) at full health.
    Src/Actors/Boss.gd:71:func start_stage(index: int) -> void:
    Src/Actors/Boss.gd:72:    if stage:
    Src/Actors/Boss.gd:73:        stage.queue_free()
    Src/Actors/Boss.gd:74:    stage_index = index
    Src/Actors/Boss.gd:75:    health = MAX_HEALTH
    Src/Actors/Boss.gd:76:    stage = stages[index].instantiate()
    Src/Actors/Boss.gd:77:    stage.attacks_finished.connect(attacks_finished.emit)
    Src/Actors/Boss.gd:78:    add_child(stage)
    Src/Actors/Boss.gd:79:    if is_final_stage():
    Src/Actors/Boss.gd:80:        power_up()
    Src/Actors/Boss.gd:81:
    Src/Actors/Boss.gd:82:
    Src/Actors/Boss.gd:83:## Removes the stage, along with everything it spawned.
    Src/Actors/Boss.gd:84:func end_stage() -> void:
    Src/Actors/Boss.gd:85:    stage.queue_free()
    Src/Actors/Boss.gd:86:    stage = null
    Src/Actors/Boss.gd:87:
    Src/Actors/Boss.gd:88:
    Src/Actors/Boss.gd:89:func is_final_stage() -> bool:
    Src/Actors/Boss.gd:90:    return stage_index == stages.size() - 1
    Src/Actors/Boss.gd:91:
    Src/Actors/Boss.gd:92:
    Src/Actors/Boss.gd:93:## The music stage [param index] starts, or null if it keeps the music playing.
    Src/Actors/Boss.gd:94:func music_for_stage(index: int) -> AudioStream:
    Src/Actors/Boss.gd:95:    return stage_music[index] if index < stage_music.size() else null
    Src/Actors/Boss.gd:96:
    Src/Actors/Boss.gd:97:
    Src/Actors/Boss.gd:98:func take_damage(amount: int) -> void:
    Src/Actors/Boss.gd:99:    health -= amount
    Src/Actors/Boss.gd:100:
    Src/Actors/Boss.gd:101:
    Src/Actors/Boss.gd:102:func is_defeated() -> bool:
    Src/Actors/Boss.gd:103:    return health <= 0
    Src/Actors/Boss.gd:104:
    Src/Actors/Boss.gd:105:
    Src/Actors/Boss.gd:106:## Called when the current stage is beaten, before its dialogue. Beating the
    Src/Actors/Boss.gd:107:## second-to-last stage powers the boss up, so it talks in its final look;
    Src/Actors/Boss.gd:108:## beating the last one removes it.
    Src/Actors/Boss.gd:109:func on_stage_beaten() -> void:
    Src/Actors/Boss.gd:110:    if stage_index == stages.size() - 2:
    Src/Actors/Boss.gd:111:        power_up()
    Src/Actors/Boss.gd:112:    elif is_final_stage():
    Src/Actors/Boss.gd:113:        end_stage()
    Src/Actors/Boss.gd:114:
    Src/Actors/Boss.gd:115:
    Src/Actors/Boss.gd:116:## Switches the boss to its final-stage look, which it keeps from then on.
    Src/Actors/Boss.gd:117:func power_up() -> void:
    Src/Actors/Boss.gd:118:    pass
    Src/Actors/Boss.gd:119:
    Src/Actors/Boss.gd:120:
    Src/Actors/Boss.gd:121:func play_idle() -> void:
    Src/Actors/Boss.gd:122:    animation_player.play(idle_animation)
    Src/Actors/Boss.gd:123:
    Src/Actors/Boss.gd:124:
    Src/Actors/Boss.gd:125:## Plays the hit animation and returns once it has finished.
    Src/Actors/Boss.gd:126:func play_hit() -> void:
    Src/Actors/Boss.gd:127:    animation_player.play("hit")
    Src/Actors/Boss.gd:128:    await animation_player.animation_finished
    Src/Actors/Boss.gd:129:
    Src/Actors/Boss.gd:130:
    Src/Actors/Boss.gd:131:## Plays the last hit, shatters the boss into pixels, and returns once the
    Src/Actors/Boss.gd:132:## pixels have fallen away.
    Src/Actors/Boss.gd:133:func die() -> void:
    Src/Actors/Boss.gd:134:    await play_hit()
    Src/Actors/Boss.gd:135:    var effect: GPUParticles2D = DeathEffectScene.instantiate()
    Src/Actors/Boss.gd:136:    if death_texture:
    Src/Actors/Boss.gd:137:        var pixels := effect.process_material.duplicate() as ShaderMaterial
    Src/Actors/Boss.gd:138:        var half_size := death_texture.get_size() / 2
    Src/Actors/Boss.gd:139:        pixels.set_shader_parameter("sprite", death_texture)
    Src/Actors/Boss.gd:140:        pixels.set_shader_parameter("emission_box_extents", Vector3(half_size.x, half_size.y, 1))
    Src/Actors/Boss.gd:141:        effect.process_material = pixels
    Src/Actors/Boss.gd:142:    effect.position = to_global(death_offset)
    Src/Actors/Boss.gd:143:    effect.scale = scale * death_scale
    Src/Actors/Boss.gd:144:    hide()
    Src/Actors/Boss.gd:145:    get_parent().add_child(effect)
    Src/Actors/Boss.gd:146:    effect.emitting = true
    Src/Actors/Boss.gd:147:    _death_sound.play()
    Src/Actors/Boss.gd:148:    await get_tree().create_timer(DEATH_SECONDS).timeout
    Src/Actors/Boss.gd:149:
    Src/Actors/Boss.gd:150:
    Src/Actors/Boss.gd:151:## Starts saying a line from [member banter] every so often.
    Src/Actors/Boss.gd:152:func start_talking() -> void:
    Src/Actors/Boss.gd:153:    _schedule_banter()
    Src/Actors/Boss.gd:154:
    Src/Actors/Boss.gd:155:
    Src/Actors/Boss.gd:156:## Stops the banter and closes any open speech bubble.
    Src/Actors/Boss.gd:157:func stop_talking() -> void:
    Src/Actors/Boss.gd:158:    _banter_timer.stop()
    Src/Actors/Boss.gd:159:    if is_instance_valid(_bubble):
    Src/Actors/Boss.gd:160:        _bubble.queue_free()
    Src/Actors/Boss.gd:161:
    Src/Actors/Boss.gd:162:
    Src/Actors/Boss.gd:163:## Shows [param line] in a speech bubble at the boss's mouth, unless one is up.
    Src/Actors/Boss.gd:164:## With [param interrupt], it replaces the line that is up instead.
    Src/Actors/Boss.gd:165:func say(line: String, interrupt := false) -> void:
    Src/Actors/Boss.gd:166:    if is_instance_valid(_bubble):
    Src/Actors/Boss.gd:167:        if not interrupt:
    Src/Actors/Boss.gd:168:            return
    Src/Actors/Boss.gd:169:        _bubble.queue_free()
    Src/Actors/Boss.gd:170:    _bubble = SpeechBubbleScene.instantiate()
    Src/Actors/Boss.gd:171:    _bubble.speaker = mouth
    Src/Actors/Boss.gd:172:    _bubble.speaker_offset = mouth_offset
    Src/Actors/Boss.gd:173:    _bubble.finished.connect(_schedule_banter)
    Src/Actors/Boss.gd:174:    add_child(_bubble)
    Src/Actors/Boss.gd:175:    _bubble.say(line)
    Src/Actors/Boss.gd:176:
    Src/Actors/Boss.gd:177:
    Src/Actors/Boss.gd:178:func _schedule_banter() -> void:
    Src/Actors/Boss.gd:179:    _banter_timer.start(randf_range(banter_interval.x, banter_interval.y))
    Src/Actors/Boss.gd:180:
    Src/Actors/Boss.gd:181:
    Src/Actors/Boss.gd:182:func _on_banter_timer_timeout() -> void:
    Src/Actors/Boss.gd:183:    if not banter.is_empty():
    Src/Actors/Boss.gd:184:        say(banter.pick_random())
    Src/Interface/Main.gd:1:class_name Main
    Src/Interface/Main.gd:2:extends Node
    Src/Interface/Main.gd:3:## A boss fight. Alternates the boss's attack rounds with the player's attack
    Src/Interface/Main.gd:4:## bar, plays the dialogue between stages, and handles winning and losing.
    Src/Interface/Main.gd:5:##
    Src/Interface/Main.gd:6:## Main.tscn fights Mitch; MikeFight.tscn inherits it and sets [member boss_scene]
    Src/Interface/Main.gd:7:## to Mike. The boss supplies its own stages, dialogue and music.
    Src/Interface/Main.gd:8:
    Src/Interface/Main.gd:9:const AttackBarScene := preload("res://Src/Interface/AttackBar.tscn")
    Src/Interface/Main.gd:10:const DialogueBoxScene := preload("res://Src/Interface/DialogueBox.tscn")
    Src/Interface/Main.gd:11:const ATTACK_BAR_POSITION := Vector2(960, 800)
    Src/Interface/Main.gd:12:## Fight music made of layers played in sync (an [AudioStreamSynchronized])
    Src/Interface/Main.gd:13:## starts on its first layer and evolves into its last as the fight starts:
    Src/Interface/Main.gd:14:## after EVOLVE_DELAY seconds it crossfades over EVOLVE_SECONDS.
    Src/Interface/Main.gd:15:const EVOLVE_DELAY := 1.0
    Src/Interface/Main.gd:16:const EVOLVE_SECONDS := 4.0
    Src/Interface/Main.gd:17:## Quieter than this counts as silent.
    Src/Interface/Main.gd:18:const SILENT_DB := -80.0
    Src/Interface/Main.gd:19:
    Src/Interface/Main.gd:20:## Music that was already playing when the fight scene was entered, and how far
    Src/Interface/Main.gd:21:## into it, so the fight can carry on with it. See [method carry_music].
    Src/Interface/Main.gd:22:static var _carried_music: AudioStream
    Src/Interface/Main.gd:23:static var _carried_position := 0.0
    Src/Interface/Main.gd:24:
    Src/Interface/Main.gd:25:## The [Boss] to fight. It is added behind the arena when the fight starts.
    Src/Interface/Main.gd:26:@export var boss_scene: PackedScene
    Src/Interface/Main.gd:27:
    Src/Interface/Main.gd:28:# The instantiated boss scene is a runtime object; its concrete type is provided by
    Src/Interface/Main.gd:29:# the scene that owns this script, so avoid a hard type reference here to prevent
    Src/Interface/Main.gd:30:# editor errors when the Boss class is not resolvable in this scope.
    Src/Interface/Main.gd:31:var boss
    Src/Interface/Main.gd:32:
    Src/Interface/Main.gd:33:## Whether the dialogue before this stage already started its music.
    Src/Interface/Main.gd:34:var _music_started_early := false
    Src/Interface/Main.gd:35:
    Src/Interface/Main.gd:36:@onready var background: ColorRect = $ColorRect
    Src/Interface/Main.gd:37:@onready var player: CharacterBody2D = $Player
    Src/Interface/Main.gd:38:@onready var hud: Control = $Interface
    Src/Interface/Main.gd:39:@onready var camera: Camera2D = $OnHitCamera
    Src/Interface/Main.gd:40:@onready var music: AudioStreamPlayer = $Music
    Src/Interface/Main.gd:41:@onready var curtain: AnimationPlayer = $CurtainColorRect/AnimationPlayer
    Src/Interface/Main.gd:42:
    Src/Interface/Main.gd:43:
    Src/Interface/Main.gd:44:func _ready() -> void:
    Src/Interface/Main.gd:45:    DeathMenu.fight_scene = scene_file_path
    Src/Interface/Main.gd:46:    boss = boss_scene.instantiate()
    Src/Interface/Main.gd:47:    boss.position = boss.fight_position
    Src/Interface/Main.gd:48:    boss.scale = boss.fight_scale
    Src/Interface/Main.gd:49:    boss.add_to_group("environment")
    Src/Interface/Main.gd:50:    background.add_sibling(boss)
    Src/Interface/Main.gd:51:
    Src/Interface/Main.gd:52:    hud.set_max_health(player.max_health)
    Src/Interface/Main.gd:53:    curtain.play("fade_in")
    Src/Interface/Main.gd:54:    boss.attacks_finished.connect(_player_turn)
    Src/Interface/Main.gd:55:    _play_music(boss.music_for_stage(0))
    Src/Interface/Main.gd:56:    boss.start_stage(0)
    Src/Interface/Main.gd:57:    boss.start_talking()
    Src/Interface/Main.gd:58:
    Src/Interface/Main.gd:59:
    Src/Interface/Main.gd:60:func _player_turn() -> void:
    Src/Interface/Main.gd:61:    boss.stop_talking()
    Src/Interface/Main.gd:62:    get_tree().call_group("defense", "hide")
    Src/Interface/Main.gd:63:    boss.stage.on_player_turn_started()
    Src/Interface/Main.gd:64:
    Src/Interface/Main.gd:65:    var attack_bar := AttackBarScene.instantiate()
    Src/Interface/Main.gd:66:    attack_bar.position = ATTACK_BAR_POSITION
    Src/Interface/Main.gd:67:    attack_bar.fast = boss.is_final_stage()
    Src/Interface/Main.gd:68:    add_child(attack_bar)
    Src/Interface/Main.gd:69:    var damage: int = await attack_bar.struck
    Src/Interface/Main.gd:70:    await boss.play_hit()
    Src/Interface/Main.gd:71:    attack_bar.queue_free()
    Src/Interface/Main.gd:72:
    Src/Interface/Main.gd:73:    boss.take_damage(damage)
    Src/Interface/Main.gd:74:    if boss.is_defeated():
    Src/Interface/Main.gd:75:        _end_stage()
    Src/Interface/Main.gd:76:        return
    Src/Interface/Main.gd:77:    boss.stage.on_player_turn_ended(boss.health)
    Src/Interface/Main.gd:78:    get_tree().call_group("defense", "show")
    Src/Interface/Main.gd:79:    boss.stage.resume()
    Src/Interface/Main.gd:80:    boss.play_idle()
    Src/Interface/Main.gd:81:    boss.start_talking()
    Src/Interface/Main.gd:82:
    Src/Interface/Main.gd:83:
    Src/Interface/Main.gd:84:## The boss has been beaten for this stage: it talks, then the next stage
    Src/Interface/Main.gd:85:## starts or it dies.
    Src/Interface/Main.gd:86:func _end_stage() -> void:
    Src/Interface/Main.gd:87:    get_tree().call_group("defense", "hide")
    Src/Interface/Main.gd:88:    boss.play_idle()
    Src/Interface/Main.gd:89:    boss.scale = boss.dialogue_scale
    Src/Interface/Main.gd:90:    boss.position = boss.dialogue_position
    Src/Interface/Main.gd:91:    boss.on_stage_beaten()
    Src/Interface/Main.gd:92:    if boss.is_final_stage() or boss.music_for_stage(boss.stage_index + 1):
    Src/Interface/Main.gd:93:        music.stop()
    Src/Interface/Main.gd:94:
    Src/Interface/Main.gd:95:    var dialogue: DialogueBox = DialogueBoxScene.instantiate()
    Src/Interface/Main.gd:96:    dialogue.dialogue_path = boss.stage_end_dialogues[boss.stage_index]
    Src/Interface/Main.gd:97:    dialogue.line_event.connect(_on_dialogue_event)
    Src/Interface/Main.gd:98:    add_child(dialogue)
    Src/Interface/Main.gd:99:    await dialogue.finished
    Src/Interface/Main.gd:100:
    Src/Interface/Main.gd:101:    if boss.is_final_stage():
    Src/Interface/Main.gd:102:        _boss_dies()
    Src/Interface/Main.gd:103:    else:
    Src/Interface/Main.gd:104:        _next_stage()
    Src/Interface/Main.gd:105:
    Src/Interface/Main.gd:106:
    Src/Interface/Main.gd:107:func _next_stage() -> void:
    Src/Interface/Main.gd:108:    curtain.play("fade_out")
    Src/Interface/Main.gd:109:    await curtain.animation_finished
    Src/Interface/Main.gd:110:    curtain.play("fade_in")
    Src/Interface/Main.gd:111:    boss.scale = boss.fight_scale
    Src/Interface/Main.gd:112:    boss.position = boss.fight_position
    Src/Interface/Main.gd:113:    get_tree().call_group("defense", "show")
    Src/Interface/Main.gd:114:    await get_tree().create_timer(2).timeout
    Src/Interface/Main.gd:115:    boss.start_stage(boss.stage_index + 1)
    Src/Interface/Main.gd:116:    boss.start_talking()
    Src/Interface/Main.gd:117:    var stage_music: AudioStream = boss.music_for_stage(boss.stage_index)
    Src/Interface/Main.gd:118:    if stage_music and not _music_started_early:
    Src/Interface/Main.gd:119:        _play_music(stage_music)
    Src/Interface/Main.gd:120:    _music_started_early = false
    Src/Interface/Main.gd:121:
    Src/Interface/Main.gd:122:
    Src/Interface/Main.gd:123:## A line of the dialogue between stages with a "music" event starts the next
    Src/Interface/Main.gd:124:## stage's music there and then, rather than when the stage begins.
    Src/Interface/Main.gd:125:func _on_dialogue_event(event: String) -> void:
    Src/Interface/Main.gd:126:    if event != "music":
    Src/Interface/Main.gd:127:        return
    Src/Interface/Main.gd:128:    var next_music: AudioStream = boss.music_for_stage(boss.stage_index + 1)
    Src/Interface/Main.gd:129:    if next_music:
    Src/Interface/Main.gd:130:        _play_music(next_music)
    Src/Interface/Main.gd:131:        _music_started_early = true
    Src/Interface/Main.gd:132:
    Src/Interface/Main.gd:133:
    Src/Interface/Main.gd:134:func _boss_dies() -> void:
    Src/Interface/Main.gd:135:    await boss.die()
    Src/Interface/Main.gd:136:    # Beating a boss unlocks the next one on the Load screen.
    Src/Interface/Main.gd:137:    Progress.unlock(boss.next_scene)
    Src/Interface/Main.gd:138:    get_tree().change_scene_to_file(boss.next_scene)
    Src/Interface/Main.gd:139:
    Src/Interface/Main.gd:140:
    Src/Interface/Main.gd:141:## Has the next fight's first music carry on from [param position] in
    Src/Interface/Main.gd:142:## [param stream], if that is the music it starts with.
    Src/Interface/Main.gd:143:static func carry_music(stream: AudioStream, position: float) -> void:
    Src/Interface/Main.gd:144:    _carried_music = stream
    Src/Interface/Main.gd:145:    _carried_position = position
    Src/Interface/Main.gd:146:
    Src/Interface/Main.gd:147:
    Src/Interface/Main.gd:148:func _play_music(stream: AudioStream) -> void:
    Src/Interface/Main.gd:149:    var carried := stream == _carried_music
    Src/Interface/Main.gd:150:    var layered := stream as AudioStreamSynchronized
    Src/Interface/Main.gd:151:    if layered:
    Src/Interface/Main.gd:152:        # Music that was carried in may be this one's first layer. Work on a
    Src/Interface/Main.gd:153:        # copy, so evolving it doesn't change the shared resource.
    Src/Interface/Main.gd:154:        carried = carried or layered.get_sync_stream(0) == _carried_music
    Src/Interface/Main.gd:155:        layered = layered.duplicate()
    Src/Interface/Main.gd:156:        stream = layered
    Src/Interface/Main.gd:157:    music.stop()
    Src/Interface/Main.gd:158:    music.stream = stream
    Src/Interface/Main.gd:159:    music.play(_carried_position if carried else 0.0)
    Src/Interface/Main.gd:160:    _carried_music = null
    Src/Interface/Main.gd:161:    if layered:
    Src/Interface/Main.gd:162:        _evolve_music(layered)
    Src/Interface/Main.gd:163:
    Src/Interface/Main.gd:164:
    Src/Interface/Main.gd:165:## Crossfades [param layered] from its first layer into its last.
    Src/Interface/Main.gd:166:func _evolve_music(layered: AudioStreamSynchronized) -> void:
    Src/Interface/Main.gd:167:    var last := layered.stream_count - 1
    Src/Interface/Main.gd:168:    for i in layered.stream_count:
    Src/Interface/Main.gd:169:        layered.set_sync_stream_volume(i, 0.0 if i == 0 else SILENT_DB)
    Src/Interface/Main.gd:170:    var fade := func(t: float) -> void:
    Src/Interface/Main.gd:171:        # Equal power, so the music doesn't dip in the middle.
    Src/Interface/Main.gd:172:        layered.set_sync_stream_volume(0, maxf(linear_to_db(cos(t * PI / 2)), SILENT_DB))
    Src/Interface/Main.gd:173:        layered.set_sync_stream_volume(last, maxf(linear_to_db(sin(t * PI / 2)), SILENT_DB))
    Src/Interface/Main.gd:174:    create_tween().tween_method(fade, 0.0, 1.0, EVOLVE_SECONDS).set_delay(EVOLVE_DELAY)
    Src/Interface/Main.gd:175:
    Src/Interface/Main.gd:176:
    Src/Interface/Main.gd:177:func _on_player_hit(health: int) -> void:
    Src/Interface/Main.gd:178:    camera.shake()
    Src/Interface/Main.gd:179:    hud.show_health(health)
    Src/Interface/Main.gd:180:
    Src/Interface/Main.gd:181:
    Src/Interface/Main.gd:182:func _on_player_died() -> void:
    Src/Interface/Main.gd:183:    music.stop()
    Src/Interface/Main.gd:184:    get_tree().call_group("environment", "queue_free")
    Src/Interface/Main.gd:185:
    Src/Interface/Main.gd:186:
    Src/Interface/Main.gd:187:func _on_player_death_animation_finished() -> void:
    Src/Interface/Main.gd:188:    get_tree().change_scene_to_file("res://Src/Interface/Menus/DeathMenu.tscn")
    ✓ • 400ms

## Activity

    $ rg --no-config -n --heading "^" --no-heading Src/Progress.gd Src/Settings.gd Src/Interface/Menus Src/Interface/DialogueBox.gd Src/CutScenes -g "*.gd" export_presets.cfg .vscode/settings.json .gitignore
    .gitignore:1:.import/
    .gitignore:2:.godot/
    .gitignore:3:__pycache__/
    .vscode/settings.json:1:{
    .vscode/settings.json:2:    "godotTools.editorPath.godot4": "c:\\Dev\\GameDev\\Engines\\Godot\\Godot_v4.7.2-stable_win64.exe\\Godot_v4.7.2-stable_win64.exe"
    .vscode/settings.json:3:}
    Src/Settings.gd:1:extends Node
    Src/Settings.gd:2:## Player settings that persist between sessions (autoload "Settings").
    Src/Settings.gd:3:## Currently the Music and SFX bus volumes, applied at startup.
    Src/Settings.gd:4:
    Src/Settings.gd:5:const PATH := "user://settings.cfg"
    Src/Settings.gd:6:const VOLUME_BUSES: Array[StringName] = [&"Music", &"SFX"]
    Src/Settings.gd:7:
    Src/Settings.gd:8:var _config := ConfigFile.new()
    Src/Settings.gd:9:
    Src/Settings.gd:10:
    Src/Settings.gd:11:func _ready() -> void:
    Src/Settings.gd:12:    _config.load(PATH)  # On the first run there is no file yet; defaults apply.
    Src/Settings.gd:13:    for bus in VOLUME_BUSES:
    Src/Settings.gd:14:        _apply_volume(bus, get_volume(bus))
    Src/Settings.gd:15:
    Src/Settings.gd:16:
    Src/Settings.gd:17:## Volume of [param bus] from 0 (silent) to 1 (full).
    Src/Settings.gd:18:func get_volume(bus: StringName) -> float:
    Src/Settings.gd:19:    return _config.get_value("audio", bus, 1.0)
    Src/Settings.gd:20:
    Src/Settings.gd:21:
    Src/Settings.gd:22:## Sets and applies a bus volume from 0 to 1. Call [method save] to keep it.
    Src/Settings.gd:23:func set_volume(bus: StringName, volume: float) -> void:
    Src/Settings.gd:24:    _config.set_value("audio", bus, volume)
    Src/Settings.gd:25:    _apply_volume(bus, volume)
    Src/Settings.gd:26:
    Src/Settings.gd:27:
    Src/Settings.gd:28:func save() -> void:
    Src/Settings.gd:29:    _config.save(PATH)
    Src/Settings.gd:30:
    Src/Settings.gd:31:
    Src/Settings.gd:32:func _apply_volume(bus: StringName, volume: float) -> void:
    Src/Settings.gd:33:    var index := AudioServer.get_bus_index(bus)
    Src/Settings.gd:34:    AudioServer.set_bus_volume_db(index, linear_to_db(volume))
    Src/Settings.gd:35:    AudioServer.set_bus_mute(index, volume <= 0.0)
    Src/Interface/Menus\OptionMenu.gd:1:extends Control
    Src/Interface/Menus\OptionMenu.gd:2:## Music and sound-effect volume. Changes are heard immediately (the menu music
    Src/Interface/Menus\OptionMenu.gd:3:## and the fire's crackle) and saved when leaving the menu.
    Src/Interface/Menus\OptionMenu.gd:4:
    Src/Interface/Menus\OptionMenu.gd:5:const MAIN_MENU := "res://Src/Interface/Menus/MainMenu.tscn"
    Src/Interface/Menus\OptionMenu.gd:6:
    Src/Interface/Menus\OptionMenu.gd:7:@onready var _music_slider: HSlider = %MusicVolume
    Src/Interface/Menus\OptionMenu.gd:8:@onready var _sfx_slider: HSlider = %SfxVolume
    Src/Interface/Menus\OptionMenu.gd:9:
    Src/Interface/Menus\OptionMenu.gd:10:
    Src/Interface/Menus\OptionMenu.gd:11:func _ready() -> void:
    Src/Interface/Menus\OptionMenu.gd:12:    _music_slider.set_value_no_signal(Settings.get_volume(&"Music"))
    Src/Interface/Menus\OptionMenu.gd:13:    _sfx_slider.set_value_no_signal(Settings.get_volume(&"SFX"))
    Src/Interface/Menus\OptionMenu.gd:14:
    Src/Interface/Menus\OptionMenu.gd:15:
    Src/Interface/Menus\OptionMenu.gd:16:func _exit_tree() -> void:
    Src/Interface/Menus\OptionMenu.gd:17:    Settings.save()
    Src/Interface/Menus\OptionMenu.gd:18:
    Src/Interface/Menus\OptionMenu.gd:19:
    Src/Interface/Menus\OptionMenu.gd:20:func _on_music_volume_changed(volume: float) -> void:
    Src/Interface/Menus\OptionMenu.gd:21:    Settings.set_volume(&"Music", volume)
    Src/Interface/Menus\OptionMenu.gd:22:
    Src/Interface/Menus\OptionMenu.gd:23:
    Src/Interface/Menus\OptionMenu.gd:24:func _on_sfx_volume_changed(volume: float) -> void:
    Src/Interface/Menus\OptionMenu.gd:25:    Settings.set_volume(&"SFX", volume)
    Src/Interface/Menus\OptionMenu.gd:26:
    Src/Interface/Menus\OptionMenu.gd:27:
    Src/Interface/Menus\OptionMenu.gd:28:func _on_Back_pressed() -> void:
    Src/Interface/Menus\OptionMenu.gd:29:    get_tree().change_scene_to_file(MAIN_MENU)
    Src/Interface/Menus\MenuButton.gd:1:@tool
    Src/Interface/Menus\MenuButton.gd:2:extends Button
    Src/Interface/Menus\MenuButton.gd:3:## A flat menu button drawn by its Label child, which carries the green drop
    Src/Interface/Menus\MenuButton.gd:4:## shadow. The label turns yellow while the mouse is over the button.
    Src/Interface/Menus\MenuButton.gd:5:
    Src/Interface/Menus\MenuButton.gd:6:const HOVER_COLOR := Color(0.92, 0.94, 0.27)
    Src/Interface/Menus\MenuButton.gd:7:
    Src/Interface/Menus\MenuButton.gd:8:@export var label := "Button":
    Src/Interface/Menus\MenuButton.gd:9:    set(value):
    Src/Interface/Menus\MenuButton.gd:10:        label = value
    Src/Interface/Menus\MenuButton.gd:11:        if is_node_ready():
    Src/Interface/Menus\MenuButton.gd:12:            _label.text = value
    Src/Interface/Menus\MenuButton.gd:13:
    Src/Interface/Menus\MenuButton.gd:14:@onready var _label: Label = $Label
    Src/Interface/Menus\MenuButton.gd:15:
    Src/Interface/Menus\MenuButton.gd:16:
    Src/Interface/Menus\MenuButton.gd:17:func _ready() -> void:
    Src/Interface/Menus\MenuButton.gd:18:    _label.text = label
    Src/Interface/Menus\MenuButton.gd:19:    if Engine.is_editor_hint():
    Src/Interface/Menus\MenuButton.gd:20:        return
    Src/Interface/Menus\MenuButton.gd:21:    mouse_entered.connect(_set_highlighted.bind(true))
    Src/Interface/Menus\MenuButton.gd:22:    mouse_exited.connect(_set_highlighted.bind(false))
    Src/Interface/Menus\MenuButton.gd:23:
    Src/Interface/Menus\MenuButton.gd:24:
    Src/Interface/Menus\MenuButton.gd:25:func _set_highlighted(highlighted: bool) -> void:
    Src/Interface/Menus\MenuButton.gd:26:    _label.self_modulate = HOVER_COLOR if highlighted else Color.WHITE
    Src/CutScenes\IntroMitch.gd:1:extends Control
    Src/CutScenes\IntroMitch.gd:2:## Mitch's entrance before the fight: he rolls in along a path, introduces
    Src/CutScenes\IntroMitch.gd:3:## himself, then the curtain drops and the fight starts. Each press of accept
    Src/CutScenes\IntroMitch.gd:4:## jumps the entrance forward.
    Src/CutScenes\IntroMitch.gd:5:
    Src/CutScenes\IntroMitch.gd:6:const DialogueBoxScene := preload("res://Src/Interface/DialogueBox.tscn")
    Src/CutScenes\IntroMitch.gd:7:const DIALOGUE := "res://Src/CutScenes/dialogues/Mitch/IntroMitch.json"
    Src/CutScenes\IntroMitch.gd:8:const SKIP_SECONDS := 8.0
    Src/CutScenes\IntroMitch.gd:9:
    Src/CutScenes\IntroMitch.gd:10:@onready var _animation_player: AnimationPlayer = $AnimationPlayer
    Src/CutScenes\IntroMitch.gd:11:@onready var _mitch: Node2D = $EnterPath/PathFollow2D/Mitch
    Src/CutScenes\IntroMitch.gd:12:@onready var _dialogue_music: AudioStreamPlayer = $DialogueST
    Src/CutScenes\IntroMitch.gd:13:@onready var _curtain: AnimationPlayer = $CurtainColorRect/CurtainAnimationPlayer
    Src/CutScenes\IntroMitch.gd:14:
    Src/CutScenes\IntroMitch.gd:15:
    Src/CutScenes\IntroMitch.gd:16:func _ready() -> void:
    Src/CutScenes\IntroMitch.gd:17:    _animation_player.play("Start")
    Src/CutScenes\IntroMitch.gd:18:
    Src/CutScenes\IntroMitch.gd:19:
    Src/CutScenes\IntroMitch.gd:20:func _unhandled_input(event: InputEvent) -> void:
    Src/CutScenes\IntroMitch.gd:21:    if event.is_action_pressed("ui_accept"):
    Src/CutScenes\IntroMitch.gd:22:        _animation_player.advance(SKIP_SECONDS)
    Src/CutScenes\IntroMitch.gd:23:
    Src/CutScenes\IntroMitch.gd:24:
    Src/CutScenes\IntroMitch.gd:25:# Called from the end of the "MitchEnter" animation.
    Src/CutScenes\IntroMitch.gd:26:func _start_dialogue() -> void:
    Src/CutScenes\IntroMitch.gd:27:    _mitch.scale = Vector2(3, 3)
    Src/CutScenes\IntroMitch.gd:28:    _dialogue_music.play()
    Src/CutScenes\IntroMitch.gd:29:    var dialogue: DialogueBox = DialogueBoxScene.instantiate()
    Src/CutScenes\IntroMitch.gd:30:    dialogue.dialogue_path = DIALOGUE
    Src/CutScenes\IntroMitch.gd:31:    add_child(dialogue)
    Src/CutScenes\IntroMitch.gd:32:    await dialogue.finished
    Src/CutScenes\IntroMitch.gd:33:
    Src/CutScenes\IntroMitch.gd:34:    _dialogue_music.stop()
    Src/CutScenes\IntroMitch.gd:35:    _curtain.play("fade_out")
    Src/CutScenes\IntroMitch.gd:36:    await get_tree().create_timer(1).timeout
    Src/CutScenes\IntroMitch.gd:37:    get_tree().change_scene_to_file("res://Src/Interface/Main.tscn")
    Src/Interface/Menus\FireSprite.gd:1:extends Sprite2D
    Src/Interface/Menus\FireSprite.gd:2:## The trash-can fire. Its light flickers using the same noise that drives the
    Src/Interface/Menus\FireSprite.gd:3:## flame shader.
    Src/Interface/Menus\FireSprite.gd:4:
    Src/Interface/Menus\FireSprite.gd:5:const FLICKER_SPEED := 75.0
    Src/Interface/Menus\FireSprite.gd:6:
    Src/Interface/Menus\FireSprite.gd:7:var _time := 0.0
    Src/Interface/Menus\FireSprite.gd:8:
    Src/Interface/Menus\FireSprite.gd:9:@onready var _noise: Noise = (material.get_shader_parameter("noise") as NoiseTexture2D).noise
    Src/Interface/Menus\FireSprite.gd:10:@onready var _light: PointLight2D = $PointLight2D
    Src/Interface/Menus\FireSprite.gd:11:
    Src/Interface/Menus\FireSprite.gd:12:
    Src/Interface/Menus\FireSprite.gd:13:func _process(delta: float) -> void:
    Src/Interface/Menus\FireSprite.gd:14:    _time += delta * FLICKER_SPEED
    Src/Interface/Menus\FireSprite.gd:15:    var flicker := _noise.get_noise_1d(_time)
    Src/Interface/Menus\FireSprite.gd:16:    _light.scale = Vector2.ONE * (2.0 + flicker / 2.0)
    Src/Interface/Menus\BossSelect.gd:1:extends Control
    Src/Interface/Menus\BossSelect.gd:2:## The Load screen: pick which boss to fight instead of starting from the first
    Src/Interface/Menus\BossSelect.gd:3:## one. Only the first boss and the ones the player has reached, by beating the
    Src/Interface/Menus\BossSelect.gd:4:## boss before them, are offered (see Progress.gd). Each boss starts with its
    Src/Interface/Menus\BossSelect.gd:5:## entrance, and once it is beaten the story carries on to the next boss as
    Src/Interface/Menus\BossSelect.gd:6:## usual. Hovering a boss shows its picture.
    Src/Interface/Menus\BossSelect.gd:7:
    Src/Interface/Menus\BossSelect.gd:8:const MAIN_MENU := "res://Src/Interface/Menus/MainMenu.tscn"
    Src/Interface/Menus\BossSelect.gd:9:const MenuButtonScene := preload("res://Src/Interface/Menus/MenuButton.tscn")
    Src/Interface/Menus\BossSelect.gd:10:
    Src/Interface/Menus\BossSelect.gd:11:## The bosses in story order: the name on the button, the scene the fight
    Src/Interface/Menus\BossSelect.gd:12:## starts from, the picture and the part of it to show, and a line about them.
    Src/Interface/Menus\BossSelect.gd:13:const BOSSES: Array[Dictionary] = [
    Src/Interface/Menus\BossSelect.gd:14:    {
    Src/Interface/Menus\BossSelect.gd:15:        "name": "Mitch",
    Src/Interface/Menus\BossSelect.gd:16:        "scene": "res://Src/CutScenes/IntroMitch.tscn",
    Src/Interface/Menus\BossSelect.gd:17:        "picture": preload("res://Assets/Sprites/Mitch/mitch-sprite.png"),
    Src/Interface/Menus\BossSelect.gd:18:        "region": Rect2(14, 6, 94, 166),
    Src/Interface/Menus\BossSelect.gd:19:        "blurb": "Sauce master of the basement.",
    Src/Interface/Menus\BossSelect.gd:20:    },
    Src/Interface/Menus\BossSelect.gd:21:    {
    Src/Interface/Menus\BossSelect.gd:22:        "name": "Gabe",
    Src/Interface/Menus\BossSelect.gd:23:        "scene": "res://Src/CutScenes/IntroGabe.tscn",
    Src/Interface/Menus\BossSelect.gd:24:        "picture": preload("res://Assets/Sprites/Gabe/gabe.png"),
    Src/Interface/Menus\BossSelect.gd:25:        "region": Rect2(15, 2, 81, 120),
    Src/Interface/Menus\BossSelect.gd:26:        "blurb": "Apple Genius, car guy, Dunkey fan.",
    Src/Interface/Menus\BossSelect.gd:27:    },
    Src/Interface/Menus\BossSelect.gd:28:    {
    Src/Interface/Menus\BossSelect.gd:29:        "name": "Mike",
    Src/Interface/Menus\BossSelect.gd:30:        "scene": "res://Src/CutScenes/IntroMike.tscn",
    Src/Interface/Menus\BossSelect.gd:31:        "picture": preload("res://Assets/Sprites/Mike/mike.png"),
    Src/Interface/Menus\BossSelect.gd:32:        "region": Rect2(18, 9, 56, 103),
    Src/Interface/Menus\BossSelect.gd:33:        "blurb": "Blender guru. Meditates. Extrudes.",
    Src/Interface/Menus\BossSelect.gd:34:    },
    Src/Interface/Menus\BossSelect.gd:35:    {
    Src/Interface/Menus\BossSelect.gd:36:        "name": "Rafi",
    Src/Interface/Menus\BossSelect.gd:37:        "scene": "res://Src/CutScenes/IntroRafi.tscn",
    Src/Interface/Menus\BossSelect.gd:38:        "picture": preload("res://Assets/Sprites/Rafi/rafi.png"),
    Src/Interface/Menus\BossSelect.gd:39:        "region": Rect2(26, 0, 47, 122),
    Src/Interface/Menus\BossSelect.gd:40:        "blurb": "Arms crossed. Seen it all.",
    Src/Interface/Menus\BossSelect.gd:41:    },
    Src/Interface/Menus\BossSelect.gd:42:    {
    Src/Interface/Menus\BossSelect.gd:43:        "name": "Alex",
    Src/Interface/Menus\BossSelect.gd:44:        "scene": "res://Src/CutScenes/IntroAlex.tscn",
    Src/Interface/Menus\BossSelect.gd:45:        "picture": preload("res://Assets/Sprites/Alex/alex.png"),
    Src/Interface/Menus\BossSelect.gd:46:        "region": Rect2(26, 0, 59, 121),
    Src/Interface/Menus\BossSelect.gd:47:        "blurb": "The headliner. Keeps the beat.",
    Src/Interface/Menus\BossSelect.gd:48:    },
    Src/Interface/Menus\BossSelect.gd:49:]
    Src/Interface/Menus\BossSelect.gd:50:
    Src/Interface/Menus\BossSelect.gd:51:@onready var _buttons: VBoxContainer = %Bosses
    Src/Interface/Menus\BossSelect.gd:52:@onready var _picture: TextureRect = %Picture
    Src/Interface/Menus\BossSelect.gd:53:@onready var _blurb: Label = %Blurb
    Src/Interface/Menus\BossSelect.gd:54:
    Src/Interface/Menus\BossSelect.gd:55:
    Src/Interface/Menus\BossSelect.gd:56:func _ready() -> void:
    Src/Interface/Menus\BossSelect.gd:57:    for i in BOSSES.size():
    Src/Interface/Menus\BossSelect.gd:58:        var boss := BOSSES[i]
    Src/Interface/Menus\BossSelect.gd:59:        if i > 0 and not Progress.is_unlocked(boss.scene):
    Src/Interface/Menus\BossSelect.gd:60:            continue
    Src/Interface/Menus\BossSelect.gd:61:        var button := MenuButtonScene.instantiate()
    Src/Interface/Menus\BossSelect.gd:62:        button.label = boss.name
    Src/Interface/Menus\BossSelect.gd:63:        button.pressed.connect(_on_boss_pressed.bind(boss.scene))
    Src/Interface/Menus\BossSelect.gd:64:        button.mouse_entered.connect(_show.bind(boss))
    Src/Interface/Menus\BossSelect.gd:65:        _buttons.add_child(button)
    Src/Interface/Menus\BossSelect.gd:66:    _show(BOSSES[0])
    Src/Interface/Menus\BossSelect.gd:67:
    Src/Interface/Menus\BossSelect.gd:68:
    Src/Interface/Menus\BossSelect.gd:69:## Shows [param boss]'s picture and line.
    Src/Interface/Menus\BossSelect.gd:70:func _show(boss: Dictionary) -> void:
    Src/Interface/Menus\BossSelect.gd:71:    var picture := AtlasTexture.new()
    Src/Interface/Menus\BossSelect.gd:72:    picture.atlas = boss.picture
    Src/Interface/Menus\BossSelect.gd:73:    picture.region = boss.region
    Src/Interface/Menus\BossSelect.gd:74:    _picture.texture = picture
    Src/Interface/Menus\BossSelect.gd:75:    _blurb.text = boss.blurb
    Src/Interface/Menus\BossSelect.gd:76:
    Src/Interface/Menus\BossSelect.gd:77:
    Src/Interface/Menus\BossSelect.gd:78:func _on_boss_pressed(scene: String) -> void:
    Src/Interface/Menus\BossSelect.gd:79:    get_tree().change_scene_to_file(scene)
    Src/Interface/Menus\BossSelect.gd:80:
    Src/Interface/Menus\BossSelect.gd:81:
    Src/Interface/Menus\BossSelect.gd:82:func _on_Back_pressed() -> void:
    Src/Interface/Menus\BossSelect.gd:83:    get_tree().change_scene_to_file(MAIN_MENU)
    Src/Interface/Menus\DeathMenu.gd:1:class_name DeathMenu
    Src/Interface/Menus\DeathMenu.gd:2:extends Control
    Src/Interface/Menus\DeathMenu.gd:3:## Shown when the player dies; ToBeContinued.tscn reuses it after a win.
    Src/Interface/Menus\DeathMenu.gd:4:## Restart goes straight back into the last fight.
    Src/Interface/Menus\DeathMenu.gd:5:
    Src/Interface/Menus\DeathMenu.gd:6:## The fight Restart goes back to. Each fight sets it when it starts.
    Src/Interface/Menus\DeathMenu.gd:7:static var fight_scene := "res://Src/Interface/Main.tscn"
    Src/Interface/Menus\DeathMenu.gd:8:
    Src/Interface/Menus\DeathMenu.gd:9:
    Src/Interface/Menus\DeathMenu.gd:10:func _on_Restart_pressed() -> void:
    Src/Interface/Menus\DeathMenu.gd:11:    get_tree().change_scene_to_file(fight_scene)
    Src/Interface/Menus\DeathMenu.gd:12:
    Src/Interface/Menus\DeathMenu.gd:13:
    Src/Interface/Menus\DeathMenu.gd:14:func _on_Quit_pressed() -> void:
    Src/Interface/Menus\DeathMenu.gd:15:    get_tree().quit()
    Src/Interface/Menus\MainMenu.gd:1:extends Control
    Src/Interface/Menus\MainMenu.gd:2:## The title screen. Start begins the story from the first boss; Load picks
    Src/Interface/Menus\MainMenu.gd:3:## which boss to fight.
    Src/Interface/Menus\MainMenu.gd:4:
    Src/Interface/Menus\MainMenu.gd:5:const INTRO_SCENE := "res://Src/CutScenes/IntroMitch.tscn"
    Src/Interface/Menus\MainMenu.gd:6:const LOAD_SCENE := "res://Src/Interface/Menus/BossSelect.tscn"
    Src/Interface/Menus\MainMenu.gd:7:const OPTIONS_SCENE := "res://Src/Interface/Menus/OptionMenu.tscn"
    Src/Interface/Menus\MainMenu.gd:8:
    Src/Interface/Menus\MainMenu.gd:9:
    Src/Interface/Menus\MainMenu.gd:10:func _on_Start_pressed() -> void:
    Src/Interface/Menus\MainMenu.gd:11:    get_tree().change_scene_to_file(INTRO_SCENE)
    Src/Interface/Menus\MainMenu.gd:12:
    Src/Interface/Menus\MainMenu.gd:13:
    Src/Interface/Menus\MainMenu.gd:14:func _on_Load_pressed() -> void:
    Src/Interface/Menus\MainMenu.gd:15:    get_tree().change_scene_to_file(LOAD_SCENE)
    Src/Interface/Menus\MainMenu.gd:16:
    Src/Interface/Menus\MainMenu.gd:17:
    Src/Interface/Menus\MainMenu.gd:18:func _on_Options_pressed() -> void:
    Src/Interface/Menus\MainMenu.gd:19:    get_tree().change_scene_to_file(OPTIONS_SCENE)
    Src/Interface/Menus\MainMenu.gd:20:
    Src/Interface/Menus\MainMenu.gd:21:
    Src/Interface/Menus\MainMenu.gd:22:func _on_Quit_pressed() -> void:
    Src/Interface/Menus\MainMenu.gd:23:    get_tree().quit()
    Src/Interface/DialogueBox.gd:1:class_name DialogueBox
    Src/Interface/DialogueBox.gd:2:extends Control
    Src/Interface/DialogueBox.gd:3:## A conversation shown one line at a time, typed out letter by letter with a
    Src/Interface/DialogueBox.gd:4:## bleep per letter. Accept finishes the current line at once, or moves on to
    Src/Interface/DialogueBox.gd:5:## the next one. Emits [signal finished] and frees itself after the last line.
    Src/Interface/DialogueBox.gd:6:##
    Src/Interface/DialogueBox.gd:7:## [member dialogue_path] points to a JSON array of lines such as
    Src/Interface/DialogueBox.gd:8:## [code]{"name": "Mitch", "text": "Hi [color=red]kid[/color].", "time": ".05"}[/code],
    Src/Interface/DialogueBox.gd:9:## where "text" may use BBCode and "time" is the delay per letter in seconds.
    Src/Interface/DialogueBox.gd:10:## A line may also have an "event" string, which is sent with [signal line_event]
    Src/Interface/DialogueBox.gd:11:## as the line starts, for the scene to react to.
    Src/Interface/DialogueBox.gd:12:
    Src/Interface/DialogueBox.gd:13:signal finished
    Src/Interface/DialogueBox.gd:14:signal line_event(event: String)
    Src/Interface/DialogueBox.gd:15:
    Src/Interface/DialogueBox.gd:16:## Each speaker's head: the sheet it is cut from and the region of it to show.
    Src/Interface/DialogueBox.gd:17:const PORTRAITS := {
    Src/Interface/DialogueBox.gd:18:    "Mitch": [preload("res://Assets/Sprites/Mitch/Mitch_head.png"), Rect2(0, 0, 52, 51)],
    Src/Interface/DialogueBox.gd:19:    "Mike": [preload("res://Assets/Sprites/Mike/mike.png"), Rect2(29, 5, 36, 36)],
    Src/Interface/DialogueBox.gd:20:    "Gabe": [preload("res://Assets/Sprites/Gabe/gabe_head.png"), Rect2(0, 0, 30, 32)],
    Src/Interface/DialogueBox.gd:21:    "Rafi": [preload("res://Assets/Sprites/Rafi/rafi.png"), Rect2(27, 0, 40, 40)],
    Src/Interface/DialogueBox.gd:22:    "Alex": [preload("res://Assets/Sprites/Alex/alex.png"), Rect2(30, 0, 40, 40)],
    Src/Interface/DialogueBox.gd:23:}
    Src/Interface/DialogueBox.gd:24:
    Src/Interface/DialogueBox.gd:25:@export_file("*.json") var dialogue_path := ""
    Src/Interface/DialogueBox.gd:26:
    Src/Interface/DialogueBox.gd:27:var _lines: Array = []
    Src/Interface/DialogueBox.gd:28:var _line_index := -1
    Src/Interface/DialogueBox.gd:29:var _typing := false
    Src/Interface/DialogueBox.gd:30:var _skip_requested := false
    Src/Interface/DialogueBox.gd:31:
    Src/Interface/DialogueBox.gd:32:@onready var _speaker: RichTextLabel = $Panel/Name
    Src/Interface/DialogueBox.gd:33:@onready var _portrait: TextureRect = $Panel/Portait
    Src/Interface/DialogueBox.gd:34:@onready var _text: RichTextLabel = $Panel/DialogueText
    Src/Interface/DialogueBox.gd:35:@onready var _next_indicator: CanvasItem = $Panel/NextIndicator
    Src/Interface/DialogueBox.gd:36:@onready var _bleep: AudioStreamPlayer = $Panel/Bleep
    Src/Interface/DialogueBox.gd:37:@onready var _letter_timer: Timer = $LetterTimer
    Src/Interface/DialogueBox.gd:38:
    Src/Interface/DialogueBox.gd:39:
    Src/Interface/DialogueBox.gd:40:func _ready() -> void:
    Src/Interface/DialogueBox.gd:41:    _text.install_effect(RageEffect.new())
    Src/Interface/DialogueBox.gd:42:    _lines = JSON.parse_string(FileAccess.get_file_as_string(dialogue_path))
    Src/Interface/DialogueBox.gd:43:    _show_next_line()
    Src/Interface/DialogueBox.gd:44:
    Src/Interface/DialogueBox.gd:45:
    Src/Interface/DialogueBox.gd:46:func _unhandled_input(event: InputEvent) -> void:
    Src/Interface/DialogueBox.gd:47:    if not event.is_action_pressed("ui_accept"):
    Src/Interface/DialogueBox.gd:48:        return
    Src/Interface/DialogueBox.gd:49:    if _typing:
    Src/Interface/DialogueBox.gd:50:        _skip_requested = true
    Src/Interface/DialogueBox.gd:51:    else:
    Src/Interface/DialogueBox.gd:52:        _show_next_line()
    Src/Interface/DialogueBox.gd:53:
    Src/Interface/DialogueBox.gd:54:
    Src/Interface/DialogueBox.gd:55:func _show_next_line() -> void:
    Src/Interface/DialogueBox.gd:56:    _line_index += 1
    Src/Interface/DialogueBox.gd:57:    if _line_index >= _lines.size():
    Src/Interface/DialogueBox.gd:58:        finished.emit()
    Src/Interface/DialogueBox.gd:59:        queue_free()
    Src/Interface/DialogueBox.gd:60:        return
    Src/Interface/DialogueBox.gd:61:
    Src/Interface/DialogueBox.gd:62:    var line: Dictionary = _lines[_line_index]
    Src/Interface/DialogueBox.gd:63:    _speaker.text = line["name"]
    Src/Interface/DialogueBox.gd:64:    _show_portrait(line["name"])
    Src/Interface/DialogueBox.gd:65:    if line.has("event"):
    Src/Interface/DialogueBox.gd:66:        line_event.emit(line["event"])
    Src/Interface/DialogueBox.gd:67:    _text.text = line["text"]
    Src/Interface/DialogueBox.gd:68:    _text.visible_characters = 0
    Src/Interface/DialogueBox.gd:69:    _letter_timer.wait_time = float(line["time"])
    Src/Interface/DialogueBox.gd:70:    _typing = true
    Src/Interface/DialogueBox.gd:71:    # A press that landed during the previous line's last letter shouldn't
    Src/Interface/DialogueBox.gd:72:    # skip this one.
    Src/Interface/DialogueBox.gd:73:    _skip_requested = false
    Src/Interface/DialogueBox.gd:74:    _next_indicator.visible = false
    Src/Interface/DialogueBox.gd:75:
    Src/Interface/DialogueBox.gd:76:    for letter in _text.get_parsed_text():
    Src/Interface/DialogueBox.gd:77:        if _skip_requested:
    Src/Interface/DialogueBox.gd:78:            _skip_requested = false
    Src/Interface/DialogueBox.gd:79:            _text.visible_characters = -1
    Src/Interface/DialogueBox.gd:80:            break
    Src/Interface/DialogueBox.gd:81:        _text.visible_characters += 1
    Src/Interface/DialogueBox.gd:82:        if letter != " ":
    Src/Interface/DialogueBox.gd:83:            _bleep.play()
    Src/Interface/DialogueBox.gd:84:        _letter_timer.start()
    Src/Interface/DialogueBox.gd:85:        await _letter_timer.timeout
    Src/Interface/DialogueBox.gd:86:
    Src/Interface/DialogueBox.gd:87:    _typing = false
    Src/Interface/DialogueBox.gd:88:    _next_indicator.visible = true
    Src/Interface/DialogueBox.gd:89:
    Src/Interface/DialogueBox.gd:90:
    Src/Interface/DialogueBox.gd:91:func _show_portrait(speaker: String) -> void:
    Src/Interface/DialogueBox.gd:92:    if not PORTRAITS.has(speaker):
    Src/Interface/DialogueBox.gd:93:        _portrait.texture = null
    Src/Interface/DialogueBox.gd:94:        return
    Src/Interface/DialogueBox.gd:95:    var atlas := AtlasTexture.new()
    Src/Interface/DialogueBox.gd:96:    atlas.atlas = PORTRAITS[speaker][0]
    Src/Interface/DialogueBox.gd:97:    atlas.region = PORTRAITS[speaker][1]
    Src/Interface/DialogueBox.gd:98:    _portrait.texture = atlas
    Src/CutScenes\IntroMike.gd:1:extends Control
    Src/CutScenes\IntroMike.gd:2:## Mike's entrance before his fight: he floats down from above the screen to
    Src/CutScenes\IntroMike.gd:3:## where he is placed in the scene, introduces himself, then the curtain drops
    Src/CutScenes\IntroMike.gd:4:## and the fight starts. Accept skips the descent.
    Src/CutScenes\IntroMike.gd:5:
    Src/CutScenes\IntroMike.gd:6:const DialogueBoxScene := preload("res://Src/Interface/DialogueBox.tscn")
    Src/CutScenes\IntroMike.gd:7:const DIALOGUE := "res://Src/CutScenes/dialogues/Mike/IntroMike.json"
    Src/CutScenes\IntroMike.gd:8:const FIGHT_SCENE := "res://Src/Interface/MikeFight.tscn"
    Src/CutScenes\IntroMike.gd:9:const DESCENT_SECONDS := 6.0
    Src/CutScenes\IntroMike.gd:10:## How far above the screen's top edge he starts.
    Src/CutScenes\IntroMike.gd:11:const START_HEIGHT := -300.0
    Src/CutScenes\IntroMike.gd:12:
    Src/CutScenes\IntroMike.gd:13:var _descent: Tween
    Src/CutScenes\IntroMike.gd:14:
    Src/CutScenes\IntroMike.gd:15:@onready var _mike: Node2D = $Mike
    Src/CutScenes\IntroMike.gd:16:@onready var _music: AudioStreamPlayer = $Music
    Src/CutScenes\IntroMike.gd:17:@onready var _curtain: AnimationPlayer = $CurtainColorRect/AnimationPlayer
    Src/CutScenes\IntroMike.gd:18:
    Src/CutScenes\IntroMike.gd:19:
    Src/CutScenes\IntroMike.gd:20:func _ready() -> void:
    Src/CutScenes\IntroMike.gd:21:    _curtain.play("fade_in")
    Src/CutScenes\IntroMike.gd:22:    var landing := _mike.position
    Src/CutScenes\IntroMike.gd:23:    _mike.position.y = START_HEIGHT
    Src/CutScenes\IntroMike.gd:24:    _descent = create_tween()
    Src/CutScenes\IntroMike.gd:25:    _descent.tween_property(_mike, "position", landing, DESCENT_SECONDS) \
    Src/CutScenes\IntroMike.gd:26:            .set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
    Src/CutScenes\IntroMike.gd:27:    await _descent.finished
    Src/CutScenes\IntroMike.gd:28:    _start_dialogue()
    Src/CutScenes\IntroMike.gd:29:
    Src/CutScenes\IntroMike.gd:30:
    Src/CutScenes\IntroMike.gd:31:func _unhandled_input(event: InputEvent) -> void:
    Src/CutScenes\IntroMike.gd:32:    if event.is_action_pressed("ui_accept") and _descent.is_running():
    Src/CutScenes\IntroMike.gd:33:        # Handled first, so the dialogue that starts now doesn't see the press.
    Src/CutScenes\IntroMike.gd:34:        get_viewport().set_input_as_handled()
    Src/CutScenes\IntroMike.gd:35:        _descent.custom_step(DESCENT_SECONDS)
    Src/CutScenes\IntroMike.gd:36:
    Src/CutScenes\IntroMike.gd:37:
    Src/CutScenes\IntroMike.gd:38:func _start_dialogue() -> void:
    Src/CutScenes\IntroMike.gd:39:    var dialogue: DialogueBox = DialogueBoxScene.instantiate()
    Src/CutScenes\IntroMike.gd:40:    dialogue.dialogue_path = DIALOGUE
    Src/CutScenes\IntroMike.gd:41:    add_child(dialogue)
    Src/CutScenes\IntroMike.gd:42:    await dialogue.finished
    Src/CutScenes\IntroMike.gd:43:
    Src/CutScenes\IntroMike.gd:44:    _music.stop()
    Src/CutScenes\IntroMike.gd:45:    _curtain.play("fade_out")
    Src/CutScenes\IntroMike.gd:46:    await get_tree().create_timer(1).timeout
    Src/CutScenes\IntroMike.gd:47:    get_tree().change_scene_to_file(FIGHT_SCENE)
    Src/Progress.gd:1:extends Node
    Src/Progress.gd:2:## How far the player has got, saved between sessions (autoload "Progress").
    Src/Progress.gd:3:## Beating a boss unlocks the entrance of the boss after it, and the Load
    Src/Progress.gd:4:## screen only offers entrances that are unlocked.
    Src/Progress.gd:5:
    Src/Progress.gd:6:const PATH := "user://progress.cfg"
    Src/Progress.gd:7:const SECTION := "unlocked"
    Src/Progress.gd:8:
    Src/Progress.gd:9:var _config := ConfigFile.new()
    Src/Progress.gd:10:
    Src/Progress.gd:11:
    Src/Progress.gd:12:func _ready() -> void:
    Src/Progress.gd:13:    _config.load(PATH)  # On the first run there is no file yet; nothing is unlocked.
    Src/Progress.gd:14:
    Src/Progress.gd:15:
    Src/Progress.gd:16:## Unlocks [param scene] (a scene path such as a boss's entrance) and saves.
    Src/Progress.gd:17:func unlock(scene: String) -> void:
    Src/Progress.gd:18:    if is_unlocked(scene):
    Src/Progress.gd:19:        return
    Src/Progress.gd:20:    _config.set_value(SECTION, _key(scene), true)
    Src/Progress.gd:21:    _config.save(PATH)
    Src/Progress.gd:22:
    Src/Progress.gd:23:
    Src/Progress.gd:24:func is_unlocked(scene: String) -> bool:
    Src/Progress.gd:25:    return _config.get_value(SECTION, _key(scene), false)
    Src/Progress.gd:26:
    Src/Progress.gd:27:
    Src/Progress.gd:28:## Saved by the scene's file name, which keeps the file readable.
    Src/Progress.gd:29:func _key(scene: String) -> String:
    Src/Progress.gd:30:    return scene.get_file().get_basename()
    Src/CutScenes\Intro.gd:1:extends Control
    Src/CutScenes\Intro.gd:2:## The opening crawl, typed out page by page with the GodotTIE text engine.
    Src/CutScenes\Intro.gd:3:## Accept skips straight to the main menu.
    Src/CutScenes\Intro.gd:4:
    Src/CutScenes\Intro.gd:5:const MAIN_MENU := "res://Src/Interface/Menus/MainMenu.tscn"
    Src/CutScenes\Intro.gd:6:## Seconds the last page stays up before the menu.
    Src/CutScenes\Intro.gd:7:const END_PAUSE := 5.0
    Src/CutScenes\Intro.gd:8:
    Src/CutScenes\Intro.gd:9:## Each page is typed out in order. An item is either [text, seconds per letter]
    Src/CutScenes\Intro.gd:10:## or a pause in seconds.
    Src/CutScenes\Intro.gd:11:const PAGES := [
    Src/CutScenes\Intro.gd:12:    [
    Src/CutScenes\Intro.gd:13:        ["Far away,", 0.1],
    Src/CutScenes\Intro.gd:14:        1.0,
    Src/CutScenes\Intro.gd:15:        [" in the middle of bufu Egypt.\n", 0.1],
    Src/CutScenes\Intro.gd:16:        1.0,
    Src/CutScenes\Intro.gd:17:        ["Deep within a suburban basement,", 0.05],
    Src/CutScenes\Intro.gd:18:        1.0,
    Src/CutScenes\Intro.gd:19:        [" dwelled a special set of hooligans.\n", 0.05],
    Src/CutScenes\Intro.gd:20:        1.0,
    Src/CutScenes\Intro.gd:21:        ["A gaggle of bozos,", 0.05],
    Src/CutScenes\Intro.gd:22:        1.0,
    Src/CutScenes\Intro.gd:23:        [" the kind that would clean up a little BBQ sauce on their homies' lips\n", 0.05],
    Src/CutScenes\Intro.gd:24:        1.0,
    Src/CutScenes\Intro.gd:25:        ["(If you know what I'm saying)", 0.01],
    Src/CutScenes\Intro.gd:26:        1.5,
    Src/CutScenes\Intro.gd:27:    ],
    Src/CutScenes\Intro.gd:28:    [
    Src/CutScenes\Intro.gd:29:        ["These sexually confident Bois had done the unimaginable.\n", 0.05],
    Src/CutScenes\Intro.gd:30:        2.0,
    Src/CutScenes\Intro.gd:31:        ["They had succeeded in finding the power of true friendship.\n", 0.05],
    Src/CutScenes\Intro.gd:32:        1.0,
    Src/CutScenes\Intro.gd:33:        ["And with it,", 0.05],
    Src/CutScenes\Intro.gd:34:        1.0,
    Src/CutScenes\Intro.gd:35:        [" each and every one of them became capable of tremendous strength.\n", 0.05],
    Src/CutScenes\Intro.gd:36:        1.0,
    Src/CutScenes\Intro.gd:37:        ["But,", 0.4],
    Src/CutScenes\Intro.gd:38:        1.0,
    Src/CutScenes\Intro.gd:39:        [" as Kanye once said,", 0.05],
    Src/CutScenes\Intro.gd:40:        1.0,
    Src/CutScenes\Intro.gd:41:        [" 'No one man should have all that power'.\n", 0.05],
    Src/CutScenes\Intro.gd:42:        2.0,
    Src/CutScenes\Intro.gd:43:    ],
    Src/CutScenes\Intro.gd:44:    [
    Src/CutScenes\Intro.gd:45:        ["At first", 0.05],
    Src/CutScenes\Intro.gd:46:        1.0,
    Src/CutScenes\Intro.gd:47:        [" nothing changed after achieving this power.\n", 0.05],
    Src/CutScenes\Intro.gd:48:        0.5,
    Src/CutScenes\Intro.gd:49:        ["They were mostly concerned with themselves,", 0.05],
    Src/CutScenes\Intro.gd:50:        0.5,
    Src/CutScenes\Intro.gd:51:        [" not worrying about anything beyond their basement.", 0.05],
    Src/CutScenes\Intro.gd:52:        1.5,
    Src/CutScenes\Intro.gd:53:    ],
    Src/CutScenes\Intro.gd:54:    [
    Src/CutScenes\Intro.gd:55:        ["However,", 0.01],
    Src/CutScenes\Intro.gd:56:        1.0,
    Src/CutScenes\Intro.gd:57:        [" news of their accomplishment spread far and wide.\n", 0.05],
    Src/CutScenes\Intro.gd:58:        1.0,
    Src/CutScenes\Intro.gd:59:        ["It did not take long for visitors to come from all corners of the globe.\n", 0.05],
    Src/CutScenes\Intro.gd:60:        1.0,
    Src/CutScenes\Intro.gd:61:        ["Courageous warriors came seeking to test their might against it.\n", 0.05],
    Src/CutScenes\Intro.gd:62:        1.0,
    Src/CutScenes\Intro.gd:63:        ["Learned scholars traveled to record, and study it.\n", 0.05],
    Src/CutScenes\Intro.gd:64:        1.0,
    Src/CutScenes\Intro.gd:65:        ["Cunning thieves navigated to the basement in hopes of stealing it.\n", 0.05],
    Src/CutScenes\Intro.gd:66:        2.0,
    Src/CutScenes\Intro.gd:67:    ],
    Src/CutScenes\Intro.gd:68:    [
    Src/CutScenes\Intro.gd:69:        ["The friends quickly grew frustrated from all the toxicity that followed.\n", 0.05],
    Src/CutScenes\Intro.gd:70:        1.0,
    Src/CutScenes\Intro.gd:71:        ["They then came to an agreement,", 0.05],
    Src/CutScenes\Intro.gd:72:        1.0,
    Src/CutScenes\Intro.gd:73:        [" holding hands they recited a pledge to one another, \n", 0.05],
    Src/CutScenes\Intro.gd:74:        1.0,
    Src/CutScenes\Intro.gd:75:        ["'we're done playing League of Legends'.\n", 0.01],
    Src/CutScenes\Intro.gd:76:        2.0,
    Src/CutScenes\Intro.gd:77:        ["And while they were at it, they also decided to cut themselves off from the rest of the world.", 0.05],
    Src/CutScenes\Intro.gd:78:        2.0,
    Src/CutScenes\Intro.gd:79:    ],
    Src/CutScenes\Intro.gd:80:    [
    Src/CutScenes\Intro.gd:81:        ["A potential catastrophe looms over all of us in that basement.\n", 0.05],
    Src/CutScenes\Intro.gd:82:        2.0,
    Src/CutScenes\Intro.gd:83:        ["On any given day these giants could wake from their slumber", 0.05],
    Src/CutScenes\Intro.gd:84:        1.0,
    Src/CutScenes\Intro.gd:85:        [" and decide to flatten this world.", 0.05],
    Src/CutScenes\Intro.gd:86:        2.0,
    Src/CutScenes\Intro.gd:87:    ],
    Src/CutScenes\Intro.gd:88:    [
    Src/CutScenes\Intro.gd:89:        ["You must vanquish these soon to be horsemen of the apocalypse.\n", 0.05],
    Src/CutScenes\Intro.gd:90:        2.0,
    Src/CutScenes\Intro.gd:91:        ["Remove this threat once and for all,", 0.05],
    Src/CutScenes\Intro.gd:92:        1.0,
    Src/CutScenes\Intro.gd:93:        [" to finally put an end to these so called.....", 0.05],
    Src/CutScenes\Intro.gd:94:        2.0,
    Src/CutScenes\Intro.gd:95:    ],
    Src/CutScenes\Intro.gd:96:]
    Src/CutScenes\Intro.gd:97:
    Src/CutScenes\Intro.gd:98:@onready var _tie = $Panel/TextInterfaceEngine  # GodotTIE text_interface_engine.gd
    Src/CutScenes\Intro.gd:99:@onready var _music: AudioStreamPlayer = $AudioStreamPlayer
    Src/CutScenes\Intro.gd:100:
    Src/CutScenes\Intro.gd:101:
    Src/CutScenes\Intro.gd:102:func _ready() -> void:
    Src/CutScenes\Intro.gd:103:    _play_crawl()
    Src/CutScenes\Intro.gd:104:
    Src/CutScenes\Intro.gd:105:
    Src/CutScenes\Intro.gd:106:func _unhandled_input(event: InputEvent) -> void:
    Src/CutScenes\Intro.gd:107:    if event.is_action_pressed("ui_accept"):
    Src/CutScenes\Intro.gd:108:        get_tree().change_scene_to_file(MAIN_MENU)
    Src/CutScenes\Intro.gd:109:
    Src/CutScenes\Intro.gd:110:
    Src/CutScenes\Intro.gd:111:func _play_crawl() -> void:
    Src/CutScenes\Intro.gd:112:    for page in PAGES:
    Src/CutScenes\Intro.gd:113:        _tie.reset()
    Src/CutScenes\Intro.gd:114:        for item in page:
    Src/CutScenes\Intro.gd:115:            if item is Array:
    Src/CutScenes\Intro.gd:116:                _tie.buff_text(item[0], item[1])
    Src/CutScenes\Intro.gd:117:            else:
    Src/CutScenes\Intro.gd:118:                _tie.buff_silence(item)
    Src/CutScenes\Intro.gd:119:        _tie.set_state(_tie.STATE_OUTPUT)
    Src/CutScenes\Intro.gd:120:        await _tie.buff_end
    Src/CutScenes\Intro.gd:121:    # A connection (unlike an await) is dropped if the player skips meanwhile.
    Src/CutScenes\Intro.gd:122:    get_tree().create_timer(END_PAUSE).timeout.connect(_on_crawl_finished)
    Src/CutScenes\Intro.gd:123:
    Src/CutScenes\Intro.gd:124:
    Src/CutScenes\Intro.gd:125:func _on_crawl_finished() -> void:
    Src/CutScenes\Intro.gd:126:    _music.stop()
    Src/CutScenes\Intro.gd:127:    get_tree().change_scene_to_file(MAIN_MENU)
    Src/CutScenes\IntroGabe.gd:1:extends Control
    Src/CutScenes\IntroGabe.gd:2:## Gabe's entrance before his fight: after a moment of black he drifts in from
    Src/CutScenes\IntroGabe.gd:3:## the right like he's parking, he introduces himself and begs Dunkey for
    Src/CutScenes\IntroGabe.gd:4:## power, Dunkey blesses him, then the curtain drops and the fight starts.
    Src/CutScenes\IntroGabe.gd:5:## Accept skips the drift.
    Src/CutScenes\IntroGabe.gd:6:
    Src/CutScenes\IntroGabe.gd:7:const DialogueBoxScene := preload("res://Src/Interface/DialogueBox.tscn")
    Src/CutScenes\IntroGabe.gd:8:const BlessingScene := preload("res://Src/Actors/Gabe/Blessing.tscn")
    Src/CutScenes\IntroGabe.gd:9:const DIALOGUE := "res://Src/CutScenes/dialogues/Gabe/IntroGabe.json"
    Src/CutScenes\IntroGabe.gd:10:const FIGHT_SCENE := "res://Src/Interface/GabeFight.tscn"
    Src/CutScenes\IntroGabe.gd:11:const BLACK_SECONDS := 1.2
    Src/CutScenes\IntroGabe.gd:12:const DRIFT_SECONDS := 0.9
    Src/CutScenes\IntroGabe.gd:13:## How far off the right edge of the screen he starts.
    Src/CutScenes\IntroGabe.gd:14:const START_OFFSET := 400.0
    Src/CutScenes\IntroGabe.gd:15:
    Src/CutScenes\IntroGabe.gd:16:var _arrival: Tween
    Src/CutScenes\IntroGabe.gd:17:
    Src/CutScenes\IntroGabe.gd:18:@onready var _gabe: Gabe = $Gabe
    Src/CutScenes\IntroGabe.gd:19:@onready var _music: AudioStreamPlayer = $Music
    Src/CutScenes\IntroGabe.gd:20:@onready var _arrival_sound: AudioStreamPlayer = $ArrivalSound
    Src/CutScenes\IntroGabe.gd:21:@onready var _curtain: AnimationPlayer = $CurtainColorRect/AnimationPlayer
    Src/CutScenes\IntroGabe.gd:22:
    Src/CutScenes\IntroGabe.gd:23:
    Src/CutScenes\IntroGabe.gd:24:func _ready() -> void:
    Src/CutScenes\IntroGabe.gd:25:    _curtain.play("fade_in")
    Src/CutScenes\IntroGabe.gd:26:    var landing := _gabe.position.x
    Src/CutScenes\IntroGabe.gd:27:    _gabe.position.x = get_viewport_rect().size.x + START_OFFSET
    Src/CutScenes\IntroGabe.gd:28:    _arrival = create_tween()
    Src/CutScenes\IntroGabe.gd:29:    _arrival.tween_interval(BLACK_SECONDS)
    Src/CutScenes\IntroGabe.gd:30:    _arrival.tween_callback(_arrival_sound.play)
    Src/CutScenes\IntroGabe.gd:31:    _arrival.tween_property(_gabe, "position:x", landing, DRIFT_SECONDS) \
    Src/CutScenes\IntroGabe.gd:32:            .set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
    Src/CutScenes\IntroGabe.gd:33:    # The swish is imported looping, for Mitch's boomerangs, so stop it once
    Src/CutScenes\IntroGabe.gd:34:    # he's parked.
    Src/CutScenes\IntroGabe.gd:35:    _arrival.tween_callback(_arrival_sound.stop)
    Src/CutScenes\IntroGabe.gd:36:    await _arrival.finished
    Src/CutScenes\IntroGabe.gd:37:    _start_dialogue()
    Src/CutScenes\IntroGabe.gd:38:
    Src/CutScenes\IntroGabe.gd:39:
    Src/CutScenes\IntroGabe.gd:40:func _unhandled_input(event: InputEvent) -> void:
    Src/CutScenes\IntroGabe.gd:41:    if event.is_action_pressed("ui_accept") and _arrival.is_running():
    Src/CutScenes\IntroGabe.gd:42:        # Handled first, so the dialogue that starts now doesn't see the press.
    Src/CutScenes\IntroGabe.gd:43:        get_viewport().set_input_as_handled()
    Src/CutScenes\IntroGabe.gd:44:        _arrival.custom_step(BLACK_SECONDS + DRIFT_SECONDS)
    Src/CutScenes\IntroGabe.gd:45:
    Src/CutScenes\IntroGabe.gd:46:
    Src/CutScenes\IntroGabe.gd:47:func _start_dialogue() -> void:
    Src/CutScenes\IntroGabe.gd:48:    var dialogue: DialogueBox = DialogueBoxScene.instantiate()
    Src/CutScenes\IntroGabe.gd:49:    dialogue.dialogue_path = DIALOGUE
    Src/CutScenes\IntroGabe.gd:50:    dialogue.line_event.connect(_on_line_event)
    Src/CutScenes\IntroGabe.gd:51:    add_child(dialogue)
    Src/CutScenes\IntroGabe.gd:52:    await dialogue.finished
    Src/CutScenes\IntroGabe.gd:53:
    Src/CutScenes\IntroGabe.gd:54:    var blessing := BlessingScene.instantiate()
    Src/CutScenes\IntroGabe.gd:55:    blessing.target = _gabe
    Src/CutScenes\IntroGabe.gd:56:    add_child(blessing)
    Src/CutScenes\IntroGabe.gd:57:    await blessing.finished
    Src/CutScenes\IntroGabe.gd:58:
    Src/CutScenes\IntroGabe.gd:59:    _curtain.play("fade_out")
    Src/CutScenes\IntroGabe.gd:60:    await get_tree().create_timer(1).timeout
    Src/CutScenes\IntroGabe.gd:61:    # The fight carries on with the same track from where it has got to.
    Src/CutScenes\IntroGabe.gd:62:    Main.carry_music(_music.stream, _music.get_playback_position())
    Src/CutScenes\IntroGabe.gd:63:    get_tree().change_scene_to_file(FIGHT_SCENE)
    Src/CutScenes\IntroGabe.gd:64:
    Src/CutScenes\IntroGabe.gd:65:
    Src/CutScenes\IntroGabe.gd:66:func _on_line_event(event: String) -> void:
    Src/CutScenes\IntroGabe.gd:67:    if event == "music":
    Src/CutScenes\IntroGabe.gd:68:        _music.play()
    Src/CutScenes\IntroAlex.gd:1:extends Control
    Src/CutScenes\IntroAlex.gd:2:## Alex's entrance before his fight: a spotlight clunks on in the dark, he
    Src/CutScenes\IntroAlex.gd:3:## fades in standing in it, says his piece, then the curtain drops and the
    Src/CutScenes\IntroAlex.gd:4:## fight starts. Accept skips to the dialogue.
    Src/CutScenes\IntroAlex.gd:5:
    Src/CutScenes\IntroAlex.gd:6:const DialogueBoxScene := preload("res://Src/Interface/DialogueBox.tscn")
    Src/CutScenes\IntroAlex.gd:7:const DIALOGUE := "res://Src/CutScenes/dialogues/Alex/IntroAlex.json"
    Src/CutScenes\IntroAlex.gd:8:const FIGHT_SCENE := "res://Src/Interface/AlexFight.tscn"
    Src/CutScenes\IntroAlex.gd:9:const BLACK_SECONDS := 1.2
    Src/CutScenes\IntroAlex.gd:10:const LIGHT_SECONDS := 0.5
    Src/CutScenes\IntroAlex.gd:11:const FADE_SECONDS := 0.8
    Src/CutScenes\IntroAlex.gd:12:
    Src/CutScenes\IntroAlex.gd:13:var _arrival: Tween
    Src/CutScenes\IntroAlex.gd:14:
    Src/CutScenes\IntroAlex.gd:15:@onready var _alex: Node2D = $Alex
    Src/CutScenes\IntroAlex.gd:16:@onready var _spotlight: Polygon2D = $Spotlight
    Src/CutScenes\IntroAlex.gd:17:@onready var _spotlight_sound: AudioStreamPlayer = $SpotlightSound
    Src/CutScenes\IntroAlex.gd:18:@onready var _music: AudioStreamPlayer = $Music
    Src/CutScenes\IntroAlex.gd:19:@onready var _curtain: AnimationPlayer = $CurtainColorRect/AnimationPlayer
    Src/CutScenes\IntroAlex.gd:20:
    Src/CutScenes\IntroAlex.gd:21:
    Src/CutScenes\IntroAlex.gd:22:func _ready() -> void:
    Src/CutScenes\IntroAlex.gd:23:    _curtain.play("fade_in")
    Src/CutScenes\IntroAlex.gd:24:    _spotlight.hide()
    Src/CutScenes\IntroAlex.gd:25:    _alex.modulate.a = 0.0
    Src/CutScenes\IntroAlex.gd:26:    _arrival = create_tween()
    Src/CutScenes\IntroAlex.gd:27:    _arrival.tween_interval(BLACK_SECONDS)
    Src/CutScenes\IntroAlex.gd:28:    _arrival.tween_callback(_spotlight.show)
    Src/CutScenes\IntroAlex.gd:29:    _arrival.tween_callback(_spotlight_sound.play)
    Src/CutScenes\IntroAlex.gd:30:    _arrival.tween_interval(LIGHT_SECONDS)
    Src/CutScenes\IntroAlex.gd:31:    _arrival.tween_property(_alex, "modulate:a", 1.0, FADE_SECONDS)
    Src/CutScenes\IntroAlex.gd:32:    await _arrival.finished
    Src/CutScenes\IntroAlex.gd:33:    _start_dialogue()
    Src/CutScenes\IntroAlex.gd:34:
    Src/CutScenes\IntroAlex.gd:35:
    Src/CutScenes\IntroAlex.gd:36:func _unhandled_input(event: InputEvent) -> void:
    Src/CutScenes\IntroAlex.gd:37:    if event.is_action_pressed("ui_accept") and _arrival.is_running():
    Src/CutScenes\IntroAlex.gd:38:        # Handled first, so the dialogue that starts now doesn't see the press.
    Src/CutScenes\IntroAlex.gd:39:        get_viewport().set_input_as_handled()
    Src/CutScenes\IntroAlex.gd:40:        _arrival.custom_step(BLACK_SECONDS + LIGHT_SECONDS + FADE_SECONDS)
    Src/CutScenes\IntroAlex.gd:41:
    Src/CutScenes\IntroAlex.gd:42:
    Src/CutScenes\IntroAlex.gd:43:func _start_dialogue() -> void:
    Src/CutScenes\IntroAlex.gd:44:    var dialogue: DialogueBox = DialogueBoxScene.instantiate()
    Src/CutScenes\IntroAlex.gd:45:    dialogue.dialogue_path = DIALOGUE
    Src/CutScenes\IntroAlex.gd:46:    add_child(dialogue)
    Src/CutScenes\IntroAlex.gd:47:    await dialogue.finished
    Src/CutScenes\IntroAlex.gd:48:
    Src/CutScenes\IntroAlex.gd:49:    _music.stop()
    Src/CutScenes\IntroAlex.gd:50:    _curtain.play("fade_out")
    Src/CutScenes\IntroAlex.gd:51:    await get_tree().create_timer(1).timeout
    Src/CutScenes\IntroAlex.gd:52:    get_tree().change_scene_to_file(FIGHT_SCENE)
    Src/CutScenes\IntroRafi.gd:1:extends Control
    Src/CutScenes\IntroRafi.gd:2:## Rafi's entrance before his fight: he fades in out of the dark, already
    Src/CutScenes\IntroRafi.gd:3:## standing there with his arms crossed, says his piece, then the curtain drops
    Src/CutScenes\IntroRafi.gd:4:## and the fight starts. Accept skips the fade.
    Src/CutScenes\IntroRafi.gd:5:
    Src/CutScenes\IntroRafi.gd:6:const DialogueBoxScene := preload("res://Src/Interface/DialogueBox.tscn")
    Src/CutScenes\IntroRafi.gd:7:const DIALOGUE := "res://Src/CutScenes/dialogues/Rafi/IntroRafi.json"
    Src/CutScenes\IntroRafi.gd:8:const FIGHT_SCENE := "res://Src/Interface/RafiFight.tscn"
    Src/CutScenes\IntroRafi.gd:9:const BLACK_SECONDS := 1.0
    Src/CutScenes\IntroRafi.gd:10:const FADE_SECONDS := 2.5
    Src/CutScenes\IntroRafi.gd:11:
    Src/CutScenes\IntroRafi.gd:12:var _arrival: Tween
    Src/CutScenes\IntroRafi.gd:13:
    Src/CutScenes\IntroRafi.gd:14:@onready var _rafi: Node2D = $Rafi
    Src/CutScenes\IntroRafi.gd:15:@onready var _music: AudioStreamPlayer = $Music
    Src/CutScenes\IntroRafi.gd:16:@onready var _curtain: AnimationPlayer = $CurtainColorRect/AnimationPlayer
    Src/CutScenes\IntroRafi.gd:17:
    Src/CutScenes\IntroRafi.gd:18:
    Src/CutScenes\IntroRafi.gd:19:func _ready() -> void:
    Src/CutScenes\IntroRafi.gd:20:    _curtain.play("fade_in")
    Src/CutScenes\IntroRafi.gd:21:    _rafi.modulate.a = 0.0
    Src/CutScenes\IntroRafi.gd:22:    _arrival = create_tween()
    Src/CutScenes\IntroRafi.gd:23:    _arrival.tween_interval(BLACK_SECONDS)
    Src/CutScenes\IntroRafi.gd:24:    _arrival.tween_property(_rafi, "modulate:a", 1.0, FADE_SECONDS)
    Src/CutScenes\IntroRafi.gd:25:    await _arrival.finished
    Src/CutScenes\IntroRafi.gd:26:    _start_dialogue()
    Src/CutScenes\IntroRafi.gd:27:
    Src/CutScenes\IntroRafi.gd:28:
    Src/CutScenes\IntroRafi.gd:29:func _unhandled_input(event: InputEvent) -> void:
    Src/CutScenes\IntroRafi.gd:30:    if event.is_action_pressed("ui_accept") and _arrival.is_running():
    Src/CutScenes\IntroRafi.gd:31:        # Handled first, so the dialogue that starts now doesn't see the press.
    Src/CutScenes\IntroRafi.gd:32:        get_viewport().set_input_as_handled()
    Src/CutScenes\IntroRafi.gd:33:        _arrival.custom_step(BLACK_SECONDS + FADE_SECONDS)
    Src/CutScenes\IntroRafi.gd:34:
    Src/CutScenes\IntroRafi.gd:35:
    Src/CutScenes\IntroRafi.gd:36:func _start_dialogue() -> void:
    Src/CutScenes\IntroRafi.gd:37:    var dialogue: DialogueBox = DialogueBoxScene.instantiate()
    Src/CutScenes\IntroRafi.gd:38:    dialogue.dialogue_path = DIALOGUE
    Src/CutScenes\IntroRafi.gd:39:    add_child(dialogue)
    Src/CutScenes\IntroRafi.gd:40:    await dialogue.finished
    Src/CutScenes\IntroRafi.gd:41:
    Src/CutScenes\IntroRafi.gd:42:    _music.stop()
    Src/CutScenes\IntroRafi.gd:43:    _curtain.play("fade_out")
    Src/CutScenes\IntroRafi.gd:44:    await get_tree().create_timer(1).timeout
    Src/CutScenes\IntroRafi.gd:45:    get_tree().change_scene_to_file(FIGHT_SCENE)
    export_presets.cfg:1:[runnable_presets]
    export_presets.cfg:2:
    export_presets.cfg:3:"Windows Desktop"="Windows Desktop"
    export_presets.cfg:4:Web="Web"
    export_presets.cfg:5:
    export_presets.cfg:6:[preset.0]
    export_presets.cfg:7:
    export_presets.cfg:8:name="Windows Desktop"
    export_presets.cfg:9:platform="Windows Desktop"
    export_presets.cfg:10:dedicated_server=false
    export_presets.cfg:11:custom_features=""
    export_presets.cfg:12:export_filter="all_resources"
    export_presets.cfg:13:include_filter="*.json,*.ico"
    export_presets.cfg:14:exclude_filter=""
    export_presets.cfg:15:export_path="../../../Desktop/BasementDwellers.exe"
    export_presets.cfg:16:patches=PackedStringArray()
    export_presets.cfg:17:patch_delta_encoding=false
    export_presets.cfg:18:patch_delta_compression_level_zstd=19
    export_presets.cfg:19:patch_delta_min_reduction=0.1
    export_presets.cfg:20:patch_delta_include_filters="*"
    export_presets.cfg:21:patch_delta_exclude_filters=""
    export_presets.cfg:22:encryption_include_filters=""
    export_presets.cfg:23:encryption_exclude_filters=""
    export_presets.cfg:24:seed=0
    export_presets.cfg:25:encrypt_pck=false
    export_presets.cfg:26:encrypt_directory=false
    export_presets.cfg:27:script_export_mode=1
    export_presets.cfg:28:
    export_presets.cfg:29:[preset.0.options]
    export_presets.cfg:30:
    export_presets.cfg:31:custom_template/debug=""
    export_presets.cfg:32:custom_template/release=""
    export_presets.cfg:33:debug/export_console_wrapper=1
    export_presets.cfg:34:binary_format/embed_pck=false
    export_presets.cfg:35:texture_format/s3tc_bptc=true
    export_presets.cfg:36:texture_format/etc2_astc=false
    export_presets.cfg:37:shader_baker/enabled=false
    export_presets.cfg:38:binary_format/architecture="x86_64"
    export_presets.cfg:39:codesign/enable=false
    export_presets.cfg:40:codesign/timestamp=true
    export_presets.cfg:41:codesign/timestamp_server_url=""
    export_presets.cfg:42:codesign/digest_algorithm=1
    export_presets.cfg:43:codesign/description=""
    export_presets.cfg:44:codesign/custom_options=PackedStringArray()
    export_presets.cfg:45:application/modify_resources=true
    export_presets.cfg:46:application/icon="res://BDTempICCON-256.ico"
    export_presets.cfg:47:application/console_wrapper_icon=""
    export_presets.cfg:48:application/icon_interpolation=4
    export_presets.cfg:49:application/file_version=""
    export_presets.cfg:50:application/product_version=""
    export_presets.cfg:51:application/company_name=""
    export_presets.cfg:52:application/product_name=""
    export_presets.cfg:53:application/file_description=""
    export_presets.cfg:54:application/copyright=""
    export_presets.cfg:55:application/trademarks=""
    export_presets.cfg:56:application/export_angle=0
    export_presets.cfg:57:application/export_d3d12=0
    export_presets.cfg:58:application/d3d12_agility_sdk_multiarch=true
    export_presets.cfg:59:ssh_remote_deploy/enabled=false
    export_presets.cfg:60:ssh_remote_deploy/host="user@host_ip"
    export_presets.cfg:61:ssh_remote_deploy/port="22"
    export_presets.cfg:62:ssh_remote_deploy/extra_args_ssh=""
    export_presets.cfg:63:ssh_remote_deploy/extra_args_scp=""
    export_presets.cfg:64:ssh_remote_deploy/run_script="Expand-Archive -LiteralPath '{temp_dir}\\{archive_name}' -DestinationPath '{temp_dir}'
    export_presets.cfg:65:$action = New-ScheduledTaskAction -Execute '{temp_dir}\\{exe_name}' -Argument '{cmd_args}'
    export_presets.cfg:66:$trigger = New-ScheduledTaskTrigger -Once -At 00:00
    export_presets.cfg:67:$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
    export_presets.cfg:68:$task = New-ScheduledTask -Action $action -Trigger $trigger -Settings $settings
    export_presets.cfg:69:Register-ScheduledTask godot_remote_debug -InputObject $task -Force:$true
    export_presets.cfg:70:Start-ScheduledTask -TaskName godot_remote_debug
    export_presets.cfg:71:while (Get-ScheduledTask -TaskName godot_remote_debug | ? State -eq running) { Start-Sleep -Milliseconds 100 }
    export_presets.cfg:72:Unregister-ScheduledTask -TaskName godot_remote_debug -Confirm:$false -ErrorAction:SilentlyContinue"
    export_presets.cfg:73:ssh_remote_deploy/cleanup_script="Stop-ScheduledTask -TaskName godot_remote_debug -ErrorAction:SilentlyContinue
    export_presets.cfg:74:Unregister-ScheduledTask -TaskName godot_remote_debug -Confirm:$false -ErrorAction:SilentlyContinue
    export_presets.cfg:75:Remove-Item -Recurse -Force '{temp_dir}'"
    export_presets.cfg:76:texture_format/bptc=false
    export_presets.cfg:77:texture_format/s3tc=true
    export_presets.cfg:78:texture_format/etc=false
    export_presets.cfg:79:texture_format/etc2=false
    export_presets.cfg:80:texture_format/no_bptc_fallbacks=true
    export_presets.cfg:81:binary_format/64_bits=true
    export_presets.cfg:82:
    export_presets.cfg:83:[preset.1]
    export_presets.cfg:84:
    export_presets.cfg:85:name="Web"
    export_presets.cfg:86:platform="Web"
    export_presets.cfg:87:dedicated_server=false
    export_presets.cfg:88:custom_features=""
    export_presets.cfg:89:export_filter="all_resources"
    export_presets.cfg:90:include_filter="*.json, *.ico"
    export_presets.cfg:91:exclude_filter="Assets/PracAnim/*, Assets/Krank_sounds/*, Assets/Sound/SFX/EssentialGameAudiopack/*, Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/*, Assets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/*, Assets/Sprites/BarBackground.png, Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Heaven Sings.mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Theme Crystalized .mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Times.mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Power Of Thy YES.mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Italo Unlimited.mp3, scripts/*"
    export_presets.cfg:92:export_path="../../../../Playground/belousovd1.github.io/Basement_Dwellers.html"
    export_presets.cfg:93:patches=PackedStringArray()
    export_presets.cfg:94:patch_delta_encoding=false
    export_presets.cfg:95:patch_delta_compression_level_zstd=19
    export_presets.cfg:96:patch_delta_min_reduction=0.1
    export_presets.cfg:97:patch_delta_include_filters="*"
    export_presets.cfg:98:patch_delta_exclude_filters=""
    export_presets.cfg:99:encryption_include_filters=""
    export_presets.cfg:100:encryption_exclude_filters=""
    export_presets.cfg:101:seed=0
    export_presets.cfg:102:encrypt_pck=false
    export_presets.cfg:103:encrypt_directory=false
    export_presets.cfg:104:script_export_mode=1
    export_presets.cfg:105:
    export_presets.cfg:106:[preset.1.options]
    export_presets.cfg:107:
    export_presets.cfg:108:custom_template/debug=""
    export_presets.cfg:109:custom_template/release=""
    export_presets.cfg:110:variant/extensions_support=false
    export_presets.cfg:111:variant/thread_support=false
    export_presets.cfg:112:vram_texture_compression/for_desktop=true
    export_presets.cfg:113:vram_texture_compression/for_mobile=false
    export_presets.cfg:114:html/export_icon=true
    export_presets.cfg:115:html/custom_html_shell=""
    export_presets.cfg:116:html/head_include=""
    export_presets.cfg:117:html/canvas_resize_policy=2
    export_presets.cfg:118:html/focus_canvas_on_start=true
    export_presets.cfg:119:html/experimental_virtual_keyboard=false
    export_presets.cfg:120:progressive_web_app/enabled=false
    export_presets.cfg:121:progressive_web_app/ensure_cross_origin_isolation_headers=true
    export_presets.cfg:122:progressive_web_app/offline_page=""
    export_presets.cfg:123:progressive_web_app/display=1
    export_presets.cfg:124:progressive_web_app/orientation=0
    export_presets.cfg:125:progressive_web_app/icon_144x144=""
    export_presets.cfg:126:progressive_web_app/icon_180x180=""
    export_presets.cfg:127:progressive_web_app/icon_512x512=""
    export_presets.cfg:128:progressive_web_app/background_color=Color(0, 0, 0, 1)
    export_presets.cfg:129:threads/emscripten_pool_size=8
    export_presets.cfg:130:threads/godot_pool_size=4
    ✓ • 365ms

## Activity

    $ Get-Content .vscode/settings.json; Get-Content Src/Interface/Main.gd,Src/Actors/Boss.gd; rg -n "^" Src/Actors/Mike/Phases/MikeStage.gd; Get-Content export_presets.cfg; git ls-files | Select-String '(^icon|weapons/|\.github/)'
    {
        "godotTools.editorPath.godot4": "c:\\Dev\\GameDev\\Engines\\Godot\\Godot_v4.7.2-stable_win64.exe\\Godot_v4.7.2-stable_win64.exe"
    }
    class_name Main
    extends Node
    ## A boss fight. Alternates the boss's attack rounds with the player's attack
    ## bar, plays the dialogue between stages, and handles winning and losing.
    ##
    ## Main.tscn fights Mitch; MikeFight.tscn inherits it and sets [member boss_scene]
    ## to Mike. The boss supplies its own stages, dialogue and music.
    
    const AttackBarScene := preload("res://Src/Interface/AttackBar.tscn")
    const DialogueBoxScene := preload("res://Src/Interface/DialogueBox.tscn")
    const ATTACK_BAR_POSITION := Vector2(960, 800)
    ## Fight music made of layers played in sync (an [AudioStreamSynchronized])
    ## starts on its first layer and evolves into its last as the fight starts:
    ## after EVOLVE_DELAY seconds it crossfades over EVOLVE_SECONDS.
    const EVOLVE_DELAY := 1.0
    const EVOLVE_SECONDS := 4.0
    ## Quieter than this counts as silent.
    const SILENT_DB := -80.0
    
    ## Music that was already playing when the fight scene was entered, and how far
    ## into it, so the fight can carry on with it. See [method carry_music].
    static var _carried_music: AudioStream
    static var _carried_position := 0.0
    
    ## The [Boss] to fight. It is added behind the arena when the fight starts.
    @export var boss_scene: PackedScene
    
    # The instantiated boss scene is a runtime object; its concrete type is provided by
    # the scene that owns this script, so avoid a hard type reference here to prevent
    # editor errors when the Boss class is not resolvable in this scope.
    var boss
    
    ## Whether the dialogue before this stage already started its music.
    var _music_started_early := false
    
    @onready var background: ColorRect = $ColorRect
    @onready var player: CharacterBody2D = $Player
    @onready var hud: Control = $Interface
    @onready var camera: Camera2D = $OnHitCamera
    @onready var music: AudioStreamPlayer = $Music
    @onready var curtain: AnimationPlayer = $CurtainColorRect/AnimationPlayer
    
    
    func _ready() -> void:
        DeathMenu.fight_scene = scene_file_path
        boss = boss_scene.instantiate()
        boss.position = boss.fight_position
        boss.scale = boss.fight_scale
        boss.add_to_group("environment")
        background.add_sibling(boss)
    
        hud.set_max_health(player.max_health)
        curtain.play("fade_in")
        boss.attacks_finished.connect(_player_turn)
        _play_music(boss.music_for_stage(0))
        boss.start_stage(0)
        boss.start_talking()
    
    
    func _player_turn() -> void:
        boss.stop_talking()
        get_tree().call_group("defense", "hide")
        boss.stage.on_player_turn_started()
    
        var attack_bar := AttackBarScene.instantiate()
        attack_bar.position = ATTACK_BAR_POSITION
        attack_bar.fast = boss.is_final_stage()
        add_child(attack_bar)
        var damage: int = await attack_bar.struck
        await boss.play_hit()
        attack_bar.queue_free()
    
        boss.take_damage(damage)
        if boss.is_defeated():
            _end_stage()
            return
        boss.stage.on_player_turn_ended(boss.health)
        get_tree().call_group("defense", "show")
        boss.stage.resume()
        boss.play_idle()
        boss.start_talking()
    
    
    ## The boss has been beaten for this stage: it talks, then the next stage
    ## starts or it dies.
    func _end_stage() -> void:
        get_tree().call_group("defense", "hide")
        boss.play_idle()
        boss.scale = boss.dialogue_scale
        boss.position = boss.dialogue_position
        boss.on_stage_beaten()
        if boss.is_final_stage() or boss.music_for_stage(boss.stage_index + 1):
            music.stop()
    
        var dialogue: DialogueBox = DialogueBoxScene.instantiate()
        dialogue.dialogue_path = boss.stage_end_dialogues[boss.stage_index]
        dialogue.line_event.connect(_on_dialogue_event)
        add_child(dialogue)
        await dialogue.finished
    
        if boss.is_final_stage():
            _boss_dies()
        else:
            _next_stage()
    
    
    func _next_stage() -> void:
        curtain.play("fade_out")
        await curtain.animation_finished
        curtain.play("fade_in")
        boss.scale = boss.fight_scale
        boss.position = boss.fight_position
        get_tree().call_group("defense", "show")
        await get_tree().create_timer(2).timeout
        boss.start_stage(boss.stage_index + 1)
        boss.start_talking()
        var stage_music: AudioStream = boss.music_for_stage(boss.stage_index)
        if stage_music and not _music_started_early:
            _play_music(stage_music)
        _music_started_early = false
    
    
    ## A line of the dialogue between stages with a "music" event starts the next
    ## stage's music there and then, rather than when the stage begins.
    func _on_dialogue_event(event: String) -> void:
        if event != "music":
            return
        var next_music: AudioStream = boss.music_for_stage(boss.stage_index + 1)
        if next_music:
            _play_music(next_music)
            _music_started_early = true
    
    
    func _boss_dies() -> void:
        await boss.die()
        # Beating a boss unlocks the next one on the Load screen.
        Progress.unlock(boss.next_scene)
        get_tree().change_scene_to_file(boss.next_scene)
    
    
    ## Has the next fight's first music carry on from [param position] in
    ## [param stream], if that is the music it starts with.
    static func carry_music(stream: AudioStream, position: float) -> void:
        _carried_music = stream
        _carried_position = position
    
    
    func _play_music(stream: AudioStream) -> void:
        var carried := stream == _carried_music
        var layered := stream as AudioStreamSynchronized
        if layered:
            # Music that was carried in may be this one's first layer. Work on a
            # copy, so evolving it doesn't change the shared resource.
            carried = carried or layered.get_sync_stream(0) == _carried_music
            layered = layered.duplicate()
            stream = layered
        music.stop()
        music.stream = stream
        music.play(_carried_position if carried else 0.0)
        _carried_music = null
        if layered:
            _evolve_music(layered)
    
    
    ## Crossfades [param layered] from its first layer into its last.
    func _evolve_music(layered: AudioStreamSynchronized) -> void:
        var last := layered.stream_count - 1
        for i in layered.stream_count:
            layered.set_sync_stream_volume(i, 0.0 if i == 0 else SILENT_DB)
        var fade := func(t: float) -> void:
            # Equal power, so the music doesn't dip in the middle.
            layered.set_sync_stream_volume(0, maxf(linear_to_db(cos(t * PI / 2)), SILENT_DB))
            layered.set_sync_stream_volume(last, maxf(linear_to_db(sin(t * PI / 2)), SILENT_DB))
        create_tween().tween_method(fade, 0.0, 1.0, EVOLVE_SECONDS).set_delay(EVOLVE_DELAY)
    
    
    func _on_player_hit(health: int) -> void:
        camera.shake()
        hud.show_health(health)
    
    
    func _on_player_died() -> void:
        music.stop()
        get_tree().call_group("environment", "queue_free")
    
    
    func _on_player_death_animation_finished() -> void:
        get_tree().change_scene_to_file("res://Src/Interface/Menus/DeathMenu.tscn")
    class_name Boss
    extends Node2D
    ## A boss for Main to fight. Owns its health, its animations, its banter and
    ## the active [BossStage]; Main takes it through its stages one after another.
    ##
    ## A boss scene needs an AnimationPlayer with "idle" and "hit" animations, and
    ## an AudioStreamPlayer named DeathSound.
    
    ## Emitted whenever the current stage finishes a round of attacks.
    signal attacks_finished
    
    const MAX_HEALTH := 100
    const SpeechBubbleScene := preload("res://Src/Interface/SpeechBubble.tscn")
    const DeathEffectScene := preload("res://Assets/Shaders/BodySprites.tscn")
    const DEATH_SECONDS := 4.0
    
    ## The stages, in the order they are fought.
    @export var stages: Array[PackedScene] = []
    ## Dialogue played when each stage is beaten, one per stage.
    @export_file("*.json") var stage_end_dialogues: Array[String] = []
    ## Music for each stage. A stage without any keeps the previous music playing.
    @export var stage_music: Array[AudioStream] = []
    ## Scene shown once the boss is dead.
    @export_file("*.tscn") var next_scene := "res://Src/Interface/Menus/ToBeContinued.tscn"
    
    @export_group("Placement")
    ## Where the boss is, and how big, while it attacks.
    @export var fight_position := Vector2(960, 336)
    @export var fight_scale := Vector2.ONE
    ## Where the boss is, and how big, while it talks between stages.
    @export var dialogue_position := Vector2(960, 540)
    @export var dialogue_scale := Vector2.ONE
    
    @export_group("Banter")
    ## Lines said mid-fight.
    @export var banter: Array[String] = []
    ## Seconds between lines, picked at random in this range.
    @export var banter_interval := Vector2(5.0, 9.0)
    ## Node the speech bubble's tail points at, and the offset from it in that
    ## node's own space.
    @export var mouth: Node2D
    @export var mouth_offset := Vector2.ZERO
    
    @export_group("Death")
    ## Image the boss shatters into. Leave empty to keep the effect's own image,
    ## which is Mitch's sprite sheet.
    @export var death_texture: Texture2D
    ## Centre and scale of the shattering image, in the boss's own space.
    @export var death_offset := Vector2.ZERO
    @export var death_scale := Vector2.ONE
    
    var health := MAX_HEALTH
    var stage_index := -1
    var stage: BossStage
    var idle_animation := "idle"
    var _bubble: SpeechBubble
    var _banter_timer := Timer.new()
    
    @onready var animation_player: AnimationPlayer = $AnimationPlayer
    @onready var _death_sound: AudioStreamPlayer = $DeathSound
    
    
    func _ready() -> void:
        _banter_timer.one_shot = true
        _banter_timer.timeout.connect(_on_banter_timer_timeout)
        add_child(_banter_timer)
        play_idle()
    
    
    ## Replaces the current stage with stage [param index] (0-based) at full health.
    func start_stage(index: int) -> void:
        if stage:
            stage.queue_free()
        stage_index = index
        health = MAX_HEALTH
        stage = stages[index].instantiate()
        stage.attacks_finished.connect(attacks_finished.emit)
        add_child(stage)
        if is_final_stage():
            power_up()
    
    
    ## Removes the stage, along with everything it spawned.
    func end_stage() -> void:
        stage.queue_free()
        stage = null
    
    
    func is_final_stage() -> bool:
        return stage_index == stages.size() - 1
    
    
    ## The music stage [param index] starts, or null if it keeps the music playing.
    func music_for_stage(index: int) -> AudioStream:
        return stage_music[index] if index < stage_music.size() else null
    
    
    func take_damage(amount: int) -> void:
        health -= amount
    
    
    func is_defeated() -> bool:
        return health <= 0
    
    
    ## Called when the current stage is beaten, before its dialogue. Beating the
    ## second-to-last stage powers the boss up, so it talks in its final look;
    ## beating the last one removes it.
    func on_stage_beaten() -> void:
        if stage_index == stages.size() - 2:
            power_up()
        elif is_final_stage():
            end_stage()
    
    
    ## Switches the boss to its final-stage look, which it keeps from then on.
    func power_up() -> void:
        pass
    
    
    func play_idle() -> void:
        animation_player.play(idle_animation)
    
    
    ## Plays the hit animation and returns once it has finished.
    func play_hit() -> void:
        animation_player.play("hit")
        await animation_player.animation_finished
    
    
    ## Plays the last hit, shatters the boss into pixels, and returns once the
    ## pixels have fallen away.
    func die() -> void:
        await play_hit()
        var effect: GPUParticles2D = DeathEffectScene.instantiate()
        if death_texture:
            var pixels := effect.process_material.duplicate() as ShaderMaterial
            var half_size := death_texture.get_size() / 2
            pixels.set_shader_parameter("sprite", death_texture)
            pixels.set_shader_parameter("emission_box_extents", Vector3(half_size.x, half_size.y, 1))
            effect.process_material = pixels
        effect.position = to_global(death_offset)
        effect.scale = scale * death_scale
        hide()
        get_parent().add_child(effect)
        effect.emitting = true
        _death_sound.play()
        await get_tree().create_timer(DEATH_SECONDS).timeout
    
    
    ## Starts saying a line from [member banter] every so often.
    func start_talking() -> void:
        _schedule_banter()
    
    
    ## Stops the banter and closes any open speech bubble.
    func stop_talking() -> void:
        _banter_timer.stop()
        if is_instance_valid(_bubble):
            _bubble.queue_free()
    
    
    ## Shows [param line] in a speech bubble at the boss's mouth, unless one is up.
    ## With [param interrupt], it replaces the line that is up instead.
    func say(line: String, interrupt := false) -> void:
        if is_instance_valid(_bubble):
            if not interrupt:
                return
            _bubble.queue_free()
        _bubble = SpeechBubbleScene.instantiate()
        _bubble.speaker = mouth
        _bubble.speaker_offset = mouth_offset
        _bubble.finished.connect(_schedule_banter)
        add_child(_bubble)
        _bubble.say(line)
    
    
    func _schedule_banter() -> void:
        _banter_timer.start(randf_range(banter_interval.x, banter_interval.y))
    
    
    func _on_banter_timer_timeout() -> void:
        if not banter.is_empty():
            say(banter.pick_random())
    1:class_name MikeStage
    2:extends ArenaStage
    3:## One of Mike's stages, with helpers that spawn his attacks in arena space.
    4:
    5:const WireCubeScene := preload("res://Src/Actors/Mike/Attacks/WireCube.tscn")
    6:const EdgeWallScene := preload("res://Src/Actors/Mike/Attacks/EdgeWall.tscn")
    7:const LoopCutScene := preload("res://Src/Actors/Mike/Attacks/LoopCut.tscn")
    8:const ExtrudeScene := preload("res://Src/Actors/Mike/Attacks/Extrude.tscn")
    9:const RenderTileScene := preload("res://Src/Actors/Mike/Attacks/RenderTile.tscn")
    10:const WeaponScene := preload("res://Src/Actors/Mike/Attacks/Weapon.tscn")
    11:const SlashScene := preload("res://Src/Actors/Mike/Attacks/Slash.tscn")
    12:const WEAPON_DIR := "res://Assets/Sprites/Mike/weapons/"
    13:## How far edge rows and loop cuts reach past the arena walls.
    14:const OVERHANG := 30.0
    15:const CUT_THICKNESS := 12.0
    16:## Pixels between the blades of a row. With the weapons' narrowest hitbox, the
    17:## player can't fit between neighbours, only through the row's gap.
    18:const BLADE_SPACING := 32.0
    19:## Seconds between the last keyframe going in and the volley playing back, and
    20:## how long each weapon in it rattles before it flies.
    21:const VOLLEY_PAUSE := 0.45
    22:const VOLLEY_RATTLE := 0.15
    23:
    24:## Every weapon sprite, and the long narrow ones among them (swords, spears,
    25:## long axes, forks), loaded by the first of Mike's stages.
    26:static var _weapons: Array[Texture2D] = []
    27:static var _blades: Array[Texture2D] = []
    28:
    29:
    30:func _ready() -> void:
    31:    _load_weapons()
    32:    super()
    33:
    34:
    35:## A default cube flying from [param at] along [param direction].
    36:func spawn_cube(at: Vector2, direction: Vector2, speed := 250.0) -> void:
    37:    var cube := WireCubeScene.instantiate()
    38:    cube.position = at
    39:    cube.direction = direction
    40:    cube.speed = speed
    41:    arena.add_child(cube)
    42:
    43:
    44:## A long weapon swung round [param pivot], from pointing at [param from_angle]
    45:## to [param to_angle], reaching about [param reach] pixels. See Slash.gd for
    46:## which way round it goes.
    47:func spawn_slash(pivot: Vector2, from_angle: float, to_angle: float, reach := 300.0,
    48:        warn_time := 0.7) -> void:
    49:    var slash := SlashScene.instantiate()
    50:    slash.texture = _blades.pick_random()
    51:    slash.position = pivot
    52:    slash.from_angle = from_angle
    53:    slash.to_angle = to_angle
    54:    slash.reach = reach
    55:    slash.warn_time = warn_time
    56:    arena.add_child(slash)
    57:
    58:
    59:## Weapons put in at [param points] one at a time, every [param load_gap]
    60:## seconds, each wearing a keyframe and turning to follow the player. Once the
    61:## last is in, they play back: in the order they came, one flies at the player
    62:## every [param fire_gap] seconds, aimed just before it goes. Returns once the
    63:## last is in.
    64:func spawn_keyframe_volley(points: Array[Vector2], load_gap := 0.3, fire_gap := 0.12,
    65:        speed := 650.0) -> void:
    66:    for i in points.size():
    67:        var weapon := _new_weapon(points[i], _weapons.pick_random())
    68:        weapon.hold_time = (points.size() - 1 - i) * load_gap + VOLLEY_PAUSE + i * fire_gap
    69:        weapon.rattle_time = VOLLEY_RATTLE
    70:        weapon.track_player = true
    71:        weapon.keyframe = true
    72:        weapon.speed = speed
    73:        arena.add_child(weapon)
    74:        await wait(load_gap)
    75:
    76:
    77:## A ring of [param count] weapons closing round the player clockwise, one
    78:## every [param load_gap] seconds, all pointing at where the player stood as it
    79:## began. Once it is closed they rattle together for [param lock] seconds, then
    80:## all fly in at once. Returns once the ring is closed.
    81:func spawn_blade_ring(count := 8, radius := 180.0, load_gap := 0.08, lock := 0.5,
    82:        speed := 450.0) -> void:
    83:    var center := player_position()
    84:    var first := randf() * TAU
    85:    for i in count:
    86:        var at := center + Vector2.from_angle(first + TAU * i / count) * radius
    87:        var weapon := _new_weapon(at, _weapons.pick_random())
    88:        weapon.direction = at.direction_to(center)
    89:        weapon.hold_time = (count - 1 - i) * load_gap + lock
    90:        weapon.rattle_time = lock
    91:        weapon.quiet = i > 0
    92:        weapon.speed = speed
    93:        arena.add_child(weapon)
    94:        await wait(load_gap)
    95:
    96:
    97:## One blade copied across the arena, like Blender's Array modifier, hanging
    98:## at height [param y] for [param hold] seconds and then dropping. The row is
    99:## 20 blades long, with [param gap_size] of them missing from blade
    100:## [param gap_index] (counting from 0 at the left). Blades 0 and 19 sit past
    101:## the walls, so keep the gap within blades 1 to 18.
    102:func spawn_blade_row(y: float, gap_index: int, gap_size := 3, hold := 0.6,
    103:        speed := 220.0) -> void:
    104:    var blade: Texture2D = _blades.pick_random()
    105:    var span := ARENA_HALF_SIZE.x + OVERHANG
    106:    var quiet := false
    107:    for i in int(span * 2 / BLADE_SPACING) + 1:
    108:        if i >= gap_index and i < gap_index + gap_size:
    109:            continue
    110:        var weapon := _new_weapon(Vector2(-span + i * BLADE_SPACING, y), blade)
    111:        weapon.speed = speed
    112:        weapon.hold_time = hold
    113:        weapon.rattle_time = hold
    114:        weapon.quiet = quiet
    115:        arena.add_child(weapon)
    116:        quiet = true
    117:
    118:
    119:## A weapon at [param at], set up but not yet added to the arena.
    120:func _new_weapon(at: Vector2, texture: Texture2D) -> Node:
    121:    var weapon := WeaponScene.instantiate()
    122:    weapon.position = at
    123:    weapon.texture = texture
    124:    return weapon
    125:
    126:
    127:static func _load_weapons() -> void:
    128:    if not _weapons.is_empty():
    129:        return
    130:    for file in ResourceLoader.list_directory(WEAPON_DIR):
    131:        if not file.ends_with(".png"):
    132:            continue
    133:        var texture: Texture2D = load(WEAPON_DIR + file)
    134:        _weapons.append(texture)
    135:        if texture.get_height() >= 41 and texture.get_width() <= 18:
    136:            _blades.append(texture)
    137:
    138:
    139:## A row of vertices spanning the arena that sweeps from [param at] along
    140:## [param direction], with [param gap_size] edges missing from edge
    141:## [param gap_index]. Edges count from the left, or from the top for a row
    142:## sweeping sideways; the end edges reach past the walls, so leave gaps inside.
    143:func spawn_edge_wall(at: Vector2, direction: Vector2, gap_index: int, gap_size := 1,
    144:        speed := 200.0) -> void:
    145:    var wall := EdgeWallScene.instantiate()
    146:    var sideways := direction.x != 0
    147:    wall.position = at
    148:    wall.direction = direction
    149:    wall.speed = speed
    150:    wall.gap_index = gap_index
    151:    wall.gap_size = gap_size
    152:    wall.rotation = PI / 2 if sideways else 0.0
    153:    wall.length = ((ARENA_HALF_SIZE.y if sideways else ARENA_HALF_SIZE.x) + OVERHANG) * 2
    154:    wall.vertex_count = 7 if sideways else 9
    155:    arena.add_child(wall)
    156:
    157:
    158:## A loop cut across the arena: a level line [param offset] pixels below the
    159:## middle, or with [param vertical], an upright line that far to the right.
    160:func spawn_loop_cut(offset: float, vertical := false, warn_time := 0.8) -> void:
    161:    var cut := LoopCutScene.instantiate()
    162:    if vertical:
    163:        cut.position = Vector2(offset, 0)
    164:        cut.size = Vector2(CUT_THICKNESS, (ARENA_HALF_SIZE.y + OVERHANG) * 2)
    165:    else:
    166:        cut.position = Vector2(0, offset)
    167:        cut.size = Vector2((ARENA_HALF_SIZE.x + OVERHANG) * 2, CUT_THICKNESS)
    168:    cut.warn_time = warn_time
    169:    arena.add_child(cut)
    170:
    171:
    172:## [param count] loop cuts at once, evenly spaced, leaving lanes between them.
    173:func spawn_loop_cuts(count: int, vertical := false, warn_time := 0.9) -> void:
    174:    var half := ARENA_HALF_SIZE.x if vertical else ARENA_HALF_SIZE.y
    175:    for i in count:
    176:        spawn_loop_cut(lerpf(-half, half, (i + 1.0) / (count + 1)), vertical, warn_time)
    177:
    178:
    179:## A face extruded out of the [param wall] side of the arena (such as
    180:## [constant Vector2.LEFT]), [param along] pixels from the middle of that wall.
    181:func spawn_extrude(wall: Vector2, along: float, width := 160.0, depth := 300.0) -> void:
    182:    var extrude := ExtrudeScene.instantiate()
    183:    var across := Vector2(wall.y, wall.x).abs()
    184:    extrude.position = wall * ARENA_HALF_SIZE + across * along
    185:    extrude.rotation = (-wall).angle() - PI / 2
    186:    extrude.width = width
    187:    extrude.depth = depth
    188:    arena.add_child(extrude)
    189:
    190:
    191:## Renders [param tile] of a grid of [param tiles] laid over the arena.
    192:func spawn_render_tile(tile: Vector2i, tiles: Vector2i, warn_time := 0.7) -> void:
    193:    var render := RenderTileScene.instantiate()
    194:    var size := ARENA_HALF_SIZE * 2 / Vector2(tiles)
    195:    render.size = size
    196:    render.position = -ARENA_HALF_SIZE + size * (Vector2(tile) + Vector2(0.5, 0.5))
    197:    render.warn_time = warn_time
    198:    arena.add_child(render)
    [runnable_presets]
    
    "Windows Desktop"="Windows Desktop"
    Web="Web"
    
    [preset.0]
    
    name="Windows Desktop"
    platform="Windows Desktop"
    dedicated_server=false
    custom_features=""
    export_filter="all_resources"
    include_filter="*.json,*.ico"
    exclude_filter=""
    export_path="../../../Desktop/BasementDwellers.exe"
    patches=PackedStringArray()
    patch_delta_encoding=false
    patch_delta_compression_level_zstd=19
    patch_delta_min_reduction=0.1
    patch_delta_include_filters="*"
    patch_delta_exclude_filters=""
    encryption_include_filters=""
    encryption_exclude_filters=""
    seed=0
    encrypt_pck=false
    encrypt_directory=false
    script_export_mode=1
    
    [preset.0.options]
    
    custom_template/debug=""
    custom_template/release=""
    debug/export_console_wrapper=1
    binary_format/embed_pck=false
    texture_format/s3tc_bptc=true
    texture_format/etc2_astc=false
    shader_baker/enabled=false
    binary_format/architecture="x86_64"
    codesign/enable=false
    codesign/timestamp=true
    codesign/timestamp_server_url=""
    codesign/digest_algorithm=1
    codesign/description=""
    codesign/custom_options=PackedStringArray()
    application/modify_resources=true
    application/icon="res://BDTempICCON-256.ico"
    application/console_wrapper_icon=""
    application/icon_interpolation=4
    application/file_version=""
    application/product_version=""
    application/company_name=""
    application/product_name=""
    application/file_description=""
    application/copyright=""
    application/trademarks=""
    application/export_angle=0
    application/export_d3d12=0
    application/d3d12_agility_sdk_multiarch=true
    ssh_remote_deploy/enabled=false
    ssh_remote_deploy/host="user@host_ip"
    ssh_remote_deploy/port="22"
    ssh_remote_deploy/extra_args_ssh=""
    ssh_remote_deploy/extra_args_scp=""
    ssh_remote_deploy/run_script="Expand-Archive -LiteralPath '{temp_dir}\\{archive_name}' -DestinationPath '{temp_dir}'
    $action = New-ScheduledTaskAction -Execute '{temp_dir}\\{exe_name}' -Argument '{cmd_args}'
    $trigger = New-ScheduledTaskTrigger -Once -At 00:00
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
    $task = New-ScheduledTask -Action $action -Trigger $trigger -Settings $settings
    Register-ScheduledTask godot_remote_debug -InputObject $task -Force:$true
    Start-ScheduledTask -TaskName godot_remote_debug
    while (Get-ScheduledTask -TaskName godot_remote_debug | ? State -eq running) { Start-Sleep -Milliseconds 100 }
    Unregister-ScheduledTask -TaskName godot_remote_debug -Confirm:$false -ErrorAction:SilentlyContinue"
    ssh_remote_deploy/cleanup_script="Stop-ScheduledTask -TaskName godot_remote_debug -ErrorAction:SilentlyContinue
    Unregister-ScheduledTask -TaskName godot_remote_debug -Confirm:$false -ErrorAction:SilentlyContinue
    Remove-Item -Recurse -Force '{temp_dir}'"
    texture_format/bptc=false
    texture_format/s3tc=true
    texture_format/etc=false
    texture_format/etc2=false
    texture_format/no_bptc_fallbacks=true
    binary_format/64_bits=true
    
    [preset.1]
    
    name="Web"
    platform="Web"
    dedicated_server=false
    custom_features=""
    export_filter="all_resources"
    include_filter="*.json, *.ico"
    exclude_filter="Assets/PracAnim/*, Assets/Krank_sounds/*, Assets/Sound/SFX/EssentialGameAudiopack/*, Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/*, Assets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/*, Assets/Sprites/BarBackground.png, Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Heaven Sings.mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Theme Crystalized .mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Times.mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Power Of Thy YES.mp3, Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Italo Unlimited.mp3, scripts/*"
    export_path="../../../../Playground/belousovd1.github.io/Basement_Dwellers.html"
    patches=PackedStringArray()
    patch_delta_encoding=false
    patch_delta_compression_level_zstd=19
    patch_delta_min_reduction=0.1
    patch_delta_include_filters="*"
    patch_delta_exclude_filters=""
    encryption_include_filters=""
    encryption_exclude_filters=""
    seed=0
    encrypt_pck=false
    encrypt_directory=false
    script_export_mode=1
    
    [preset.1.options]
    
    custom_template/debug=""
    custom_template/release=""
    variant/extensions_support=false
    variant/thread_support=false
    vram_texture_compression/for_desktop=true
    vram_texture_compression/for_mobile=false
    html/export_icon=true
    html/custom_html_shell=""
    html/head_include=""
    html/canvas_resize_policy=2
    html/focus_canvas_on_start=true
    html/experimental_virtual_keyboard=false
    progressive_web_app/enabled=false
    progressive_web_app/ensure_cross_origin_isolation_headers=true
    progressive_web_app/offline_page=""
    progressive_web_app/display=1
    progressive_web_app/orientation=0
    progressive_web_app/icon_144x144=""
    progressive_web_app/icon_180x180=""
    progressive_web_app/icon_512x512=""
    progressive_web_app/background_color=Color(0, 0, 0, 1)
    threads/emscripten_pool_size=8
    threads/godot_pool_size=4
    
    Assets/Sprites/Mike/weapons/weapon_0.png
    Assets/Sprites/Mike/weapons/weapon_0.png.import
    Assets/Sprites/Mike/weapons/weapon_1.png
    Assets/Sprites/Mike/weapons/weapon_1.png.import
    Assets/Sprites/Mike/weapons/weapon_10.png
    Assets/Sprites/Mike/weapons/weapon_10.png.import
    Assets/Sprites/Mike/weapons/weapon_11.png
    Assets/Sprites/Mike/weapons/weapon_11.png.import
    Assets/Sprites/Mike/weapons/weapon_12.png
    Assets/Sprites/Mike/weapons/weapon_12.png.import
    Assets/Sprites/Mike/weapons/weapon_13.png
    Assets/Sprites/Mike/weapons/weapon_13.png.import
    Assets/Sprites/Mike/weapons/weapon_14.png
    Assets/Sprites/Mike/weapons/weapon_14.png.import
    Assets/Sprites/Mike/weapons/weapon_15.png
    Assets/Sprites/Mike/weapons/weapon_15.png.import
    Assets/Sprites/Mike/weapons/weapon_16.png
    Assets/Sprites/Mike/weapons/weapon_16.png.import
    Assets/Sprites/Mike/weapons/weapon_17.png
    Assets/Sprites/Mike/weapons/weapon_17.png.import
    Assets/Sprites/Mike/weapons/weapon_18.png
    Assets/Sprites/Mike/weapons/weapon_18.png.import
    Assets/Sprites/Mike/weapons/weapon_19.png
    Assets/Sprites/Mike/weapons/weapon_19.png.import
    Assets/Sprites/Mike/weapons/weapon_2.png
    Assets/Sprites/Mike/weapons/weapon_2.png.import
    Assets/Sprites/Mike/weapons/weapon_20.png
    Assets/Sprites/Mike/weapons/weapon_20.png.import
    Assets/Sprites/Mike/weapons/weapon_21.png
    Assets/Sprites/Mike/weapons/weapon_21.png.import
    Assets/Sprites/Mike/weapons/weapon_22.png
    Assets/Sprites/Mike/weapons/weapon_22.png.import
    Assets/Sprites/Mike/weapons/weapon_23.png
    Assets/Sprites/Mike/weapons/weapon_23.png.import
    Assets/Sprites/Mike/weapons/weapon_24.png
    Assets/Sprites/Mike/weapons/weapon_24.png.import
    Assets/Sprites/Mike/weapons/weapon_25.png
    Assets/Sprites/Mike/weapons/weapon_25.png.import
    Assets/Sprites/Mike/weapons/weapon_26.png
    Assets/Sprites/Mike/weapons/weapon_26.png.import
    Assets/Sprites/Mike/weapons/weapon_27.png
    Assets/Sprites/Mike/weapons/weapon_27.png.import
    Assets/Sprites/Mike/weapons/weapon_28.png
    Assets/Sprites/Mike/weapons/weapon_28.png.import
    Assets/Sprites/Mike/weapons/weapon_29.png
    Assets/Sprites/Mike/weapons/weapon_29.png.import
    Assets/Sprites/Mike/weapons/weapon_3.png
    Assets/Sprites/Mike/weapons/weapon_3.png.import
    Assets/Sprites/Mike/weapons/weapon_30.png
    Assets/Sprites/Mike/weapons/weapon_30.png.import
    Assets/Sprites/Mike/weapons/weapon_31.png
    Assets/Sprites/Mike/weapons/weapon_31.png.import
    Assets/Sprites/Mike/weapons/weapon_32.png
    Assets/Sprites/Mike/weapons/weapon_32.png.import
    Assets/Sprites/Mike/weapons/weapon_33.png
    Assets/Sprites/Mike/weapons/weapon_33.png.import
    Assets/Sprites/Mike/weapons/weapon_34.png
    Assets/Sprites/Mike/weapons/weapon_34.png.import
    Assets/Sprites/Mike/weapons/weapon_35.png
    Assets/Sprites/Mike/weapons/weapon_35.png.import
    Assets/Sprites/Mike/weapons/weapon_36.png
    Assets/Sprites/Mike/weapons/weapon_36.png.import
    Assets/Sprites/Mike/weapons/weapon_37.png
    Assets/Sprites/Mike/weapons/weapon_37.png.import
    Assets/Sprites/Mike/weapons/weapon_38.png
    Assets/Sprites/Mike/weapons/weapon_38.png.import
    Assets/Sprites/Mike/weapons/weapon_39.png
    Assets/Sprites/Mike/weapons/weapon_39.png.import
    Assets/Sprites/Mike/weapons/weapon_4.png
    Assets/Sprites/Mike/weapons/weapon_4.png.import
    Assets/Sprites/Mike/weapons/weapon_40.png
    Assets/Sprites/Mike/weapons/weapon_40.png.import
    Assets/Sprites/Mike/weapons/weapon_41.png
    Assets/Sprites/Mike/weapons/weapon_41.png.import
    Assets/Sprites/Mike/weapons/weapon_42.png
    Assets/Sprites/Mike/weapons/weapon_42.png.import
    Assets/Sprites/Mike/weapons/weapon_43.png
    Assets/Sprites/Mike/weapons/weapon_43.png.import
    Assets/Sprites/Mike/weapons/weapon_44.png
    Assets/Sprites/Mike/weapons/weapon_44.png.import
    Assets/Sprites/Mike/weapons/weapon_45.png
    Assets/Sprites/Mike/weapons/weapon_45.png.import
    Assets/Sprites/Mike/weapons/weapon_46.png
    Assets/Sprites/Mike/weapons/weapon_46.png.import
    Assets/Sprites/Mike/weapons/weapon_47.png
    Assets/Sprites/Mike/weapons/weapon_47.png.import
    Assets/Sprites/Mike/weapons/weapon_48.png
    Assets/Sprites/Mike/weapons/weapon_48.png.import
    Assets/Sprites/Mike/weapons/weapon_49.png
    Assets/Sprites/Mike/weapons/weapon_49.png.import
    Assets/Sprites/Mike/weapons/weapon_5.png
    Assets/Sprites/Mike/weapons/weapon_5.png.import
    Assets/Sprites/Mike/weapons/weapon_50.png
    Assets/Sprites/Mike/weapons/weapon_50.png.import
    Assets/Sprites/Mike/weapons/weapon_6.png
    Assets/Sprites/Mike/weapons/weapon_6.png.import
    Assets/Sprites/Mike/weapons/weapon_7.png
    Assets/Sprites/Mike/weapons/weapon_7.png.import
    Assets/Sprites/Mike/weapons/weapon_8.png
    Assets/Sprites/Mike/weapons/weapon_8.png.import
    icon.ico
    
    
    ✓ • 817ms

## Activity

    $ rg --no-config --no-heading --with-filename --line-number '^' Src addons scripts Assets/PracAnim Assets/Shaders project.godot export_presets.cfg CLAUDE.md -g '*.gd' -g '*.py' -g '*.gdshader' -g '*.tscn' -g '*.cfg' -g '*.godot' -g '*.md' -g '*.json' -g '*.tres' --max-columns 650
    export_presets.cfg:1:[runnable_presets]
    export_presets.cfg:2:
    export_presets.cfg:3:"Windows Desktop"="Windows Desktop"
    export_presets.cfg:4:Web="Web"
    export_presets.cfg:5:
    export_presets.cfg:6:[preset.0]
    export_presets.cfg:7:
    export_presets.cfg:8:name="Windows Desktop"
    export_presets.cfg:9:platform="Windows Desktop"
    export_presets.cfg:10:dedicated_server=false
    export_presets.cfg:11:custom_features=""
    export_presets.cfg:12:export_filter="all_resources"
    export_presets.cfg:13:include_filter="*.json,*.ico"
    export_presets.cfg:14:exclude_filter=""
    export_presets.cfg:15:export_path="../../../Desktop/BasementDwellers.exe"
    export_presets.cfg:16:patches=PackedStringArray()
    export_presets.cfg:17:patch_delta_encoding=false
    export_presets.cfg:18:patch_delta_compression_level_zstd=19
    export_presets.cfg:19:patch_delta_min_reduction=0.1
    export_presets.cfg:20:patch_delta_include_filters="*"
    export_presets.cfg:21:patch_delta_exclude_filters=""
    export_presets.cfg:22:encryption_include_filters=""
    export_presets.cfg:23:encryption_exclude_filters=""
    export_presets.cfg:24:seed=0
    export_presets.cfg:25:encrypt_pck=false
    export_presets.cfg:26:encrypt_directory=false
    export_presets.cfg:27:script_export_mode=1
    export_presets.cfg:28:
    export_presets.cfg:29:[preset.0.options]
    export_presets.cfg:30:
    export_presets.cfg:31:custom_template/debug=""
    export_presets.cfg:32:custom_template/release=""
    export_presets.cfg:33:debug/export_console_wrapper=1
    export_presets.cfg:34:binary_format/embed_pck=false
    export_presets.cfg:35:texture_format/s3tc_bptc=true
    export_presets.cfg:36:texture_format/etc2_astc=false
    export_presets.cfg:37:shader_baker/enabled=false
    export_presets.cfg:38:binary_format/architecture="x86_64"
    export_presets.cfg:39:codesign/enable=false
    export_presets.cfg:40:codesign/timestamp=true
    export_presets.cfg:41:codesign/timestamp_server_url=""
    export_presets.cfg:42:codesign/digest_algorithm=1
    export_presets.cfg:43:codesign/description=""
    export_presets.cfg:44:codesign/custom_options=PackedStringArray()
    export_presets.cfg:45:application/modify_resources=true
    export_presets.cfg:46:application/icon="res://BDTempICCON-256.ico"
    export_presets.cfg:47:application/console_wrapper_icon=""
    export_presets.cfg:48:application/icon_interpolation=4
    export_presets.cfg:49:application/file_version=""
    export_presets.cfg:50:application/product_version=""
    export_presets.cfg:51:application/company_name=""
    export_presets.cfg:52:application/product_name=""
    export_presets.cfg:53:application/file_description=""
    export_presets.cfg:54:application/copyright=""
    export_presets.cfg:55:application/trademarks=""
    export_presets.cfg:56:application/export_angle=0
    export_presets.cfg:57:application/export_d3d12=0
    export_presets.cfg:58:application/d3d12_agility_sdk_multiarch=true
    export_presets.cfg:59:ssh_remote_deploy/enabled=false
    export_presets.cfg:60:ssh_remote_deploy/host="user@host_ip"
    export_presets.cfg:61:ssh_remote_deploy/port="22"
    export_presets.cfg:62:ssh_remote_deploy/extra_args_ssh=""
    export_presets.cfg:63:ssh_remote_deploy/extra_args_scp=""
    export_presets.cfg:64:ssh_remote_deploy/run_script="Expand-Archive -LiteralPath '{temp_dir}\\{archive_name}' -DestinationPath '{temp_dir}'
    export_presets.cfg:65:$action = New-ScheduledTaskAction -Execute '{temp_dir}\\{exe_name}' -Argument '{cmd_args}'
    export_presets.cfg:66:$trigger = New-ScheduledTaskTrigger -Once -At 00:00
    export_presets.cfg:67:$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
    export_presets.cfg:68:$task = New-ScheduledTask -Action $action -Trigger $trigger -Settings $settings
    export_presets.cfg:69:Register-ScheduledTask godot_remote_debug -InputObject $task -Force:$true
    export_presets.cfg:70:Start-ScheduledTask -TaskName godot_remote_debug
    export_presets.cfg:71:while (Get-ScheduledTask -TaskName godot_remote_debug | ? State -eq running) { Start-Sleep -Milliseconds 100 }
    export_presets.cfg:72:Unregister-ScheduledTask -TaskName godot_remote_debug -Confirm:$false -ErrorAction:SilentlyContinue"
    export_presets.cfg:73:ssh_remote_deploy/cleanup_script="Stop-ScheduledTask -TaskName godot_remote_debug -ErrorAction:SilentlyContinue
    export_presets.cfg:74:Unregister-ScheduledTask -TaskName godot_remote_debug -Confirm:$false -ErrorAction:SilentlyContinue
    export_presets.cfg:75:Remove-Item -Recurse -Force '{temp_dir}'"
    export_presets.cfg:76:texture_format/bptc=false
    export_presets.cfg:77:texture_format/s3tc=true
    export_presets.cfg:78:texture_format/etc=false
    export_presets.cfg:79:texture_format/etc2=false
    export_presets.cfg:80:texture_format/no_bptc_fallbacks=true
    export_presets.cfg:81:binary_format/64_bits=true
    export_presets.cfg:82:
    export_presets.cfg:83:[preset.1]
    export_presets.cfg:84:
    export_presets.cfg:85:name="Web"
    export_presets.cfg:86:platform="Web"
    export_presets.cfg:87:dedicated_server=false
    export_presets.cfg:88:custom_features=""
    export_presets.cfg:89:export_filter="all_resources"
    export_presets.cfg:90:include_filter="*.json, *.ico"
    export_presets.cfg:91:[Omitted long matching line]
    export_presets.cfg:92:export_path="../../../../Playground/belousovd1.github.io/Basement_Dwellers.html"
    export_presets.cfg:93:patches=PackedStringArray()
    export_presets.cfg:94:patch_delta_encoding=false
    export_presets.cfg:95:patch_delta_compression_level_zstd=19
    export_presets.cfg:96:patch_delta_min_reduction=0.1
    export_presets.cfg:97:patch_delta_include_filters="*"
    export_presets.cfg:98:patch_delta_exclude_filters=""
    export_presets.cfg:99:encryption_include_filters=""
    export_presets.cfg:100:encryption_exclude_filters=""
    export_presets.cfg:101:seed=0
    export_presets.cfg:102:encrypt_pck=false
    export_presets.cfg:103:encrypt_directory=false
    export_presets.cfg:104:script_export_mode=1
    export_presets.cfg:105:
    export_presets.cfg:106:[preset.1.options]
    export_presets.cfg:107:
    export_presets.cfg:108:custom_template/debug=""
    export_presets.cfg:109:custom_template/release=""
    export_presets.cfg:110:variant/extensions_support=false
    export_presets.cfg:111:variant/thread_support=false
    export_presets.cfg:112:vram_texture_compression/for_desktop=true
    export_presets.cfg:113:vram_texture_compression/for_mobile=false
    export_presets.cfg:114:html/export_icon=true
    export_presets.cfg:115:html/custom_html_shell=""
    export_presets.cfg:116:html/head_include=""
    export_presets.cfg:117:html/canvas_resize_policy=2
    export_presets.cfg:118:html/focus_canvas_on_start=true
    export_presets.cfg:119:html/experimental_virtual_keyboard=false
    export_presets.cfg:120:progressive_web_app/enabled=false
    export_presets.cfg:121:progressive_web_app/ensure_cross_origin_isolation_headers=true
    export_presets.cfg:122:progressive_web_app/offline_page=""
    export_presets.cfg:123:progressive_web_app/display=1
    export_presets.cfg:124:progressive_web_app/orientation=0
    export_presets.cfg:125:progressive_web_app/icon_144x144=""
    export_presets.cfg:126:progressive_web_app/icon_180x180=""
    export_presets.cfg:127:progressive_web_app/icon_512x512=""
    export_presets.cfg:128:progressive_web_app/background_color=Color(0, 0, 0, 1)
    export_presets.cfg:129:threads/emscripten_pool_size=8
    export_presets.cfg:130:threads/godot_pool_size=4
    CLAUDE.md:1:# CLAUDE.md
    CLAUDE.md:2:
    CLAUDE.md:3:This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.
    CLAUDE.md:4:
    CLAUDE.md:5:## Project
    CLAUDE.md:6:
    CLAUDE.md:7:BasementDwellers is a small Godot game made for friends: bullet-hell style boss fights (Mitch, Gabe, Mike, Rafi and finally Alex, three stages each) framed by typewriter-text cutscenes and dialogue. All game code is GDScript under `Src/`. There is no test suite, linter, or build script. You run and export the game through the Godot editor, or launch it from VS Code with the `godot-tools` launch config in `.vscode/launch.json`.
    CLAUDE.md:8:
    CLAUDE.md:9:## Engine version and checking changes
    CLAUDE.md:10:
    CLAUDE.md:11:- The project targets **Godot 4.7** (editor path in `.vscode/settings.json`). It was ported from Godot 3 on the `godot4-port` branch, so write Godot 4 GDScript only: `@onready`, `await`, `Callable`, `instantiate()`, `change_scene_to_file()`.
    CLAUDE.md:12:- Godot 3 habits that broke during the port and still matter:
    CLAUDE.md:13:  - `String.right(n)` now returns the last `n` characters. Use `substr(n)` for "from position n".
    CLAUDE.md:14:  - Godot 4 refuses `add_child` while the tree is adding or removing nodes. Connect `tree_exiting`-style signals with `CONNECT_DEFERRED` if the handler spawns nodes.
    CLAUDE.md:15:  - Camera2D has no `clear_current()`. `OnHitCamera` is `enabled = false` and gets toggled on for hits.
    CLAUDE.md:16:  - `AnimationPlayer.stop()` resets the animation visually. Use `pause()` to freeze one where it is.
    CLAUDE.md:17:- Collision detection is one-way in Godot 4: a node only detects layers in its *own* mask. Godot 3 also matched when the *other* node's mask covered this node's layer, and the original scenes rely on that.
    CLAUDE.md:18:  - `Player/ProjectileDetector` mask is 5 (layer 1 + "Projectiles").
    CLAUDE.md:19:  - The `Player` body mask is 15, which includes the BattleSquare walls on layer 4 (value 8).
    CLAUDE.md:20:  - A new projectile must sit on a layer in the detector's mask and expose a `damage` property.
    CLAUDE.md:21:- Fonts in Godot 4 carry no size. Fonts are `FontVariation` resources wrapping the `.ttf`, and each Control sets `theme_override_font_sizes/*`. The GodotTIE intro text uses the plugin's `FONT_SIZE` export.
    CLAUDE.md:22:- The project-wide texture filter is Nearest (pixel art). Nodes that should be smoothed set `texture_filter = 2` (Linear). Shader samplers set filter and repeat hints on the uniform, e.g. `repeat_enable` for the scrolling fire noise.
    CLAUDE.md:23:- Godot 3 → 4 differences that changed visuals, in case more turn up:
    CLAUDE.md:24:  - **Animation tracks:** a *continuous* value track applies its first key's value even before that key's time; Godot 3 left the property alone until then. Don't animate one property with two tracks. Use one track, with transition 0 (constant) on keys that should hold.
    CLAUDE.md:25:  - **Shader screen coordinates:** `SCREEN_UV` starts at the top-left in Godot 4 and at the bottom-left in Godot 3. The summon shockwave's `center` is in Godot 4 coordinates.
    CLAUDE.md:26:  - **Shader texture sampling:** samplers have no import flags any more. Particle shaders repeat by default, so give `uniform sampler2D` explicit `repeat_disable`/`filter_*` hints.
    CLAUDE.md:27:- The black combat background comes from `default_clear_color`. Main's background ColorRect runs the shockwave shader, which samples the screen.
    CLAUDE.md:28:- Most `.tscn` files are still in the old text format (numeric `id=` values). Godot rewrites a file in the new format when you save it in the editor; both formats load fine.
    CLAUDE.md:29:- When writing a `.tscn` by hand, a node-typed export (such as a boss's `mouth`) needs `node_paths=PackedStringArray("mouth")` in the node's header. Without it the `NodePath` is silently dropped.
    CLAUDE.md:30:- Running `--import` from the command line can rewrite hundreds of `.import` files with LF line endings and no other change. Restore those with `git checkout` rather than committing them.
    CLAUDE.md:31:- `.godot/` (Godot 4 cache) and `.import/` (old Godot 3 cache) are gitignored.
    CLAUDE.md:32:- Audio uses the Music and SFX buses (`Assets/Sound/default_bus_layout.tres`); every AudioStreamPlayer belongs on one of them. The `Settings` autoload (`Src/Settings.gd`) applies the saved volumes at startup, and the options menu edits them.
    CLAUDE.md:33:  - The volumes are saved in `user://settings.cfg`.
    CLAUDE.md:34:  - Volumes are linear, 0 to 1.
    CLAUDE.md:35:- There are no automated tests. To check changes headlessly, use the console binary: `Godot_v4.7.2-stable_win64_console.exe --headless --path . <scene.tscn> --quit-after <frames>` runs a scene and prints script errors. Run `--headless --import` first after adding a `class_name`, so it is registered. Scripts run with `-s` don't get autoloads, so code that uses `Settings` has to be tested from a scene.
    CLAUDE.md:36:- Driving the fight end to end needs a throwaway `extends SceneTree` script run with `-s` and `--fixed-fps 60`, which makes runs deterministic. Inject `ui_accept` from a `process_frame` handler with `Input.parse_input_event` followed by `Input.flush_buffered_events()`. That is how real input arrives, at the start of a frame, and it reaches both polling code and `_unhandled_input`.
    CLAUDE.md:37:- `Assets/PracAnim/ShaderTester.tscn` references a missing `boyz.png`. This was already broken in Godot 3, and the scene is scratch.
    CLAUDE.md:38:
    CLAUDE.md:39:## Scene flow
    CLAUDE.md:40:
    CLAUDE.md:41:`Src/CutScenes/Intro.tscn` (main scene) → `Src/Interface/Menus/MainMenu.tscn` → `Src/CutScenes/IntroMitch.tscn` → `Src/Interface/Main.tscn` (Mitch's fight) → `Src/CutScenes/IntroGabe.tscn` → `Src/Interface/GabeFight.tscn` → `Src/CutScenes/IntroMike.tscn` → `Src/Interface/MikeFight.tscn` → `Src/CutScenes/IntroRafi.tscn` → `Src/Interface/RafiFight.tscn` → `Src/CutScenes/IntroAlex.tscn` → `Src/Interface/AlexFight.tscn` → `Src/Interface/Menus/TheEnd.tscn` after Alex's third stage.
    CLAUDE.md:42:
    CLAUDE.md:43:- The main menu's Load button opens `Src/Interface/Menus/BossSelect.tscn`, which starts at a boss's entrance instead of at Mitch. The story carries on from there as usual. A new boss needs a line in `BossSelect.gd`'s `BOSSES` table to show up there.
    CLAUDE.md:44:  - It only lists Mitch and the bosses the player has reached. When a boss dies, `Main._boss_dies()` unlocks its `next_scene` through the `Progress` autoload (`Src/Progress.gd`), saved in `user://progress.cfg`. Delete that file to lock them all again.
    CLAUDE.md:45:- Each boss's `next_scene` export says where to go once it dies.
    CLAUDE.md:46:- Dying in a fight goes to `DeathMenu.tscn`. Its Restart button returns to that same fight: every fight stores its own path in the static `DeathMenu.fight_scene` when it starts.
    CLAUDE.md:47:
    CLAUDE.md:48:Scenes switch with `get_tree().change_scene_to_file(...)` and hard-coded `res://` paths. Moving or renaming a scene file means updating those string literals.
    CLAUDE.md:49:
    CLAUDE.md:50:## Boss fight architecture
    CLAUDE.md:51:
    CLAUDE.md:52:`Src/Interface/Main.gd` runs a fight against any `Boss` as a few coroutines. `Main.tscn` sets its `boss_scene` export to Mitch; `MikeFight.tscn`, `GabeFight.tscn`, `RafiFight.tscn` and `AlexFight.tscn` inherit `Main.tscn` and swap in the other bosses. Main adds the boss behind the arena when the fight starts.
    CLAUDE.md:53:
    CLAUDE.md:54:`Src/Actors/Boss.gd` (`class_name Boss`) owns the boss's health, banter and active stage. Everything boss-specific is an export on the boss's scene (`Mitch.tscn`, `Mike.tscn`, `Gabe.tscn`, `Rafi.tscn`, `Alex.tscn`):
    CLAUDE.md:55:- `stages`, plus `stage_end_dialogues` and `stage_music`, one entry per stage. A null music entry keeps the previous stage's music playing. An `AudioStreamSynchronized` entry (such as `Gabe/GabeTheme.tres`) is a set of layers of one piece played in sync: Main starts it on its first layer and, as the fight starts, crossfades it into its last (`EVOLVE_DELAY`, `EVOLVE_SECONDS`), on a copy so the shared resource stays as it is.
    CLAUDE.md:56:- `fight_*` and `dialogue_*` placement: where the boss stands while attacking, and while talking between stages.
    CLAUDE.md:57:- `banter`, and the `mouth` node and offset that speech bubbles point at.
    CLAUDE.md:58:- `death_texture`, `death_offset` and `death_scale` for the pixel-shatter death effect.
    CLAUDE.md:59:
    CLAUDE.md:60:A boss scene also needs an `AnimationPlayer` with `idle` and `hit` animations, and a `DeathSound` player.
    CLAUDE.md:61:
    CLAUDE.md:62:1. **Stages.** `boss.start_stage(index)` instances that stage as the boss's child, resets the boss's health and forwards the stage's `attacks_finished` signal. Every stage extends `Src/Actors/BossStage.gd` (`class_name BossStage`):
    CLAUDE.md:63:   - `start()` is the opening and `resume()` is one round of attacks. Both are linear coroutines that use `await wait(seconds)` and end with `attacks_finished.emit()`.
    CLAUDE.md:64:   - Use `wait()`, not `get_tree().create_timer()`. Its Timer is a child of the stage, so a freed stage drops the sequence cleanly.
    CLAUDE.md:65:   - Mitch's stages extend `MitchStage`, which has `spawn_boomerang`, `spawn_boomerang_row`, `spawn_boomerang_sweep` and `spawn_kidney_stone`. Projectiles are configured before `add_child` and live in Mitch's coordinate space, because the stage is his child. The exception is his kidney stones (`Mitch/Attacks/KidneyStone.gd`), drawn in pixel art like the other bosses' attacks: they are top-level and placed in arena space, so they don't get his 1.8x scale. A shadow grows where one will land as it falls; it sits there briefly after landing, and the ones in the second half of stage 2 shatter into `KidneyShard`s.
    CLAUDE.md:66:   - Mike's, Gabe's and Alex's stages extend `MikeStage`, `GabeStage` and `AlexStage`, which share `Src/Actors/ArenaStage.gd`. They spawn into `arena`, a top-level node at the arena's centre, so positions are in arena space (the inner walls are `ARENA_HALF_SIZE` away) and stay put when the boss moves.
    CLAUDE.md:67:   - Rafi's fight is a placeholder until he has a theme: his stage 1 extends `MikeStage` and his stages 2 and 3 extend `GabeStage`, reusing their attacks.
    CLAUDE.md:68:   - Alex's rounds keep time: `AlexStage.beats(n)` waits n beats at its `BPM`.
    CLAUDE.md:69:   - Mike's stage 1 uses the medieval weapons in `Assets/Sprites/Mike/weapons/`, redrawn in the game's black and white by `Assets/Shaders/Monochrome.gdshader` (`Monochrome.tres`): a white outline round the silhouette, with grey and black inside. `MikeStage` loads every PNG in that folder, so adding or removing a sprite needs no code change. The long narrow ones are used for slashes and the falling rows.
    CLAUDE.md:70:     - `Mike/Attacks/Weapon.gd` flies head first, and can hang first: tracking the player, rattling as a warning, wearing a Blender keyframe.
    CLAUDE.md:71:     - `Mike/Attacks/Slash.gd` swings one round a pivot after a dashed outline of the sector it will sweep. Its hitbox is the slice swept since the last physics frame, so the fast swing can't skip over the player.
    CLAUDE.md:72:     - The round avoids the thrown weapons and crossfire the other bosses use. It has a keyframe volley (weapons load on a slow beat, then play back as a rapid stream, each re-aimed), slashes, rings that close round the player and fire all at once, and rows of one blade arrayed across the arena.
    CLAUDE.md:73:[Omitted long matching line]
    CLAUDE.md:74:2. **Player's turn.** `Main._player_turn()` hides the `"defense"` group and calls `stage.on_player_turn_started()`. It then spawns `AttackBar` and awaits its `struck(damage)` signal, awaits `boss.play_hit()`, and applies the damage.
    CLAUDE.md:75:   - `AttackBar.gd` draws the bar itself in pixel art and rates the hit. Its sweep (`PERIOD`, `FAST_PERIOD`) and damage bands (`BANDS`) are constants at the top; the damage falls linearly from 100 in the middle to 0 at the ends. The indicator starts at the right-hand end, so there is no free hit when the bar appears.
    CLAUDE.md:76:   - Each boss's `hit` animation drives its `Hit` node (`Src/objects/HitSpark.gd`) through frames 2 to 15, which draw the strike in white pixels: a ring with a slice through it, then a thick zigzag lightning bolt along the slice that flickers once, thins and throws off a few sparks. Its per-frame tables are at the top of the script. Mitch's is scaled to undo his 1.8x, so its pixels match the others'. The other bosses blink during the hit.
    CLAUDE.md:77:3. **After the turn.** If the boss survives, Main calls `stage.on_player_turn_ended(health)` and then `stage.resume()`. At 50 health or less, both final stages get harder:
    CLAUDE.md:78:   - Mitch's stage 3 pauses Malocchio's laser during the turn and restarts it afterwards, switching to rapid fire.
    CLAUDE.md:79:   - Mike's stage 3 hides the 3D cursor during the turn. After it, cubes come more often and three tiles render at a time instead of two.
    CLAUDE.md:80:[Omitted long matching line]
    CLAUDE.md:81:   - Rafi's and Alex's stage 3 do the same with their tyres and records.
    CLAUDE.md:82:4. **Power-up.** `Boss.on_stage_beaten()` calls `power_up()` once the second-to-last stage is beaten, so the boss shows its final look in that dialogue. Mitch switches to `stage3_idle`. Mike gets Blender's orange selection outline (`Assets/Shaders/SelectionOutline.gdshader`). Gabe turns menacing: JoJo's purple ゴゴゴ start popping up around him (`Gabe/Menacing.gd`). Rafi gets a red outline, from the same shader as Mike's. Alex's encore sets off confetti around him (`Alex/Confetti.gd`).
    CLAUDE.md:83:5. **Stage beaten.** `_end_stage()` plays the boss's dialogue for the stage. Then `_next_stage()` runs the curtain transition and the next stage. After the last stage, `_boss_dies()` awaits `boss.die()` (the last hit and the pixel shatter) and changes to `next_scene`.
    CLAUDE.md:84:
    CLAUDE.md:85:**Node groups:**
    CLAUDE.md:86:- `"defense"` (Player, BattleSquare): hidden and shown with the built-in `hide`/`show` around the player's turn.
    CLAUDE.md:87:- `"environment"`: freed when the player dies.
    CLAUDE.md:88:- `"player"`: lets Malocchio find the player without node paths.
    CLAUDE.md:89:
    CLAUDE.md:90:**Damage:** `Player.take_hit(damage)` is the only way to hurt the player. It respects the invincibility timer, and a hidden player (during their turn and the dialogue between stages) can't be hit.
    CLAUDE.md:91:- Projectiles extend `Src/objects/Projectile.gd` (`class_name Projectile`, with a `damage` export) and sit on the "Projectiles" layer, which `ProjectileDetector` watches.
    CLAUDE.md:92:- Malocchio's laser calls `take_hit` on whatever its RayCast2D touches.
    CLAUDE.md:93:- The player emits `hit(health)`, which Main uses for camera shake and the HUD, and `died`.
    CLAUDE.md:94:
    CLAUDE.md:95:## Dialogue and cutscenes
    CLAUDE.md:96:
    CLAUDE.md:97:- **Dialogue:** `Src/Interface/DialogueBox.tscn` (`class_name DialogueBox` on the root). Set `dialogue_path`, `add_child` it, and `await dialogue.finished`. It frees itself afterwards. The JSON is an array of `{"name", "image", "text", "time"}` entries:
    CLAUDE.md:98:  - `text` may contain BBCode, including the custom `[rage]` effect (`Src/Interface/RageEffect.gd`, installed on the box's text): letters slam in big and white-hot, then shake and flicker. Its parameters are documented at the top of the script;
    CLAUDE.md:99:  - `time` is the per-letter delay in seconds, stored as a string;
    CLAUDE.md:100:  - `image` is unused.
    CLAUDE.md:101:  - `event` is optional. The box emits `line_event(event)` as that line starts, so a scene can react to it (Gabe's intro starts its music on "VIDEO GAME DUNKEY!!"). In the dialogue between stages, a `music` event starts the next stage's music on that line instead of when the stage begins (Gabe's "I SUMMON" before Gerald).
    CLAUDE.md:102:
    CLAUDE.md:103:  `ui_accept` finishes the current line, or advances to the next one.
    CLAUDE.md:104:- Each boss's dialogue lives in `Src/CutScenes/dialogues/<Boss>/`.
    CLAUDE.md:105:- **Mid-fight banter:** `boss.say(line)` shows a `Src/Interface/SpeechBubble.tscn` at the boss's `mouth`.
    CLAUDE.md:106:  - The bubble is top-level and follows the mouth in whole pixels. Its text is wrapped by hand, so the bubble's size is known before it is drawn.
    CLAUDE.md:107:  - While the boss is attacking, `start_talking()` picks a line from the exported `banter` array every `banter_interval` seconds. Main calls `stop_talking()` when the player's turn starts.
    CLAUDE.md:108:  - Mike's and Gabe's stages shout lines with `call_out(line)`, which uses `say(line, true)` to replace whatever bubble is already up.
    CLAUDE.md:109:- **Intro crawl:** `Intro.gd` feeds its `PAGES` table to the bundled `addons/GodotTIE` text engine, and awaits `buff_end` after each page.
    CLAUDE.md:110:- **Mitch's entrance:** `IntroMitch.tscn` is animation-driven. The `MitchEnter` animation calls `_start_dialogue()` at its end.
    CLAUDE.md:111:- **Mike's entrance:** `IntroMike.gd` tweens Mike down from above the screen to where he is placed in `IntroMike.tscn`, then starts the dialogue. Accept skips the descent.
    CLAUDE.md:112:[Omitted long matching line]
    CLAUDE.md:113:- **Alex's entrance:** `IntroAlex.gd` switches a spotlight on in the dark and fades Alex in under it, then starts the dialogue. Accept skips to the dialogue.
    CLAUDE.md:114:- **Rafi's entrance:** `IntroRafi.gd` fades Rafi in out of the dark, then starts the dialogue. Accept skips the fade.
    CLAUDE.md:115:- **Gabe's lines:** he quotes videogamedunkey a lot. The quotes in his dialogue and banter come from Dunkey's catchphrases as listed on All The Tropes, and are shown in orange.
    CLAUDE.md:116:
    CLAUDE.md:117:## Misc
    CLAUDE.md:118:
    CLAUDE.md:119:- `export_presets.cfg` defines Windows Desktop and HTML5 exports. The HTML5 export goes into the author's GitHub Pages repo, using a relative path outside this repo.
    CLAUDE.md:120:- `Assets/PracAnim/` and `scripts/ReflectCurve.py` are scratch or experimental files, not part of the game.
    CLAUDE.md:121:- `Assets/Sprites/Mike/mike.png` is the Mike layer of `mike-boss.ase`, exported at full canvas size (96×128). To re-export it, hide the Gabe layer and export the canvas. The Mike layer is set to 75 opacity in the `.ase`, so set it back to full first.
    CLAUDE.md:122:- `Assets/Sprites/Alex/alex.png` is generated by `scripts/alex_sprite.py`: cap, round glasses, hoodie, shorts and a white electric guitar. It and `rafi_sprite.py` share their shape-and-outline code in `scripts/pixel_figure.py`.
    CLAUDE.md:123:- `Assets/Sprites/Rafi/rafi.png` is generated by `scripts/rafi_sprite.py`, which draws him whole from shapes and detail pixels: arms crossed, quiff, round glasses, short beard. Rerun it after changing the drawing, and keep `Rafi.tscn`'s offsets in step if the figure moves.
    CLAUDE.md:124:[Omitted long matching line]
    CLAUDE.md:125:[Omitted long matching line]
    project.godot:1:; Engine configuration file.
    project.godot:2:; It's best edited using the editor UI and not directly,
    project.godot:3:; since the parameters that go here are not all obvious.
    project.godot:4:;
    project.godot:5:; Format:
    project.godot:6:;   [section] ; section goes between []
    project.godot:7:;   param=value ; assign values to parameters
    project.godot:8:
    project.godot:9:config_version=5
    project.godot:10:
    project.godot:11:[application]
    project.godot:12:
    project.godot:13:config/name="BasementDwellers"
    project.godot:14:run/main_scene="res://Src/CutScenes/Intro.tscn"
    project.godot:15:config/features=PackedStringArray("4.7")
    project.godot:16:config/icon="res://icon.png"
    project.godot:17:config/windows_native_icon="res://BDTempICCON-256.ico"
    project.godot:18:
    project.godot:19:[audio]
    project.godot:20:
    project.godot:21:buses/default_bus_layout="res://Assets/Sound/default_bus_layout.tres"
    project.godot:22:
    project.godot:23:[autoload]
    project.godot:24:
    project.godot:25:Settings="*res://Src/Settings.gd"
    project.godot:26:Progress="*res://Src/Progress.gd"
    project.godot:27:
    project.godot:28:[display]
    project.godot:29:
    project.godot:30:window/size/viewport_width=1920
    project.godot:31:window/size/viewport_height=1080
    project.godot:32:window/size/mode=3
    project.godot:33:window/size/window_width_override=960
    project.godot:34:window/size/window_height_override=540
    project.godot:35:window/stretch/mode="viewport"
    project.godot:36:
    project.godot:37:[editor_plugins]
    project.godot:38:
    project.godot:39:enabled=PackedStringArray("res://addons/GodotTIE/plugin.cfg")
    project.godot:40:
    project.godot:41:[input]
    project.godot:42:
    project.godot:43:left={
    project.godot:44:"deadzone": 0.5,
    project.godot:45:"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":65,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    project.godot:46:]
    project.godot:47:}
    project.godot:48:right={
    project.godot:49:"deadzone": 0.5,
    project.godot:50:"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":68,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    project.godot:51:]
    project.godot:52:}
    project.godot:53:up={
    project.godot:54:"deadzone": 0.5,
    project.godot:55:"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":87,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    project.godot:56:]
    project.godot:57:}
    project.godot:58:down={
    project.godot:59:"deadzone": 0.5,
    project.godot:60:"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":83,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    project.godot:61:]
    project.godot:62:}
    project.godot:63:dialogue_next={
    project.godot:64:"deadzone": 0.5,
    project.godot:65:"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":4194309,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    project.godot:66:, Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":32,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    project.godot:67:]
    project.godot:68:}
    project.godot:69:continue_dialogue={
    project.godot:70:"deadzone": 0.5,
    project.godot:71:"events": [Object(InputEventKey,"resource_local_to_scene":false,"resource_name":"","device":0,"window_id":0,"alt_pressed":false,"shift_pressed":false,"ctrl_pressed":false,"meta_pressed":false,"pressed":false,"keycode":32,"physical_keycode":0,"key_label":0,"unicode":0,"location":0,"echo":false,"script":null)
    project.godot:72:]
    project.godot:73:}
    project.godot:74:
    project.godot:75:[layer_names]
    project.godot:76:
    project.godot:77:2d_physics/layer_1="Player"
    project.godot:78:2d_physics/layer_2="Box"
    project.godot:79:2d_physics/layer_3="Projectiles"
    project.godot:80:
    project.godot:81:[rendering]
    project.godot:82:
    project.godot:83:textures/canvas_textures/default_texture_filter=0
    project.godot:84:environment/defaults/default_clear_color=Color(0, 0, 0, 1)
    project.godot:85:2d/snap/snap_2d_transforms_to_pixel=true
    project.godot:86:environment/defaults/default_environment="res://default_env.tres"
    scripts\ReflectCurve.py:1:import random
    scripts\ReflectCurve.py:2:random.seed(124332)
    scripts\ReflectCurve.py:3:def quickselect(L, left=0, right=None):
    scripts\ReflectCurve.py:4:    # Initialize right
    scripts\ReflectCurve.py:5:    if right is None: right = len(L)
    scripts\ReflectCurve.py:6:
    scripts\ReflectCurve.py:7:    # Partition into left and right sublists
    scripts\ReflectCurve.py:8:    pivot = right - 1
    scripts\ReflectCurve.py:9:    i, j = left, pivot-1
    scripts\ReflectCurve.py:10:
    scripts\ReflectCurve.py:11:    while i<j:
    scripts\ReflectCurve.py:12:        while L[i] < L[pivot]: i += 1
    scripts\ReflectCurve.py:13:        while L[j] >= L[pivot] and i<j: j -= 1
    scripts\ReflectCurve.py:14:        if L[i] > L[j]: L[i], L[j] = L[j], L[i]
    scripts\ReflectCurve.py:15:
    scripts\ReflectCurve.py:16:    if L[i] >= L[pivot]:
    scripts\ReflectCurve.py:17:        L[i], L[pivot] = L[pivot], L[i]
    scripts\ReflectCurve.py:18:        pivot = i
    scripts\ReflectCurve.py:19:
    scripts\ReflectCurve.py:20:    # Base case: we've found the median
    scripts\ReflectCurve.py:21:    if pivot == len(L) // 2: return L[pivot]
    scripts\ReflectCurve.py:22:
    scripts\ReflectCurve.py:23:    # Recursively call on sublist which contains median
    scripts\ReflectCurve.py:24:    elif
    ... command output truncated for persistence ...
    Src\Actors\Gabe\Attacks\Gerald.gd:111:const BURNOUT_TIME := 0.75
    Src\Actors\Gabe\Attacks\Gerald.gd:112:const DRIFT_SPEED := 950.0
    Src\Actors\Gabe\Attacks\Gerald.gd:113:const DRIFT_MIN_DISTANCE := 380.0
    Src\Actors\Gabe\Attacks\Gerald.gd:114:const DRIFT_BEND := 0.55
    Src\Actors\Gabe\Attacks\Gerald.gd:115:const SMOKE := Color(0.75, 0.75, 0.8)
    Src\Actors\Gabe\Attacks\Gerald.gd:116:const SKID := Color(0.25, 0.25, 0.3)
    Src\Actors\Gabe\Attacks\Gerald.gd:117:const TRACK := Color("ff9a2a")
    Src\Actors\Gabe\Attacks\Gerald.gd:118:const SKID_LIFE := 2.0
    Src\Actors\Gabe\Attacks\Gerald.gd:119:
    Src\Actors\Gabe\Attacks\Gerald.gd:120:## How fast he drives while chasing, and how quickly he can change direction.
    Src\Actors\Gabe\Attacks\Gerald.gd:121:@export var speed := 380.0
    Src\Actors\Gabe\Attacks\Gerald.gd:122:@export var grip := 560.0
    Src\Actors\Gabe\Attacks\Gerald.gd:123:## Seconds of chasing between charges.
    Src\Actors\Gabe\Attacks\Gerald.gd:124:@export var charge_every := 2.2
    Src\Actors\Gabe\Attacks\Gerald.gd:125:## Where he can drive, in his parent's coordinates: the whole screen.
    Src\Actors\Gabe\Attacks\Gerald.gd:126:@export var bounds := Rect2(-960, -800, 1920, 1080)
    Src\Actors\Gabe\Attacks\Gerald.gd:127:## How many screen pixels each of his art pixels covers, as a multiple of
    Src\Actors\Gabe\Attacks\Gerald.gd:128:## [constant PixelArt.SIZE].
    Src\Actors\Gabe\Attacks\Gerald.gd:129:@export var art_scale := 2.0
    Src\Actors\Gabe\Attacks\Gerald.gd:130:
    Src\Actors\Gabe\Attacks\Gerald.gd:131:var _state := State.SUMMON
    Src\Actors\Gabe\Attacks\Gerald.gd:132:var _velocity := Vector2.ZERO
    Src\Actors\Gabe\Attacks\Gerald.gd:133:var _facing := 1
    Src\Actors\Gabe\Attacks\Gerald.gd:134:var _clock := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:135:var _time := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:136:var _turning := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:137:var _wheel_turn := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:138:var _charge_direction := Vector2.ZERO
    Src\Actors\Gabe\Attacks\Gerald.gd:139:var _cruise_to := Vector2.ZERO
    Src\Actors\Gabe\Attacks\Gerald.gd:140:var _puffs: Array[Dictionary] = []
    Src\Actors\Gabe\Attacks\Gerald.gd:141:var _roared := false
    Src\Actors\Gabe\Attacks\Gerald.gd:142:var _drift_next := false
    Src\Actors\Gabe\Attacks\Gerald.gd:143:var _follow_ups := 0
    Src\Actors\Gabe\Attacks\Gerald.gd:144:var _drift_pending := false
    Src\Actors\Gabe\Attacks\Gerald.gd:145:var _drift_center := Vector2.ZERO
    Src\Actors\Gabe\Attacks\Gerald.gd:146:var _drift_radius := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:147:var _drift_from := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:148:var _drift_sweep := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:149:var _drift_time := 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:150:var _skids: Array[Dictionary] = []
    Src\Actors\Gabe\Attacks\Gerald.gd:151:
    Src\Actors\Gabe\Attacks\Gerald.gd:152:@onready var _hitbox: CollisionShape2D = $CollisionShape2D
    Src\Actors\Gabe\Attacks\Gerald.gd:153:@onready var _honk: AudioStreamPlayer = $Honk
    Src\Actors\Gabe\Attacks\Gerald.gd:154:@onready var _summon_sound: AudioStreamPlayer = $SummonSound
    Src\Actors\Gabe\Attacks\Gerald.gd:155:@onready var _roar: AudioStreamPlayer = $Roar
    Src\Actors\Gabe\Attacks\Gerald.gd:156:@onready var _screech: AudioStreamPlayer = $Screech
    Src\Actors\Gabe\Attacks\Gerald.gd:157:
    Src\Actors\Gabe\Attacks\Gerald.gd:158:
    Src\Actors\Gabe\Attacks\Gerald.gd:159:func _ready() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:160:    scale = Vector2.ONE * art_scale
    Src\Actors\Gabe\Attacks\Gerald.gd:161:    _hitbox.disabled = true
    Src\Actors\Gabe\Attacks\Gerald.gd:162:    _summon_sound.play()
    Src\Actors\Gabe\Attacks\Gerald.gd:163:
    Src\Actors\Gabe\Attacks\Gerald.gd:164:
    Src\Actors\Gabe\Attacks\Gerald.gd:165:## Drives off the nearest side of the screen and frees himself, for when the
    Src\Actors\Gabe\Attacks\Gerald.gd:166:## player takes their turn.
    Src\Actors\Gabe\Attacks\Gerald.gd:167:func leave() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:168:    _hitbox.disabled = true
    Src\Actors\Gabe\Attacks\Gerald.gd:169:    _switch(State.LEAVE)
    Src\Actors\Gabe\Attacks\Gerald.gd:170:
    Src\Actors\Gabe\Attacks\Gerald.gd:171:
    Src\Actors\Gabe\Attacks\Gerald.gd:172:func _process(delta: float) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:173:    _time += delta
    Src\Actors\Gabe\Attacks\Gerald.gd:174:    _clock += delta
    Src\Actors\Gabe\Attacks\Gerald.gd:175:    _turning = maxf(_turning - delta, 0.0)
    Src\Actors\Gabe\Attacks\Gerald.gd:176:    match _state:
    Src\Actors\Gabe\Attacks\Gerald.gd:177:        State.SUMMON:
    Src\Actors\Gabe\Attacks\Gerald.gd:178:            if _clock >= OPEN_TIME + RISE_TIME and not _roared:
    Src\Actors\Gabe\Attacks\Gerald.gd:179:                _roared = true
    Src\Actors\Gabe\Attacks\Gerald.gd:180:                _roar.play()
    Src\Actors\Gabe\Attacks\Gerald.gd:181:            if _clock >= OPEN_TIME + RISE_TIME + GLARE_TIME:
    Src\Actors\Gabe\Attacks\Gerald.gd:182:                _hitbox.disabled = false
    Src\Actors\Gabe\Attacks\Gerald.gd:183:                _switch(State.CHASE)
    Src\Actors\Gabe\Attacks\Gerald.gd:184:        State.CHASE:
    Src\Actors\Gabe\Attacks\Gerald.gd:185:            _steer_to(_player_position(), speed, delta)
    Src\Actors\Gabe\Attacks\Gerald.gd:186:            if _clock >= charge_every:
    Src\Actors\Gabe\Attacks\Gerald.gd:187:                # He takes turns: a charge, then a drift, for which he first
    Src\Actors\Gabe\Attacks\Gerald.gd:188:                # drives out to somewhere well away from the arena.
    Src\Actors\Gabe\Attacks\Gerald.gd:189:                _drift_next = not _drift_next
    Src\Actors\Gabe\Attacks\Gerald.gd:190:                if _drift_next:
    Src\Actors\Gabe\Attacks\Gerald.gd:191:                    _drift_pending = true
    Src\Actors\Gabe\Attacks\Gerald.gd:192:                    _cruise_to = _drift_start()
    Src\Actors\Gabe\Attacks\Gerald.gd:193:                    _switch(State.CRUISE)
    Src\Actors\Gabe\Attacks\Gerald.gd:194:                else:
    Src\Actors\Gabe\Attacks\Gerald.gd:195:                    _follow_ups = FOLLOW_UP_CHARGES
    Src\Actors\Gabe\Attacks\Gerald.gd:196:                    _switch(State.REV)
    Src\Actors\Gabe\Attacks\Gerald.gd:197:        State.BURNOUT:
    Src\Actors\Gabe\Attacks\Gerald.gd:198:            # Handbrake on: he stays where his drift starts, wheels spinning.
    Src\Actors\Gabe\Attacks\Gerald.gd:199:            _velocity = Vector2.ZERO
    Src\Actors\Gabe\Attacks\Gerald.gd:200:            _wheel_turn += 30.0 * _facing * delta
    Src\Actors\Gabe\Attacks\Gerald.gd:201:            if fmod(_clock, 0.06) < delta:
    Src\Actors\Gabe\Attacks\Gerald.gd:202:                _puff(_rear_wheel(), SMOKE, Vector2(-_facing * randf_range(40, 120), randf_range(-60, -20)), 3)
    Src\Actors\Gabe\Attacks\Gerald.gd:203:            if _clock >= BURNOUT_TIME:
    Src\Actors\Gabe\Attacks\Gerald.gd:204:                _screech.play()
    Src\Actors\Gabe\Attacks\Gerald.gd:205:                _switch(State.DRIFT)
    Src\Actors\Gabe\Attacks\Gerald.gd:206:        State.DRIFT:
    Src\Actors\Gabe\Attacks\Gerald.gd:207:            var angle := _drift_from + _drift_sweep * minf(_clock / _drift_time, 1.0)
    Src\Actors\Gabe\Attacks\Gerald.gd:208:            var was := position
    Src\Actors\Gabe\Attacks\Gerald.gd:209:            position = _drift_center + Vector2.from_angle(angle) * _drift_radius
    Src\Actors\Gabe\Attacks\Gerald.gd:210:            _velocity = (position - was) / delta
    Src\Actors\Gabe\Attacks\Gerald.gd:211:            _leave_skids()
    Src\Actors\Gabe\Attacks\Gerald.gd:212:            if fmod(_clock, 0.05) < delta:
    Src\Actors\Gabe\Attacks\Gerald.gd:213:                _puff(_rear_wheel(), SMOKE, Vector2(randf_range(-40, 40), randf_range(-60, -20)), 3)
    Src\Actors\Gabe\Attacks\Gerald.gd:214:            if _clock >= _drift_time:
    Src\Actors\Gabe\Attacks\Gerald.gd:215:                _cruise_to = _far_point()
    Src\Actors\Gabe\Attacks\Gerald.gd:216:                _switch(State.CRUISE)
    Src\Actors\Gabe\Attacks\Gerald.gd:217:        State.REV:
    Src\Actors\Gabe\Attacks\Gerald.gd:218:            _velocity = _velocity.move_toward(Vector2.ZERO, grip * 3 * delta)
    Src\Actors\Gabe\Attacks\Gerald.gd:219:            _drive(delta)
    Src\Actors\Gabe\Attacks\Gerald.gd:220:            _charge_direction = (_player_position() - position).normalized()
    Src\Actors\Gabe\Attacks\Gerald.gd:221:            if fmod(_clock, 0.12) < delta:
    Src\Actors\Gabe\Attacks\Gerald.gd:222:                _puff(_hood(), STEAM, Vector2(randf_range(-40, 40), -90))
    Src\Actors\Gabe\Attacks\Gerald.gd:223:            if _clock >= REV_TIME:
    Src\Actors\Gabe\Attacks\Gerald.gd:224:                _honk.play()
    Src\Actors\Gabe\Attacks\Gerald.gd:225:                if absf(_charge_direction.x) > 0.1:
    Src\Actors\Gabe\Attacks\Gerald.gd:226:                    _facing = 1 if _charge_direction.x > 0 else -1
    Src\Actors\Gabe\Attacks\Gerald.gd:227:                _velocity = _charge_direction * CHARGE_SPEED
    Src\Actors\Gabe\Attacks\Gerald.gd:228:                _switch(State.CHARGE)
    Src\Actors\Gabe\Attacks\Gerald.gd:229:        State.CHARGE:
    Src\Actors\Gabe\Attacks\Gerald.gd:230:            if fmod(_clock, 0.1) < delta:
    Src\Actors\Gabe\Attacks\Gerald.gd:231:                _puff(_tailpipe(), BACKFIRE, Vector2(-_facing * 60, -20))
    Src\Actors\Gabe\Attacks\Gerald.gd:232:            if _drive(delta) or _clock > 3.0:
    Src\Actors\Gabe\Attacks\Gerald.gd:233:                # Reached the edge: bounce off a little, then charge again or
    Src\Actors\Gabe\Attacks\Gerald.gd:234:                # cruise off somewhere.
    Src\Actors\Gabe\Attacks\Gerald.gd:235:                _velocity *= -0.25
    Src\Actors\Gabe\Attacks\Gerald.gd:236:                if _follow_ups > 0:
    Src\Actors\Gabe\Attacks\Gerald.gd:237:                    _follow_ups -= 1
    Src\Actors\Gabe\Attacks\Gerald.gd:238:                    _switch(State.REV)
    Src\Actors\Gabe\Attacks\Gerald.gd:239:                else:
    Src\Actors\Gabe\Attacks\Gerald.gd:240:                    _cruise_to = _far_point()
    Src\Actors\Gabe\Attacks\Gerald.gd:241:                    _switch(State.CRUISE)
    Src\Actors\Gabe\Attacks\Gerald.gd:242:        State.CRUISE:
    Src\Actors\Gabe\Attacks\Gerald.gd:243:            _steer_to(_cruise_to, speed * CRUISE_BOOST, delta)
    Src\Actors\Gabe\Attacks\Gerald.gd:244:            if position.distance_to(_cruise_to) < CRUISE_ARRIVED or _clock > CRUISE_TIME:
    Src\Actors\Gabe\Attacks\Gerald.gd:245:                if _drift_pending and _plan_drift():
    Src\Actors\Gabe\Attacks\Gerald.gd:246:                    _screech.play()
    Src\Actors\Gabe\Attacks\Gerald.gd:247:                    _switch(State.BURNOUT)
    Src\Actors\Gabe\Attacks\Gerald.gd:248:                else:
    Src\Actors\Gabe\Attacks\Gerald.gd:249:                    _switch(State.CHASE)
    Src\Actors\Gabe\Attacks\Gerald.gd:250:                _drift_pending = false
    Src\Actors\Gabe\Attacks\Gerald.gd:251:        State.LEAVE:
    Src\Actors\Gabe\Attacks\Gerald.gd:252:            var exit_x := bounds.position.x - 400 if position.x < bounds.get_center().x else bounds.end.x + 400
    Src\Actors\Gabe\Attacks\Gerald.gd:253:            _velocity = _velocity.move_toward(Vector2(signf(exit_x - position.x) * speed * 2, 0), grip * 2 * delta)
    Src\Actors\Gabe\Attacks\Gerald.gd:254:            position += _velocity * delta
    Src\Actors\Gabe\Attacks\Gerald.gd:255:            if absf(position.x - exit_x) < 100:
    Src\Actors\Gabe\Attacks\Gerald.gd:256:                queue_free()
    Src\Actors\Gabe\Attacks\Gerald.gd:257:                return
    Src\Actors\Gabe\Attacks\Gerald.gd:258:    # Swing round to face the player whenever he changes direction.
    Src\Actors\Gabe\Attacks\Gerald.gd:259:    # Not while drifting, though: he slides sideways, still facing the same way.
    Src\Actors\Gabe\Attacks\Gerald.gd:260:    var steady := _state in [State.REV, State.SUMMON, State.BURNOUT, State.DRIFT]
    Src\Actors\Gabe\Attacks\Gerald.gd:261:    if not steady and absf(_velocity.x) > 40:
    Src\Actors\Gabe\Attacks\Gerald.gd:262:        var heading := 1 if _velocity.x > 0 else -1
    Src\Actors\Gabe\Attacks\Gerald.gd:263:        if heading != _facing:
    Src\Actors\Gabe\Attacks\Gerald.gd:264:            _facing = heading
    Src\Actors\Gabe\Attacks\Gerald.gd:265:            _turning = TURN_TIME
    Src\Actors\Gabe\Attacks\Gerald.gd:266:    _wheel_turn += _velocity.x / (WHEEL_RADIUS * PixelArt.SIZE * scale.x) * delta
    Src\Actors\Gabe\Attacks\Gerald.gd:267:    var moving := _state == State.CHASE or _state == State.CRUISE or _state == State.LEAVE
    Src\Actors\Gabe\Attacks\Gerald.gd:268:    if moving and _velocity.length() > 60 and fmod(_time, 0.25) < delta:
    Src\Actors\Gabe\Attacks\Gerald.gd:269:        _puff(_tailpipe(), EXHAUST, Vector2(-_facing * 30, -30))
    Src\Actors\Gabe\Attacks\Gerald.gd:270:    for puff in _puffs:
    Src\Actors\Gabe\Attacks\Gerald.gd:271:        puff.age += delta
    Src\Actors\Gabe\Attacks\Gerald.gd:272:        puff.at += puff.drift * delta
    Src\Actors\Gabe\Attacks\Gerald.gd:273:    _puffs = _puffs.filter(func(p: Dictionary) -> bool: return p.age < PUFF_LIFE)
    Src\Actors\Gabe\Attacks\Gerald.gd:274:    for skid in _skids:
    Src\Actors\Gabe\Attacks\Gerald.gd:275:        skid.age += delta
    Src\Actors\Gabe\Attacks\Gerald.gd:276:    _skids = _skids.filter(func(k: Dictionary) -> bool: return k.age < SKID_LIFE)
    Src\Actors\Gabe\Attacks\Gerald.gd:277:    var head_on := _head_on()
    Src\Actors\Gabe\Attacks\Gerald.gd:278:    (_hitbox.shape as RectangleShape2D).size = PixelArt.bitmap_size(FRONT if head_on else SIDE) \
    Src\Actors\Gabe\Attacks\Gerald.gd:279:            - Vector2(24, 28 if head_on else 40)
    Src\Actors\Gabe\Attacks\Gerald.gd:280:    queue_redraw()
    Src\Actors\Gabe\Attacks\Gerald.gd:281:
    Src\Actors\Gabe\Attacks\Gerald.gd:282:
    Src\Actors\Gabe\Attacks\Gerald.gd:283:func _steer_to(target: Vector2, top_speed: float, delta: float) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:284:    var desired := (target - position).normalized() * top_speed
    Src\Actors\Gabe\Attacks\Gerald.gd:285:    _velocity = _velocity.move_toward(desired, grip * delta)
    Src\Actors\Gabe\Attacks\Gerald.gd:286:    _drive(delta)
    Src\Actors\Gabe\Attacks\Gerald.gd:287:
    Src\Actors\Gabe\Attacks\Gerald.gd:288:
    Src\Actors\Gabe\Attacks\Gerald.gd:289:## Moves him along, kept inside [member bounds]. Returns whether he hit an
    Src\Actors\Gabe\Attacks\Gerald.gd:290:## edge.
    Src\Actors\Gabe\Attacks\Gerald.gd:291:func _drive(delta: float) -> bool:
    Src\Actors\Gabe\Attacks\Gerald.gd:292:    position += _velocity * delta
    Src\Actors\Gabe\Attacks\Gerald.gd:293:    var inner := _inner_bounds()
    Src\Actors\Gabe\Attacks\Gerald.gd:294:    var kept := position.clamp(inner.position, inner.end)
    Src\Actors\Gabe\Attacks\Gerald.gd:295:    var hit := not kept.is_equal_approx(position)
    Src\Actors\Gabe\Attacks\Gerald.gd:296:    if kept.x != position.x:
    Src\Actors\Gabe\Attacks\Gerald.gd:297:        _velocity.x = 0
    Src\Actors\Gabe\Attacks\Gerald.gd:298:    if kept.y != position.y:
    Src\Actors\Gabe\Attacks\Gerald.gd:299:        _velocity.y = 0
    Src\Actors\Gabe\Attacks\Gerald.gd:300:    position = kept
    Src\Actors\Gabe\Attacks\Gerald.gd:301:    return hit
    Src\Actors\Gabe\Attacks\Gerald.gd:302:
    Src\Actors\Gabe\Attacks\Gerald.gd:303:
    Src\Actors\Gabe\Attacks\Gerald.gd:304:## Plans a drift from where he is, in an arc through the middle of the arena
    Src\Actors\Gabe\Attacks\Gerald.gd:305:## and out the other side, staying on the screen. Returns false if he's too
    Src\Actors\Gabe\Attacks\Gerald.gd:306:## close to the middle to drift through it.
    Src\Actors\Gabe\Attacks\Gerald.gd:307:func _plan_drift() -> bool:
    Src\Actors\Gabe\Attacks\Gerald.gd:308:    var from := position
    Src\Actors\Gabe\Attacks\Gerald.gd:309:    var distance := from.length()
    Src\Actors\Gabe\Attacks\Gerald.gd:310:    if distance < DRIFT_MIN_DISTANCE:
    Src\Actors\Gabe\Attacks\Gerald.gd:311:        return false
    Src\Actors\Gabe\Attacks\Gerald.gd:312:    # The arc's centre is off to one side of the line from him to the middle.
    Src\Actors\Gabe\Attacks\Gerald.gd:313:    var side := 1.0 if randf() < 0.5 else -1.0
    Src\Actors\Gabe\Attacks\Gerald.gd:314:    _drift_center = from / 2 + (-from).orthogonal().normalized() * distance * DRIFT_BEND * side
    Src\Actors\Gabe\Attacks\Gerald.gd:315:    _drift_radius = from.distance_to(_drift_center)
    Src\Actors\Gabe\Attacks\Gerald.gd:316:    _drift_from = (from - _drift_center).angle()
    Src\Actors\Gabe\Attacks\Gerald.gd:317:    var through := wrapf((-_drift_center).angle() - _drift_from, -PI, PI)
    Src\Actors\Gabe\Attacks\Gerald.gd:318:    # Through the middle and as far again, or less if that would leave the screen.
    Src\Actors\Gabe\Attacks\Gerald.gd:319:    _drift_sweep = through * 2
    Src\Actors\Gabe\Attacks\Gerald.gd:320:    var inner := _inner_bounds()
    Src\Actors\Gabe\Attacks\Gerald.gd:321:    while absf(_drift_sweep) > absf(through) * 1.2 \
    Src\Actors\Gabe\Attacks\Gerald.gd:322:            and not inner.has_point(_drift_center + Vector2.from_angle(_drift_from + _drift_sweep) * _drift_radius):
    Src\Actors\Gabe\Attacks\Gerald.gd:323:        _drift_sweep *= 0.92
    Src\Actors\Gabe\Attacks\Gerald.gd:324:    _drift_time = absf(_drift_sweep) * _drift_radius / DRIFT_SPEED
    Src\Actors\Gabe\Attacks\Gerald.gd:325:    var heading := Vector2.from_angle(_drift_from + PI / 2 * signf(_drift_sweep))
    Src\Actors\Gabe\Attacks\Gerald.gd:326:    if absf(heading.x) > 0.1:
    Src\Actors\Gabe\Attacks\Gerald.gd:327:        _facing = 1 if heading.x > 0 else -1
    Src\Actors\Gabe\Attacks\Gerald.gd:328:    return true
    Src\Actors\Gabe\Attacks\Gerald.gd:329:
    Src\Actors\Gabe\Attacks\Gerald.gd:330:
    Src\Actors\Gabe\Attacks\Gerald.gd:331:## Somewhere on the screen far enough from the middle of the arena to drift
    Src\Actors\Gabe\Attacks\Gerald.gd:332:## through it from.
    Src\Actors\Gabe\Attacks\Gerald.gd:333:func _drift_start() -> Vector2:
    Src\Actors\Gabe\Attacks\Gerald.gd:334:    var inner := _inner_bounds()
    Src\Actors\Gabe\Attacks\Gerald.gd:335:    for _try in 16:
    Src\Actors\Gabe\Attacks\Gerald.gd:336:        var point := Vector2.from_angle(randf() * TAU) * (DRIFT_MIN_DISTANCE + 160)
    Src\Actors\Gabe\Attacks\Gerald.gd:337:        if inner.has_point(point):
    Src\Actors\Gabe\Attacks\Gerald.gd:338:            return point
    Src\Actors\Gabe\Attacks\Gerald.gd:339:    return _far_point()
    Src\Actors\Gabe\Attacks\Gerald.gd:340:
    Src\Actors\Gabe\Attacks\Gerald.gd:341:
    Src\Actors\Gabe\Attacks\Gerald.gd:342:## Marks the ground under his wheels as he slides.
    Src\Actors\Gabe\Attacks\Gerald.gd:343:func _leave_skids() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:344:    var size := PixelArt.bitmap_size(SIDE)
    Src\Actors\Gabe\Attacks\Gerald.gd:345:    for along in [-0.3, 0.3]:
    Src\Actors\Gabe\Attacks\Gerald.gd:346:        _skids.append({"at": position + Vector2(size.x * along, size.y * 0.3) * scale, "age": 0.0})
    Src\Actors\Gabe\Attacks\Gerald.gd:347:
    Src\Actors\Gabe\Attacks\Gerald.gd:348:
    Src\Actors\Gabe\Attacks\Gerald.gd:349:func _rear_wheel() -> Vector2:
    Src\Actors\Gabe\Attacks\Gerald.gd:350:    var size := PixelArt.bitmap_size(SIDE)
    Src\Actors\Gabe\Attacks\Gerald.gd:351:    return position + Vector2(-_facing * size.x * 0.3, size.y * 0.35) * scale
    Src\Actors\Gabe\Attacks\Gerald.gd:352:
    Src\Actors\Gabe\Attacks\Gerald.gd:353:
    Src\Actors\Gabe\Attacks\Gerald.gd:354:func _switch(state: State) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:355:    _state = state
    Src\Actors\Gabe\Attacks\Gerald.gd:356:    _clock = 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:357:
    Src\Actors\Gabe\Attacks\Gerald.gd:358:
    Src\Actors\Gabe\Attacks\Gerald.gd:359:## Whether he's drawn head on, staring out of the screen.
    Src\Actors\Gabe\Attacks\Gerald.gd:360:func _head_on() -> bool:
    Src\Actors\Gabe\Attacks\Gerald.gd:361:    return _state == State.SUMMON or _state == State.REV or _turning > 0.0
    Src\Actors\Gabe\Attacks\Gerald.gd:362:
    Src\Actors\Gabe\Attacks\Gerald.gd:363:
    Src\Actors\Gabe\Attacks\Gerald.gd:364:## A point somewhere on the screen, well away from where he is now.
    Src\Actors\Gabe\Attacks\Gerald.gd:365:func _far_point() -> Vector2:
    Src\Actors\Gabe\Attacks\Gerald.gd:366:    var inner := _inner_bounds()
    Src\Actors\Gabe\Attacks\Gerald.gd:367:    var point := position
    Src\Actors\Gabe\Attacks\Gerald.gd:368:    for _try in 12:
    Src\Actors\Gabe\Attacks\Gerald.gd:369:        point = inner.position + Vector2(randf(), randf()) * inner.size
    Src\Actors\Gabe\Attacks\Gerald.gd:370:        if point.distance_to(position) >= CRUISE_REACH:
    Src\Actors\Gabe\Attacks\Gerald.gd:371:            break
    Src\Actors\Gabe\Attacks\Gerald.gd:372:    return point
    Src\Actors\Gabe\Attacks\Gerald.gd:373:
    Src\Actors\Gabe\Attacks\Gerald.gd:374:
    Src\Actors\Gabe\Attacks\Gerald.gd:375:func _inner_bounds() -> Rect2:
    Src\Actors\Gabe\Attacks\Gerald.gd:376:    return bounds.grow_individual(-MARGIN.x, -MARGIN.y, -MARGIN.x, -MARGIN.y)
    Src\Actors\Gabe\Attacks\Gerald.gd:377:
    Src\Actors\Gabe\Attacks\Gerald.gd:378:
    Src\Actors\Gabe\Attacks\Gerald.gd:379:func _player_position() -> Vector2:
    Src\Actors\Gabe\Attacks\Gerald.gd:380:    var player := get_tree().get_first_node_in_group("player") as Node2D
    Src\Actors\Gabe\Attacks\Gerald.gd:381:    return get_parent().to_local(player.global_position) if player else position
    Src\Actors\Gabe\Attacks\Gerald.gd:382:
    Src\Actors\Gabe\Attacks\Gerald.gd:383:
    Src\Actors\Gabe\Attacks\Gerald.gd:384:## Where his exhaust pipe and his hood are, in his parent's coordinates.
    Src\Actors\Gabe\Attacks\Gerald.gd:385:func _tailpipe() -> Vector2:
    Src\Actors\Gabe\Attacks\Gerald.gd:386:    var size := PixelArt.bitmap_size(SIDE)
    Src\Actors\Gabe\Attacks\Gerald.gd:387:    return position + Vector2(-_facing * size.x * 0.45, size.y * 0.25) * scale
    Src\Actors\Gabe\Attacks\Gerald.gd:388:
    Src\Actors\Gabe\Attacks\Gerald.gd:389:
    Src\Actors\Gabe\Attacks\Gerald.gd:390:func _hood() -> Vector2:
    Src\Actors\Gabe\Attacks\Gerald.gd:391:    return position + Vector2(randf_range(-60, 60), -10) * scale
    Src\Actors\Gabe\Attacks\Gerald.gd:392:
    Src\Actors\Gabe\Attacks\Gerald.gd:393:
    Src\Actors\Gabe\Attacks\Gerald.gd:394:## A puff of [param color] at [param at] drifting along [param drift], starting
    Src\Actors\Gabe\Attacks\Gerald.gd:395:## [param size] art pixels across and growing as it fades.
    Src\Actors\Gabe\Attacks\Gerald.gd:396:func _puff(at: Vector2, color: Color, drift: Vector2, size := 1) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:397:    _puffs.append({"at": at, "age": 0.0, "color": color, "drift": drift, "size": size})
    Src\Actors\Gabe\Attacks\Gerald.gd:398:
    Src\Actors\Gabe\Attacks\Gerald.gd:399:
    Src\Actors\Gabe\Attacks\Gerald.gd:400:func _draw() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:401:    for skid in _skids:
    Src\Actors\Gabe\Attacks\Gerald.gd:402:        var fade: float = 1.0 - skid.age / SKID_LIFE
    Src\Actors\Gabe\Attacks\Gerald.gd:403:        PixelArt.dot(self, (skid.at - position) / scale, Color(SKID, fade), 2)
    Src\Actors\Gabe\Attacks\Gerald.gd:404:    if _state == State.BURNOUT and fmod(_clock, 0.2) < 0.13:
    Src\Actors\Gabe\Attacks\Gerald.gd:405:        _draw_drift_path()
    Src\Actors\Gabe\Attacks\Gerald.gd:406:    for puff in _puffs:
    Src\Actors\Gabe\Attacks\Gerald.gd:407:        var fade: float = 1.0 - puff.age / PUFF_LIFE
    Src\Actors\Gabe\Attacks\Gerald.gd:408:        var grow: int = puff.size + int(puff.age / PUFF_LIFE * 2)
    Src\Actors\Gabe\Attacks\Gerald.gd:409:        PixelArt.dot(self, (puff.at - position) / scale, Color(puff.color, fade), grow)
    Src\Actors\Gabe\Attacks\Gerald.gd:410:    if _state == State.CHARGE:
    Src\Actors\Gabe\Attacks\Gerald.gd:411:        _draw_speed_lines()
    Src\Actors\Gabe\Attacks\Gerald.gd:412:    if _head_on():
    Src\Actors\Gabe\Attacks\Gerald.gd:413:        _draw_front()
    Src\Actors\Gabe\Attacks\Gerald.gd:414:    else:
    Src\Actors\Gabe\Attacks\Gerald.gd:415:        _draw_side()
    Src\Actors\Gabe\Attacks\Gerald.gd:416:
    Src\Actors\Gabe\Attacks\Gerald.gd:417:
    Src\Actors\Gabe\Attacks\Gerald.gd:418:func _draw_side() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:419:    var size := PixelArt.bitmap_size(SIDE)
    Src\Actors\Gabe\Attacks\Gerald.gd:420:    var corner := -size / 2
    Src\Actors\Gabe\Attacks\Gerald.gd:421:    var flip := _facing < 0
    Src\Actors\Gabe\Attacks\Gerald.gd:422:    var wheels_at := corner
    Src\Actors\Gabe\Attacks\Gerald.gd:423:    # His body bobs on his wheels as he drives; the wheels stay on the road.
    Src\Actors\Gabe\Attacks\Gerald.gd:424:    if _velocity.length() > 60 and fmod(_time, 0.2) < 0.1:
    Src\Actors\Gabe\Attacks\Gerald.gd:425:        corner.y -= PixelArt.SIZE
    Src\Actors\Gabe\Attacks\Gerald.gd:426:    _bitmap(SIDE, corner, flip)
    Src\Actors\Gabe\Attacks\Gerald.gd:427:    for wheel in SIDE_WHEELS:
    Src\Actors\Gabe\Attacks\Gerald.gd:428:        _draw_wheel(wheels_at + _flip_point(wheel, SIDE, flip) * PixelArt.SIZE)
    Src\Actors\Gabe\Attacks\Gerald.gd:429:
    Src\Actors\Gabe\Attacks\Gerald.gd:430:
    Src\Actors\Gabe\Attacks\Gerald.gd:431:func _draw_front() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:432:    var size := PixelArt.bitmap_size(FRONT)
    Src\Actors\Gabe\Attacks\Gerald.gd:433:    var corner := -size / 2
    Src\Actors\Gabe\Attacks\Gerald.gd:434:    var clip := INF
    Src\Actors\Gabe\Attacks\Gerald.gd:435:    if _state == State.SUMMON:
    Src\Actors\Gabe\Attacks\Gerald.gd:436:        _draw_summon_circle(size)
    Src\Actors\Gabe\Attacks\Gerald.gd:437:        # Rising out of the circle: only what's above the ground shows.
    Src\Actors\Gabe\Attacks\Gerald.gd:438:        var rise := clampf((_clock - OPEN_TIME) / RISE_TIME, 0.0, 1.0)
    Src\Actors\Gabe\Attacks\Gerald.gd:439:        corner.y += (1.0 - ease(rise, 0.5)) * size.y
    Src\Actors\Gabe\Attacks\Gerald.gd:440:        clip = size.y / 2
    Src\Actors\Gabe\Attacks\Gerald.gd:441:    var raging := _state == State.REV or (_state == State.SUMMON and _roared)
    Src\Actors\Gabe\Attacks\Gerald.gd:442:    if raging:
    Src\Actors\Gabe\Attacks\Gerald.gd:443:        corner += Vector2(randi_range(-1, 1), randi_range(-1, 0)) * PixelArt.SIZE
    Src\Actors\Gabe\Attacks\Gerald.gd:444:    _bitmap(FRONT, corner, false, clip)
    Src\Actors\Gabe\Attacks\Gerald.gd:445:    # His headlights: off until he's risen, then flashing his high beams while
    Src\Actors\Gabe\Attacks\Gerald.gd:446:    # he revs.
    Src\Actors\Gabe\Attacks\Gerald.gd:447:    var lights_on := _roared or _state != State.SUMMON
    Src\Actors\Gabe\Attacks\Gerald.gd:448:    var high_beams := raging and fmod(_time, 0.16) < 0.08
    Src\Actors\Gabe\Attacks\Gerald.gd:449:    for light in FRONT_HEADLIGHTS:
    Src\Actors\Gabe\Attacks\Gerald.gd:450:        if not lights_on:
    Src\Actors\Gabe\Attacks\Gerald.gd:451:            _fill_cells(light, HEADLIGHTS_OFF, corner, FRONT, false, clip)
    Src\Actors\Gabe\Attacks\Gerald.gd:452:        elif high_beams:
    Src\Actors\Gabe\Attacks\Gerald.gd:453:            var glow := Rect2(corner + Vector2(light.position - Vector2i.ONE) * PixelArt.SIZE,
    Src\Actors\Gabe\Attacks\Gerald.gd:454:                    Vector2(light.size + Vector2i(2, 2)) * PixelArt.SIZE)
    Src\Actors\Gabe\Attacks\Gerald.gd:455:            draw_rect(glow, HIGH_BEAM)
    Src\Actors\Gabe\Attacks\Gerald.gd:456:            _fill_cells(light, PixelArt.WHITE, corner, FRONT, false, clip)
    Src\Actors\Gabe\Attacks\Gerald.gd:457:
    Src\Actors\Gabe\Attacks\Gerald.gd:458:
    Src\Actors\Gabe\Attacks\Gerald.gd:459:## A tyre with a hubcap and spokes turning as he rolls.
    Src\Actors\Gabe\Attacks\Gerald.gd:460:func _draw_wheel(centre: Vector2) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:461:    var radius := ceili(WHEEL_RADIUS)
    Src\Actors\Gabe\Attacks\Gerald.gd:462:    for y in range(-radius, radius):
    Src\Actors\Gabe\Attacks\Gerald.gd:463:        for x in range(-radius, radius):
    Src\Actors\Gabe\Attacks\Gerald.gd:464:            var cell := Vector2(x, y) + Vector2(0.5, 0.5)
    Src\Actors\Gabe\Attacks\Gerald.gd:465:            var distance := cell.length()
    Src\Actors\Gabe\Attacks\Gerald.gd:466:            if distance > WHEEL_RADIUS:
    Src\Actors\Gabe\Attacks\Gerald.gd:467:                continue
    Src\Actors\Gabe\Attacks\Gerald.gd:468:            var color := TYRE
    Src\Actors\Gabe\Attacks\Gerald.gd:469:            if distance > WHEEL_RADIUS - 0.7:
    Src\Actors\Gabe\Attacks\Gerald.gd:470:                color = PixelArt.WHITE
    Src\Actors\Gabe\Attacks\Gerald.gd:471:            elif distance < 1.4:
    Src\Actors\Gabe\Attacks\Gerald.gd:472:                var spoke := fposmod((cell.angle() - _wheel_turn) / TAU * 3, 1.0) < 0.5
    Src\Actors\Gabe\Attacks\Gerald.gd:473:                color = HUBCAP if spoke or distance < 0.6 else HUB_SHADOW
    Src\Actors\Gabe\Attacks\Gerald.gd:474:            PixelArt.dot(self, centre + cell * PixelArt.SIZE, color)
    Src\Actors\Gabe\Attacks\Gerald.gd:475:
    Src\Actors\Gabe\Attacks\Gerald.gd:476:
    Src\Actors\Gabe\Attacks\Gerald.gd:477:## The glowing circle he rises out of, with runes running round it.
    Src\Actors\Gabe\Attacks\Gerald.gd:478:func _draw_summon_circle(size: Vector2) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:479:    var open := clampf(_clock / OPEN_TIME, 0.0, 1.0)
    Src\Actors\Gabe\Attacks\Gerald.gd:480:    var fade := 1.0 - clampf((_clock - OPEN_TIME - RISE_TIME) / GLARE_TIME, 0.0, 1.0)
    Src\Actors\Gabe\Attacks\Gerald.gd:481:    var radius := Vector2(size.x * 0.6, size.y * 0.16) * ease(open, 0.4)
    Src\Actors\Gabe\Attacks\Gerald.gd:482:    if radius.x < 1:
    Src\Actors\Gabe\Attacks\Gerald.gd:483:        return
    Src\Actors\Gabe\Attacks\Gerald.gd:484:    var ground := Vector2(0, size.y / 2)
    Src\Actors\Gabe\Attacks\Gerald.gd:485:    var glow := PackedVector2Array()
    Src\Actors\Gabe\Attacks\Gerald.gd:486:    for i in 24:
    Src\Actors\Gabe\Attacks\Gerald.gd:487:        var angle := TAU * i / 24
    Src\Actors\Gabe\Attacks\Gerald.gd:488:        glow.append(ground + Vector2(cos(angle), sin(angle)) * radius)
    Src\Actors\Gabe\Attacks\Gerald.gd:489:    draw_colored_polygon(glow, Color(SUMMON_GLOW, 0.2 * fade))
    Src\Actors\Gabe\Attacks\Gerald.gd:490:    for i in 40:
    Src\Actors\Gabe\Attacks\Gerald.gd:491:        var angle := TAU * i / 40 + _time
    Src\Actors\Gabe\Attacks\Gerald.gd:492:        var rune := i % 5 == 0
    Src\Actors\Gabe\Attacks\Gerald.gd:493:        PixelArt.dot(self, ground + Vector2(cos(angle), sin(angle)) * radius,
    Src\Actors\Gabe\Attacks\Gerald.gd:494:                Color(PixelArt.WHITE if rune else SUMMON_GLOW, fade), 2 if rune else 1)
    Src\Actors\Gabe\Attacks\Gerald.gd:495:
    Src\Actors\Gabe\Attacks\Gerald.gd:496:
    Src\Actors\Gabe\Attacks\Gerald.gd:497:## The tyre tracks he's about to lay down: his drift's arc, dashed.
    Src\Actors\Gabe\Attacks\Gerald.gd:498:func _draw_drift_path() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:499:    var steps := 48
    Src\Actors\Gabe\Attacks\Gerald.gd:500:    for i in steps:
    Src\Actors\Gabe\Attacks\Gerald.gd:501:        if i % 3 == 2:
    Src\Actors\Gabe\Attacks\Gerald.gd:502:            continue
    Src\Actors\Gabe\Attacks\Gerald.gd:503:        var angle := _drift_from + _drift_sweep * i / steps
    Src\Actors\Gabe\Attacks\Gerald.gd:504:        var at := _drift_center + Vector2.from_angle(angle) * _drift_radius
    Src\Actors\Gabe\Attacks\Gerald.gd:505:        PixelArt.dot(self, (at - position) / scale, TRACK, 2)
    Src\Actors\Gabe\Attacks\Gerald.gd:506:
    Src\Actors\Gabe\Attacks\Gerald.gd:507:
    Src\Actors\Gabe\Attacks\Gerald.gd:508:## Lines streaming off behind him while he charges.
    Src\Actors\Gabe\Attacks\Gerald.gd:509:func _draw_speed_lines() -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:510:    var size := PixelArt.bitmap_size(SIDE)
    Src\Actors\Gabe\Attacks\Gerald.gd:511:    for i in 5:
    Src\Actors\Gabe\Attacks\Gerald.gd:512:        var y := (i - 2) * size.y * 0.18
    Src\Actors\Gabe\Attacks\Gerald.gd:513:        var length := size.x * (0.4 + 0.3 * fposmod(_time * 7 + i * 0.37, 1.0))
    Src\Actors\Gabe\Attacks\Gerald.gd:514:        var from := Vector2(-_facing * size.x * 0.55, y)
    Src\Actors\Gabe\Attacks\Gerald.gd:515:        PixelArt.line(self, from, from - Vector2(_facing * length, 0), Color(PixelArt.WHITE, 0.6))
    Src\Actors\Gabe\Attacks\Gerald.gd:516:
    Src\Actors\Gabe\Attacks\Gerald.gd:517:
    Src\Actors\Gabe\Attacks\Gerald.gd:518:## Draws [param shape] with [param corner] at its top-left, mirrored with
    Src\Actors\Gabe\Attacks\Gerald.gd:519:## [param flip], leaving out any rows that start at or below [param clip].
    Src\Actors\Gabe\Attacks\Gerald.gd:520:func _bitmap(shape: Array[String], corner: Vector2, flip: bool, clip := INF) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:521:    var width := shape[0].length()
    Src\Actors\Gabe\Attacks\Gerald.gd:522:    for y in shape.size():
    Src\Actors\Gabe\Attacks\Gerald.gd:523:        if corner.y + y * PixelArt.SIZE >= clip:
    Src\Actors\Gabe\Attacks\Gerald.gd:524:            return
    Src\Actors\Gabe\Attacks\Gerald.gd:525:        var row := shape[y]
    Src\Actors\Gabe\Attacks\Gerald.gd:526:        for x in row.length():
    Src\Actors\Gabe\Attacks\Gerald.gd:527:            if PALETTE.has(row[x]):
    Src\Actors\Gabe\Attacks\Gerald.gd:528:                var column := width - 1 - x if flip else x
    Src\Actors\Gabe\Attacks\Gerald.gd:529:                draw_rect(Rect2(corner + Vector2(column, y) * PixelArt.SIZE, Vector2.ONE * PixelArt.SIZE),
    Src\Actors\Gabe\Attacks\Gerald.gd:530:                        PALETTE[row[x]])
    Src\Actors\Gabe\Attacks\Gerald.gd:531:
    Src\Actors\Gabe\Attacks\Gerald.gd:532:
    Src\Actors\Gabe\Attacks\Gerald.gd:533:## Fills [param cells] of [param shape] with [param color], following its flip
    Src\Actors\Gabe\Attacks\Gerald.gd:534:## and clip.
    Src\Actors\Gabe\Attacks\Gerald.gd:535:func _fill_cells(cells: Rect2i, color: Color, corner: Vector2, shape: Array[String], flip: bool,
    Src\Actors\Gabe\Attacks\Gerald.gd:536:        clip := INF) -> void:
    Src\Actors\Gabe\Attacks\Gerald.gd:537:    var width := shape[0].length()
    Src\Actors\Gabe\Attacks\Gerald.gd:538:    for y in range(cells.position.y, cells.end.y):
    Src\Actors\Gabe\Attacks\Gerald.gd:539:        if corner.y + y * PixelArt.SIZE >= clip:
    Src\Actors\Gabe\Attacks\Gerald.gd:540:            return
    Src\Actors\Gabe\Attacks\Gerald.gd:541:        for x in range(cells.position.x, cells.end.x):
    Src\Actors\Gabe\Attacks\Gerald.gd:542:            var column := width - 1 - x if flip else x
    Src\Actors\Gabe\Attacks\Gerald.gd:543:            draw_rect(Rect2(corner + Vector2(column, y) * PixelArt.SIZE, Vector2.ONE * PixelArt.SIZE), color)
    Src\Actors\Gabe\Attacks\Gerald.gd:544:
    Src\Actors\Gabe\Attacks\Gerald.gd:545:
    Src\Actors\Gabe\Attacks\Gerald.gd:546:## [param point] in [param shape]'s art pixels, mirrored with [param flip].
    Src\Actors\Gabe\Attacks\Gerald.gd:547:func _flip_point(point: Vector2, shape: Array[String], flip: bool) -> Vector2:
    Src\Actors\Gabe\Attacks\Gerald.gd:548:    return Vector2(shape[0].length() - point.x, point.y) if flip else point
    ✓ • 436ms

## Activity

    $ Get-ChildItem 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe'; Get-ChildItem .godot; Get-Command python; git ls-files | Select-String '(\.github|test|icon\.png)'; Get-Content Src/Progress.gd,Src/Interface/DialogueBox.gd,Src/Actors/BossStage.gd; Get-Content CLAUDE.md | Select-Object -Skip 73 -First 18
    
    
        Directory: C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe
    
    
    Mode                 LastWriteTime         Length Name
    ----                 -------------         ------ ----
    -a----         9/30/2026   8:34 PM      180858888 Godot_v4.7.2-stable_win64.exe
    -a----         9/30/2026   8:34 PM         198152 Godot_v4.7.2-stable_win64_console.exe
    
    
        Directory: C:\Dev\GameDev\Projects\godot\BasementDwellers\.godot
    
    
    Mode                 LastWriteTime         Length Name
    ----                 -------------         ------ ----
    d-----        12/24/2026  10:30 AM                editor
    d-----         10/4/2026   8:22 PM                exported
    d-----         11/1/2026   4:47 PM                imported
    d-----         9/30/2026   9:28 PM                shader_cache
    -a----         9/30/2026   9:03 PM              1 .gdignore
    -a----         10/4/2026   8:07 PM            163 export_credentials.cfg
    -a----        12/24/2026  10:21 AM           3693 global_script_class_cache.cfg
    -a----        12/24/2026  10:21 AM              0 scene_groups_cache.cfg
    -a----        12/24/2026  10:21 AM          49579 uid_cache.bin
    
    Path               : C:\Python314\python.exe
    Extension          : .exe
    Definition         : C:\Python314\python.exe
    Source             : C:\Python314\python.exe
    Version            : 3.14.3150.1013
    Visibility         : Public
    OutputType         : {System.String}
    Name               : python.exe
    CommandType        : Application
    ModuleName         :
    Module             :
    RemotingCapability : PowerShell
    Parameters         :
    ParameterSets      :
    HelpUri            :
    FileVersionInfo    : File:             C:\Python314\python.exe
                         InternalName:     Python Console
                         OriginalFilename: python.exe
                         FileVersion:      3.14.3
                         FileDescription:  Python
                         Product:          Python
                         ProductVersion:   3.14.3
                         Debug:            False
                         Patched:          False
                         PreRelease:       False
                         PrivateBuild:     False
                         SpecialBuild:     False
                         Language:         Language Neutral
    
    
    
    IgnoreCase : True
    LineNumber : 155
    Line       : .import/icon.png-1ada42475fe106c59fb9885a73678c1a.md5
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 156
    Line       : .import/icon.png-1ada42475fe106c59fb9885a73678c1a.stex
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 157
    Line       : .import/icon.png-487276ed1e3a0c39cad0279d744ee560.md5
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 158
    Line       : .import/icon.png-b9450fb2459f5b277908511db3d050dd.md5
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 159
    Line       : .import/icon.png-b9450fb2459f5b277908511db3d050dd.stex
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 160
    Line       : .import/icon.png-ec880de02d5dab0aa15458af9d6c53ed.md5
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 161
    Line       : .import/icon.png-ec880de02d5dab0aa15458af9d6c53ed.stex
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 271
    Line       : Assets/PracAnim/ShaderTester.gd
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 272
    Line       : Assets/PracAnim/ShaderTester.gd.uid
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 273
    Line       : Assets/PracAnim/ShaderTester.tscn
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 1224
    Line       : Assets/Sprites/icon.png
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 1225
    Line       : Assets/Sprites/icon.png.import
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 1475
    Line       : Src/CutScenes/dialogues/Mitch/TestDialogue.json
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 1544
    Line       : addons/GodotTIE/GodotTIE_icon.png
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    
    IgnoreCase : True
    LineNumber : 1545
    Line       : addons/GodotTIE/GodotTIE_icon.png.import
    Filename   : InputStream
    Path       : InputStream
    Pattern    : (\.github|test|icon\.png)
    Context    :
    Matches    : {0}
    
    extends Node
    ## How far the player has got, saved between sessions (autoload "Progress").
    ## Beating a boss unlocks the entrance of the boss after it, and the Load
    ## screen only offers entrances that are unlocked.
    
    const PATH := "user://progress.cfg"
    const SECTION := "unlocked"
    
    var _config := ConfigFile.new()
    
    
    func _ready() -> void:
        _config.load(PATH)  # On the first run there is no file yet; nothing is unlocked.
    
    
    ## Unlocks [param scene] (a scene path such as a boss's entrance) and saves.
    func unlock(scene: String) -> void:
        if is_unlocked(scene):
            return
        _config.set_value(SECTION, _key(scene), true)
        _config.save(PATH)
    
    
    func is_unlocked(scene: String) -> bool:
        return _config.get_value(SECTION, _key(scene), false)
    
    
    ## Saved by the scene's file name, which keeps the file readable.
    func _key(scene: String) -> String:
        return scene.get_file().get_basename()
    class_name DialogueBox
    extends Control
    ## A conversation shown one line at a time, typed out letter by letter with a
    ## bleep per letter. Accept finishes the current line at once, or moves on to
    ## the next one. Emits [signal finished] and frees itself after the last line.
    ##
    ## [member dialogue_path] points to a JSON array of lines such as
    ## [code]{"name": "Mitch", "text": "Hi [color=red]kid[/color].", "time": ".05"}[/code],
    ## where "text" may use BBCode and "time" is the delay per letter in seconds.
    ## A line may also have an "event" string, which is sent with [signal line_event]
    ## as the line starts, for the scene to react to.
    
    signal finished
    signal line_event(event: String)
    
    ## Each speaker's head: the sheet it is cut from and the region of it to show.
    const PORTRAITS := {
        "Mitch": [preload("res://Assets/Sprites/Mitch/Mitch_head.png"), Rect2(0, 0, 52, 51)],
        "Mike": [preload("res://Assets/Sprites/Mike/mike.png"), Rect2(29, 5, 36, 36)],
        "Gabe": [preload("res://Assets/Sprites/Gabe/gabe_head.png"), Rect2(0, 0, 30, 32)],
        "Rafi": [preload("res://Assets/Sprites/Rafi/rafi.png"), Rect2(27, 0, 40, 40)],
        "Alex": [preload("res://Assets/Sprites/Alex/alex.png"), Rect2(30, 0, 40, 40)],
    }
    
    @export_file("*.json") var dialogue_path := ""
    
    var _lines: Array = []
    var _line_index := -1
    var _typing := false
    var _skip_requested := false
    
    @onready var _speaker: RichTextLabel = $Panel/Name
    @onready var _portrait: TextureRect = $Panel/Portait
    @onready var _text: RichTextLabel = $Panel/DialogueText
    @onready var _next_indicator: CanvasItem = $Panel/NextIndicator
    @onready var _bleep: AudioStreamPlayer = $Panel/Bleep
    @onready var _letter_timer: Timer = $LetterTimer
    
    
    func _ready() -> void:
        _text.install_effect(RageEffect.new())
        _lines = JSON.parse_string(FileAccess.get_file_as_string(dialogue_path))
        _show_next_line()
    
    
    func _unhandled_input(event: InputEvent) -> void:
        if not event.is_action_pressed("ui_accept"):
            return
        if _typing:
            _skip_requested = true
        else:
            _show_next_line()
    
    
    func _show_next_line() -> void:
        _line_index += 1
        if _line_index >= _lines.size():
            finished.emit()
            queue_free()
            return
    
        var line: Dictionary = _lines[_line_index]
        _speaker.text = line["name"]
        _show_portrait(line["name"])
        if line.has("event"):
            line_event.emit(line["event"])
        _text.text = line["text"]
        _text.visible_characters = 0
        _letter_timer.wait_time = float(line["time"])
        _typing = true
        # A press that landed during the previous line's last letter shouldn't
        # skip this one.
        _skip_requested = false
        _next_indicator.visible = false
    
        for letter in _text.get_parsed_text():
            if _skip_requested:
                _skip_requested = false
                _text.visible_characters = -1
                break
            _text.visible_characters += 1
            if letter != " ":
                _bleep.play()
            _letter_timer.start()
            await _letter_timer.timeout
    
        _typing = false
        _next_indicator.visible = true
    
    
    func _show_portrait(speaker: String) -> void:
        if not PORTRAITS.has(speaker):
            _portrait.texture = null
            return
        var atlas := AtlasTexture.new()
        atlas.atlas = PORTRAITS[speaker][0]
        atlas.region = PORTRAITS[speaker][1]
        _portrait.texture = atlas
    class_name BossStage
    extends Node2D
    ## One phase of a boss fight.
    ##
    ## A stage plays a scripted round of attacks and then emits
    ## [signal attacks_finished] so the player can take their turn. Main calls
    ## [method resume] afterwards to start the next round.
    ##
    ## Projectiles are spawned as children of the stage, which is a child of the
    ## boss, so their positions are in the boss's coordinate space.
    
    signal attacks_finished
    
    
    func _ready() -> void:
        start()
    
    
    ## The stage's opening. By default it is just the first round of attacks.
    func start() -> void:
        resume()
    
    
    ## Plays one round of attacks, ending with [signal attacks_finished].
    func resume() -> void:
        pass
    
    
    ## Called when the player's attack bar appears.
    func on_player_turn_started() -> void:
        pass
    
    
    ## Called after the player's attack, before [method resume], if the boss survived.
    func on_player_turn_ended(_boss_health: int) -> void:
        pass
    
    
    ## Waits [param seconds]. The timer is a child of the stage, so if the stage is
    ## freed mid-round the waiting attack sequence is simply dropped.
    ##
    ## With [param before_update], the timer ticks in the physics step, so the wait
    ## ends before nodes update that frame and anything spawned next moves and spins
    ## in that same frame. The row volleys were tuned to that timing: without it
    ## their spinning paintbrushes cross the arena a frame behind, visibly tilted.
    func wait(seconds: float, before_update := false) -> void:
        var timer := Timer.new()
        timer.one_shot = true
        timer.wait_time = seconds
        if before_update:
            timer.process_callback = Timer.TIMER_PROCESS_PHYSICS
        add_child(timer)
        timer.start()
        await timer.timeout
        timer.queue_free()
    2. **Player's turn.** `Main._player_turn()` hides the `"defense"` group and calls `stage.on_player_turn_started()`. It then spawns `AttackBar` and awaits its `struck(damage)` signal, awaits `boss.play_hit()`, and applies the damage.
       - `AttackBar.gd` draws the bar itself in pixel art and rates the hit. Its sweep (`PERIOD`, `FAST_PERIOD`) and damage bands (`BANDS`) are constants at the top; the damage falls linearly from 100 in the middle to 0 at the ends. The indicator starts at the right-hand end, so there is no free hit when the bar appears.
       - Each boss's `hit` animation drives its `Hit` node (`Src/objects/HitSpark.gd`) through frames 2 to 15, which draw the strike in white pixels: a ring with a slice through it, then a thick zigzag lightning bolt along the slice that flickers once, thins and throws off a few sparks. Its per-frame tables are at the top of the script. Mitch's is scaled to undo his 1.8x, so its pixels match the others'. The other bosses blink during the hit.
    3. **After the turn.** If the boss survives, Main calls `stage.on_player_turn_ended(health)` and then `stage.resume()`. At 50 health or less, both final stages get harder:
       - Mitch's stage 3 pauses Malocchio's laser during the turn and restarts it afterwards, switching to rapid fire.
       - Mike's stage 3 hides the 3D cursor during the turn. After it, cubes come more often and three tiles render at a time instead of two.
       - Gabe's stage 3 sends Gerald (his first car, an old Subaru Forester: `Gabe/Attacks/Gerald.gd`) away during the turn and has him drive back in after it. Gerald is his own thing, not a traffic car: drawn at twice the usual pixel size, with a side view (spinning wheels) and a head-on view that he switches to when he rises out of his summoning circle (headlights off, then blazing on), swings round, or revs before a charge (high beams flashing, shaking, steam). He hunts the player all over the screen, not just the arena, and hard: he chases with a car's momentum and every couple of seconds either revs and charges twice in a row to the edge of the screen, or (every other time) drives out away from the arena, does a burnout while a dashed tyre-track arc shows his path, and drifts along that arc through the middle of the arena, leaving skid marks. After either he cruises off briefly before hunting again. The round leaves stretches where it's just him, between the traffic and the apples. He drives off for the player's turn and is summoned again after it. When enraged he drives and charges harder, and the traffic and apples speed up.
       - Rafi's and Alex's stage 3 do the same with their tyres and records.
    4. **Power-up.** `Boss.on_stage_beaten()` calls `power_up()` once the second-to-last stage is beaten, so the boss shows its final look in that dialogue. Mitch switches to `stage3_idle`. Mike gets Blender's orange selection outline (`Assets/Shaders/SelectionOutline.gdshader`). Gabe turns menacing: JoJo's purple ã‚´ã‚´ã‚´ start popping up around him (`Gabe/Menacing.gd`). Rafi gets a red outline, from the same shader as Mike's. Alex's encore sets off confetti around him (`Alex/Confetti.gd`).
    5. **Stage beaten.** `_end_stage()` plays the boss's dialogue for the stage. Then `_next_stage()` runs the curtain transition and the next stage. After the last stage, `_boss_dies()` awaits `boss.die()` (the last hit and the pixel shatter) and changes to `next_scene`.
    
    **Node groups:**
    - `"defense"` (Player, BattleSquare): hidden and shown with the built-in `hide`/`show` around the player's turn.
    - `"environment"`: freed when the player dies.
    - `"player"`: lets Malocchio find the player without node paths.
    
    **Damage:** `Player.take_hit(damage)` is the only way to hurt the player. It respects the invincibility timer, and a hidden player (during their turn and the dialogue between stages) can't be hit.
    - Projectiles extend `Src/objects/Projectile.gd` (`class_name Projectile`, with a `damage` export) and sit on the "Projectiles" layer, which `ProjectileDetector` watches.
    
    
    ✓ • 893ms

## Assistant

I traced the story from the intro through all five fights and found the local Godot 4.7.2 executable. I’ll use it for headless checks and compare the scene wiring against the scripts, especially where combat switches turns or saves progress.

## Activity

    $ & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --fixed-fps 60 --path . --quit-after 10000; git status --short
    WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
       at: open_internal (drivers/windows/file_access_windows.cpp:105)
    ERROR: Failed to open log file for writing: NUL
       at: rotate_file (core/io/logger.cpp:169)
    Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
    
    WARNING: 6 ObjectDB instances were leaked at exit (run with `--verbose` for details).
       at: cleanup (core/object/object.cpp:2536)
    ERROR: 3 resources still in use at exit (run with --verbose for details).
       at: clear (core/io/resource.cpp:822)
    ✓ • 763ms

## Assistant

While the attack bar or dialogue is on screen, should movement keys still let the player reposition the hidden heart?
- Freeze the heart until defense resumes
- Allow hidden movement

If Accept is already held when the attack bar appears, should it immediately spend the turn for zero damage?
- Require a new press
- Keep the immediate strike

After defeating Alex, what should Restart on The End do?
- Return to the main menu
- Start the story from Mitch
- Replay Alex, as it does now

## Activity

    $ $files = git ls-files; $files.Count; Get-ChildItem Assets,.godot -Recurse -File | Measure-Object -Property Length -Sum; Get-ChildItem "$env:APPDATA\Godot\export_templates" -Name; Get-Content export_presets.cfg | Select-Object -First 13; & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --fixed-fps 60 --path . --help | Select-String "user|log|path|script|override|debug|write"; & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --fixed-fps 60 --path . --verbose --quit-after 1400 res://Src/Interface/MikeFight.tscn | Select-String 'Leaked|ERROR|deathmenu|attackbar|script error'
    1563
    
    
    Count    : 2839
    Average  :
    Sum      : 244679955
    Maximum  :
    Minimum  :
    Property : Length
    
    4.7.2.stable
    [runnable_presets]
    
    "Windows Desktop"="Windows Desktop"
    Web="Web"
    
    [preset.0]
    
    name="Windows Desktop"
    platform="Windows Desktop"
    dedicated_server=false
    custom_features=""
    export_filter="all_resources"
    include_filter="*.json,*.ico"
    IgnoreCase : True
    LineNumber : 6
    Line       :   C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64.exe [options]
                 [path to "project.godot" file]
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 9
    Line       :   R  Available in editor builds, debug export templates and release export templates.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 10
    Line       :   D  Available in editor builds and debug export templates only.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 11
    Line       :   X  Only available in editor builds, and export templates compiled with `disable_path_overrides=false`.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 22
    Line       :   --, ++                            R  Separator for user-provided arguments. Following arguments are not
                 used by the engine, but can be read from `OS.get_cmdline_user_args()`.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 25
    Line       :   --recovery-mode                   E  Start the editor in recovery mode, which disables features that
                 can typically cause startup crashes, such as tool scripts, editor plugins, GDExtension addons, and others.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 26
    Line       :   --debug-server <uri>              E  Start the editor debug server (<protocol>://<host/IP>[:port], e.g.
                 tcp://127.0.0.1:6007)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 27
    Line       :   --dap-port <port>                 E  Use the specified port for the GDScript Debug Adapter Protocol.
                 Recommended port range [1024, 49151].
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 28
    Line       :   --lsp-port <port>                 E  Use the specified port for the GDScript Language Server Protocol.
                 Recommended port range [1024, 49151].
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 32
    Line       :   --path <directory>                X  Path to a project (<directory> must contain a "project.godot"
                 file).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 33
    Line       :   --scene <path>                    X  Path or UID of a scene in the project that should be started.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 34
    Line       :   --main-pack <file>                X  Path to a pack (.pck) file to load.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 40
    Line       :   --audio-output-latency <ms>       R  Override audio output latency in milliseconds (default is 15 ms).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 47
    Line       :   --headless                        R  Enable headless mode (--display-driver headless --audio-driver
                 Dummy). Useful for servers and with --script.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 48
    Line       :   --log-file <file>                 R  Write output/error log to the specified path instead of the
                 default location defined by the project.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 49
    Line       :                                        <file> path should be absolute or relative to the project
                 directory.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 50
    Line       :   --write-movie <file>              R  Write a video to the specified path (usually with .avi or .png
                 extension).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 53
    Line       :                                        --quit-after can be used to specify the number of frames to write.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 69
    Line       : Debug options:
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 70
    Line       :   -d, --debug                       R  Debug (local stdout debugger).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 72
    Line       :   --ignore-error-breaks             R  If debugger is connected, prevents sending error breakpoints.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 73
    Line       :   --profiling                       R  Enable profiling in the script debugger.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 75
    Line       :   --gpu-validation                  R  Enable graphics API validation layers for debugging.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 77
    Line       :   --generate-spirv-debug-info       R  Generate SPIR-V debug information (Vulkan only). This allows
                 source-level shader debugging with RenderDoc.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 80
    Line       :   --remote-debug <uri>              R  Remote debug (<protocol>://<host/IP>[:<port>], e.g.
                 tcp://127.0.0.1:6007).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 82
    Line       :   --debug-collisions                D  Show collision shapes when running the scene.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 83
    Line       :   --debug-paths                     D  Show path lines when running the scene.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 84
    Line       :   --debug-navigation                D  Show navigation polygons when running the scene.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 85
    Line       :   --debug-avoidance                 D  Show navigation avoidance debug visuals when running the scene.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 86
    Line       :   --debug-stringnames               D  Print all StringName allocations to stdout when the engine quits.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 87
    Line       :   --debug-canvas-item-redraw        D  Display a rectangle each time a canvas item requests a redraw
                 (useful to troubleshoot low processor mode).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 91
    Line       :   --disable-vsync                   R  Forces disabling of vertical synchronization, even if enabled in
                 the project settings. Does not override driver-level V-Sync enforcement.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 92
    Line       :   --disable-render-loop             R  Disable render loop so rendering only occurs when called
                 explicitly from script.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 100
    Line       :   -s, --script <script>             X  Run a script.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 102
    Line       :   --check-only                      X  Only parse for errors and quit (use with --script).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 104
    Line       :   --export-release <preset> <path>  E  Export the project in release mode using the given preset and
                 output path. The preset name should match one defined in "export_presets.cfg".
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 105
    Line       :                                        <path> should be absolute or relative to the project directory,
                 and include the filename for the binary (e.g. "builds/game.exe").
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 107
    Line       :   --export-debug <preset> <path>    E  Export the project in debug mode using the given preset and output
                 path. See --export-release description for other considerations.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 108
    Line       :   --export-pack <preset> <path>     E  Export the project data only using the given preset and output
                 path. The <path> extension determines whether it will be in PCK or ZIP format.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 109
    Line       :   --export-patch <preset> <path>    E  Export pack with changed files only. See --export-pack description
                 for other considerations.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 110
    Line       :   --patches <paths>                 E  List of patches to use with --export-patch. The list is
                 comma-separated.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 111
    Line       :   --install-android-build-template  E  Install the Android build template. Used in conjunction with
                 --export-release or --export-debug.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 116
    Line       :   --doctool [path]                  E  Dump the engine API reference to the given <path> (defaults to
                 current directory) in XML format, merging if existing files are found.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 119
    Line       :   --gdscript-docs <path>            E  Rather than dumping the engine API, generate API reference from
                 the inline documentation in the GDScript files found in <path> (used with --doctool).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 120
    Line       :   --build-solutions                 E  Build the scripting solutions (e.g. for C# projects). Implies
                 --editor and requires a valid project to edit.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 125
    Line       :   --validate-extension-api <path>   E  Validate an extension API file dumped (with one of the two
                 previous options) from a previous version of the engine to ensure API compatibility.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 128
    Line       :   --benchmark-file <path>           E  Benchmark the run time and save it to a given file in JSON format.
                 The path should be absolute.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : user|log|path|script|override|debug|write
    Context    :
    Matches    : {0}
    
    WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
       at: open_internal (drivers/windows/file_access_windows.cpp:105)
    ERROR: Failed to open log file for writing: NUL
       at: rotate_file (core/io/logger.cpp:169)
    IgnoreCase : True
    LineNumber : 23
    Line       : Loading resource: res://Src/Interface/AttackBar.tscn remapped: res://Src/Interface/AttackBar.tscn
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 24
    Line       : Loading resource: res://Src/Interface/AttackBar.gd remapped: res://Src/Interface/AttackBar.gd
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 25
    Line       : Completed load for: 'res://Src/Interface/AttackBar.gd' remapped 'res://Src/Interface/AttackBar.gd' at
                 thread -1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 29
    Line       : Completed load for: 'res://Src/Interface/AttackBar.tscn' remapped 'res://Src/Interface/AttackBar.tscn' at
                 thread -1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 477
    Line       : ERROR: 9 RID allocations of type 'PN13RendererDummy14TextureStorage12DummyTextureE' were leaked at exit.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 478
    Line       : ERROR: 2 RID allocations of type 'PN18TextServerAdvanced12FontAdvancedE' were leaked at exit.
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 479
    Line       : Leaked instance: GDScriptNativeClass:9223372042072490269 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 480
    Line       : Leaked instance: GDScriptNativeClass:9223372042223485222 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 481
    Line       : Leaked instance: GDScriptNativeClass:9223372042844242251 - Reference count: 2
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 482
    Line       : Leaked instance: GDScriptNativeClass:9223372043079123289 - Reference count: 2
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 483
    Line       : Leaked instance: GDScriptNativeClass:9223372043179786591 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 484
    Line       : Leaked instance: GDScriptNativeClass:9223372043716657535 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 485
    Line       : Leaked instance: GDScriptNativeClass:9223372043867652488 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 486
    Line       : Leaked instance: GDScriptNativeClass:9223372044052201875 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 487
    Line       : Leaked instance: GDScriptNativeClass:9223372044337414564 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 488
    Line       : Leaked instance: GDScriptNativeClass:9223372044589072819 - Reference count: 3
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 489
    Line       : Leaked instance: GDScriptNativeClass:9223372048414278295 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 490
    Line       : Leaked instance: GDScriptNativeClass:9223372049655792353 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 491
    Line       : Leaked instance: GDScriptNativeClass:9223372049672569570 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 492
    Line       : Leaked instance: GDScriptNativeClass:9223372052809909149 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 493
    Line       : Leaked instance: GDScriptNativeClass:9223372053581661131 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 494
    Line       : Leaked instance: GDScriptNativeClass:9223372053598438348 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 495
    Line       : Leaked instance: GDScriptNativeClass:9223372055645258822 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 496
    Line       : Leaked instance: GDScriptNativeClass:9223372055863362643 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 497
    Line       : Leaked instance: GDScript:9223372064268748252 - Reference count: 2
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 498
    Line       : Leaked instance: Image:9223372103409993181 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 499
    Line       : Leaked instance: GDScript:9223372064671401440 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 500
    Line       : Leaked instance: CompressedTexture2D:9223372065661257185 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 501
    Line       : Leaked instance: GDScript:9223372065006945762 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 502
    Line       : Leaked instance: FontVariation:9223372065342490083 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 503
    Line       : Leaked instance: PackedScene:9223372065359267300 - Reference count: 2
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 504
    Line       : Leaked instance: FontFile:9223372065292158437 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 505
    Line       : Leaked instance: SceneState:9223372065376044518 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 506
    Line       : Leaked instance: CompressedTexture2D:9223372065929692647 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 507
    Line       : Leaked instance: Image:9223372065761920488 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 508
    Line       : Leaked instance: GDScript:9223372069385799145 - Reference count: 2
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 509
    Line       : Leaked instance: Image:9223372066013578731 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 510
    Line       : Leaked instance: GDScript:9223372066332345837 - Reference count: 2
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 511
    Line       : Leaked instance: FontFile:9223372066198128110 - Reference count: 3
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 512
    Line       : Leaked instance: CompressedTexture2D:9223372066734999024 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 513
    Line       : Leaked instance: Animation:9223372068916037105 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 514
    Line       : Leaked instance: Image:9223372066818885106 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 515
    Line       : Leaked instance: CompressedTexture2D:9223372067070543347 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 516
    Line       : Leaked instance: Image:9223372067154429428 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 517
    Line       : Leaked instance: CompressedTexture2D:9223372067406087669 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 518
    Line       : Leaked instance: Image:9223372067489973750 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 519
    Line       : Leaked instance: CompressedTexture2D:9223372067741631991 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 520
    Line       : Leaked instance: Image:9223372067825518072 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 521
    Line       : Leaked instance: CompressedTexture2D:9223372068077176313 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 522
    Line       : Leaked instance: Image:9223372068161062394 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 523
    Line       : Leaked instance: GDScript:9223372068312057339 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 524
    Line       : Leaked instance: AudioStreamWAV:9223372068865705468 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 525
    Line       : Leaked instance: FontVariation:9223372068932814333 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 526
    Line       : Leaked instance: FontVariation:9223372068949591550 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 527
    Line       : Leaked instance: FontVariation:9223372068966368767 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 528
    Line       : Leaked instance: PackedScene:9223372068983145984 - Reference count: 2
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 529
    Line       : Leaked instance: SceneState:9223372068999923201 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 530
    Line       : Leaked instance: AudioStreamPlaybackOggVorbis:9223372103695206040 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 531
    Line       : Leaked instance: OggPacketSequencePlayback:9223372103711983257 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 532
    Line       : Leaked instance: OggPacketSequence:9223372102067816155 - Reference count: 3
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 533
    Line       : Leaked instance: AudioStreamOggVorbis:9223372102084593372 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 534
    Line       : Leaked instance: Image:9223372118224275296 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 535
    Line       : Leaked instance: ImageTexture:9223372118442379113 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 536
    Line       : Leaked instance: Image:9223372118459156331 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 537
    Line       : Leaked instance: ImageTexture:9223372118475933548 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 538
    Line       : Leaked instance: Image:9223372118492710765 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 539
    Line       : Leaked instance: Image:9223372135672580343 - Reference count: 1
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 540
    Line       : Hint: Leaked instances typically happen when nodes are removed from the scene tree (with
                 `remove_child()`) but not freed (with `free()` or `queue_free()`).
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 542
    Line       : Resource still in use: res://Src/Interface/AttackBar.gd (GDScript)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 544
    Line       : Resource still in use: res://Src/Interface/AttackBar.tscn::FontVariation_rating (FontVariation)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 545
    Line       : Resource still in use: res://Src/Interface/AttackBar.tscn (PackedScene)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 562
    Line       : Resource still in use: res://Src/Interface/Menus/DeathMenu.gd (GDScript)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 606
    Line       : Orphan StringName: res://Src/Interface/Menus/DeathMenu.gd (static: 0, total: 4)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 637
    Line       : Orphan StringName: AttackBarScene (static: 0, total: 2)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 644
    Line       : Orphan StringName: "Src/Interface/AttackBar.gd" (static: 0, total: 1)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    WARNING: 61 ObjectDB instances were leaked at exit (run with `--verbose` for details).
       at: cleanup (core/object/object.cpp:2536)
    ERROR: 25 resources still in use at exit.
       at: clear (core/io/resource.cpp:817)
    IgnoreCase : True
    LineNumber : 773
    Line       : Orphan StringName: res://Src/Interface/AttackBar.gd (static: 0, total: 12)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 808
    Line       : Orphan StringName: DeathMenu (static: 0, total: 3)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    IgnoreCase : True
    LineNumber : 818
    Line       : Orphan StringName: AttackBar (static: 0, total: 1)
    Filename   : InputStream
    Path       : InputStream
    Pattern    : Leaked|ERROR|deathmenu|attackbar|script error
    Context    :
    Matches    : {0}
    
    
    
    ✓ • 1.77s

## Activity

    $ git ls-files -z
    .gitattributes.gitignore.import/1.ogg-4cc426032965bd0e2fb2859a769e6dc9.md5.import/1.wav-a38abd0732e5e53f1fea1224695d597c.md5.import/1.wav-a38abd0732e5e53f1fea1224695d597c.sample.import/AttackBar.png-34a428924bda893441afc268cf5795a1.md5.import/AttackBar.png-34a428924bda893441afc268cf5795a1.stex.import/BarBackground.png-703ddf21a2eb9b91b6fd764ea7997bb0.md5.import/BarBackground.png-703ddf21a2eb9b91b6fd764ea7997bb0.stex.import/BarBackground.png-9119662d40af98f9b45473beb2bd32d1.md5.import/BarBackground.png-9119662d40af98f9b45473beb2bd32d1.stex.import/BarBackground.png-ec8da2983b268eb952919cb06857c051.md5.import/BarBackground.png-ec8da2983b268eb952919cb06857c051.stex.import/Beam.png-92c1f22e7449c2e5d1db8ebb9327d2aa.md5.import/Beam.png-92c1f22e7449c2e5d1db8ebb9327d2aa.stex.import/Beam.png-a046b1ace4bb388aec712986bc209f7b.md5.import/Beam.png-a046b1ace4bb388aec712986bc209f7b.stex.import/Begin.png-017753c833e99c13e0a2e7258fad061b.md5.import/Begin.png-017753c833e99c13e0a2e7258fad061b.stex.import/Begin.png-f82b87951b50dadf86cd3be7c0839721.md5.import/Begin.png-f82b87951b50dadf86cd3be7c0839721.stex.import/Bottle Break.wav-b5b585cf571644f80f961e9a2ccc256b.md5.import/Bottle Break.wav-b5b585cf571644f80f961e9a2ccc256b.sample.import/EndGameTheme.wav-f29a46bb5c7dd17d948e8bdc83010776.md5.import/EndGameTheme.wav-f29a46bb5c7dd17d948e8bdc83010776.sample.import/HP.png-42fb6619d957beccb290b07c6c59eb5b.md5.import/HP.png-b1880d254678625140a8732c6bb91d66.md5.import/HP.png-b1880d254678625140a8732c6bb91d66.stex.import/HealthBarBackground.png-19e53f3f12a72fa06a58048e83bfd7d1.md5.import/HealthBarBackground.png-19e53f3f12a72fa06a58048e83bfd7d1.stex.import/HealthBarBackground.png-8e0e6a5d27b4faf98b758732f153f9b8.md5.import/HealthBarBackground.png-8e0e6a5d27b4faf98b758732f153f9b8.stex.import/HealthBarFill.png-aef7bac3b54a815db8eff2373c5a8537.md5.import/HealthBarFill.png-aef7bac3b54a815db8eff2373c5a8537.stex.import/HealthBarFill.png-fdfc926b800b38957bd56e62db477c07.md5.import/HealthBarFill.png-fdfc926b800b38957bd56e62db477c07.stex.import/HeartBreak.wav-4d02a62fbcb6e9871ebf156294b426c7.md5.import/HeartBreak.wav-4d02a62fbcb6e9871ebf156294b426c7.sample.import/Indicator.png-74151ad4fec335bf602d52bb1a82c875.md5.import/Indicator.png-74151ad4fec335bf602d52bb1a82c875.stex.import/Item 3-1.png.png-5ad9ea62f9a86ead2437281728f12b3f.md5.import/Item 3-1.png.png-5ad9ea62f9a86ead2437281728f12b3f.stex.import/Item 3-1.png.png-95fa694e481f075d5e4b8f5c6f3a8921.md5.import/Item 3-1.png.png-95fa694e481f075d5e4b8f5c6f3a8921.stex.import/Item 3-1.png.png-fd8f6d57c2d922973d541e7f4c4a0564.md5.import/Item 3-1.png.png-fd8f6d57c2d922973d541e7f4c4a0564.stex.import/LeftHeart.png-27ee20ab0919c0204d8b8de7830aac1b.md5.import/LeftHeart.png-27ee20ab0919c0204d8b8de7830aac1b.stex.import/LeftHeart.png-2db5eb4b041b76afb77f34ddad95449d.md5.import/LeftHeart.png-2db5eb4b041b76afb77f34ddad95449d.stex.import/Malocchio.png-ccd7492362a042430a3e18db44468b4b.md5.import/MalocchioSide.png-748242b15e1ec3c474b34372f3e2792a.md5.import/MalocchioSpriteSheet.png-605b5a763d426fd0b9d96d1d3f1991a0.md5.import/MalocchioSpriteSheet.png-605b5a763d426fd0b9d96d1d3f1991a0.stex.import/MalocchioSpriteSheet.png-723af35643c05d5995e2acec655540f8.md5.import/MalocchioSpriteSheet.png-723af35643c05d5995e2acec655540f8.stex.import/MeagaLaser.png-3eb3c8e9f8fd4fba5c9119957fee6e17.md5.import/MeagaLaser.png-bff5d2810547925b4fbadd1d1392de65.md5.import/MitchSoundTrack.ogg-b872473ee6e8d1cac17e967da2e4b530.md5.import/MitchSoundTrack.ogg-b872473ee6e8d1cac17e967da2e4b530.oggstr.import/Mitch_head.png-bade7795dde538a7e46c991df5e92273.md5.import/Mitch_head.png-bade7795dde538a7e46c991df5e92273.stex.import/Mitch_hip.png-2c04a870ceb42a333b10a0f6dbc7ac06.md5.import/Mitch_hip.png-2c04a870ceb42a333b10a0f6dbc7ac06.stex.import/Mitch_left_foot.png-0fdfa45206d3675001c5d5d50589c97f.md5.import/Mitch_left_foot.png-0fdfa45206d3675001c5d5d50589c97f.stex.import/Mitch_left_shin.png-8dc1ffd7c72b15b8390efa006cdbf94d.md5.import/Mitch_left_shin.png-8dc1ffd7c72b15b8390efa006cdbf94d.stex.import/Mitch_left_thigh.png-2faf49b8ec696486833bb2d109861a38.md5.import/Mitch_left_thigh.png-2faf49b8ec696486833bb2d109861a38.stex.import/Mitch_leg.png-7aed9ddda54ed4aadc99345027d13af5.md5.import/Mitch_leg.png-7aed9ddda54ed4aadc99345027d13af5.stex.import/Mitch_leg.png-a510f6860790456c9ff5e49e2a87660b.md5.import/Mitch_leg.png-a510f6860790456c9ff5e49e2a87660b.stex.import/Mitch_right_foot.png-1f89cb4b8e7dad8eada5fd475530cb6a.md5.import/Mitch_right_foot.png-1f89cb4b8e7dad8eada5fd475530cb6a.stex.import/Mitch_right_shin.png-beb3d7233a21f6a5ce45f156d5fafe99.md5.import/Mitch_right_shin.png-beb3d7233a21f6a5ce45f156d5fafe99.stex.import/Mitch_right_thigh.png-d74a04679be2ef802926c60b7538d44c.md5.import/Mitch_right_thigh.png-d74a04679be2ef802926c60b7538d44c.stex.import/One Man Symphony - Royalty Free Soundtrack Collection - 02 Loading Menu-Screen Theme Version II (online-audio-converter.com).wav-1b30efeeb006635cf07bf982d3c2bc39.md5.import/One Man Symphony - Royalty Free Soundtrack Collection - 02 Loading Menu-Screen Theme Version II (online-audio-converter.com).wav-1c94bf640b0168d1d3d86d253b2765e1.md5.import/One Man Symphony - Royalty Free Soundtrack Collection - 02 Loading Menu-Screen Theme Version II (online-audio-converter.com).wav-1c94bf640b0168d1d3d86d253b2765e1.sample.import/One Man Symphony - Royalty Free Soundtrack Collection - 02 Loading Menu-Screen Theme Version II (online-audio-converter.com).wav-edcbaa56552c02109828e05eec6bfe7e.md5.import/One Man Symphony - Royalty Free Soundtrack Collection - 02 Loading Menu-Screen Theme Version II (online-audio-converter.com).wav-edcbaa56552c02109828e05eec6bfe7e.sample.import/One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX) (online-audio-converter.com).wav-c32555c6b53212a2c709a6c192eb9e9d.md5.import/One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX) (online-audio-converter.com).wav-c32555c6b53212a2c709a6c192eb9e9d.sample.import/One Man Symphony - Royalty Free Soundtrack Collection - 142 Random Noise 5 (SFX) (online-audio-converter.com).wav-9d8af39f8f3a9bcd7ea3bc9fddcc41cc.md5.import/One Man Symphony - Royalty Free Soundtrack Collection - 142 Random Noise 5 (SFX) (online-audio-converter.com).wav-9d8af39f8f3a9bcd7ea3bc9fddcc41cc.sample.import/One Man Symphony - Royalty Free Soundtrack Collection - 47 Beat 01 (online-audio-converter.com).ogg-81db6a4d630769e8219351c27d338481.md5.import/One Man Symphony - Royalty Free Soundtrack Collection - 47 Beat 01 (online-audio-converter.com).ogg-81db6a4d630769e8219351c27d338481.oggstr.import/One Man Symphony - Royalty Free Soundtrack Collection - 47 Beat 01 (online-audio-converter.com).ogg-eb062374a463a3d473bf27c1f5f52277.md5.import/One Man Symphony - Royalty Free Soundtrack Collection - 47 Beat 01 (online-audio-converter.com).ogg-eb062374a463a3d473bf27c1f5f52277.oggstr.import/PaintBrush.png-0f0f5c9be66eed663e4e6a151f91a1ba.md5.import/PaintBrush.png-0f0f5c9be66eed663e4e6a151f91a1ba.stex.import/PaintBrush.png-c339901f6cf909f57fb9aa7b257232f1.md5.import/PaintBrush.png-c339901f6cf909f57fb9aa7b257232f1.stex.import/RedBar.png-80cab19217733b27d4fda5dfbd9250fe.md5.import/RightHeart.png-0d5db66e72a0141fcbadc8cfde9708fa.md5.import/RightHeart.png-0d5db66e72a0141fcbadc8cfde9708fa.stex.import/RightHeart.png-7fcdeaceaa33b2e8eaa1b562e0b8b459.md5.import/RightHeart.png-7fcdeaceaa33b2e8eaa1b562e0b8b459.stex.import/bullet005.0000.png-34931f7d01f49f0a6b95ddde3b53f6e7.md5.import/bullet005.0000.png-3a221778444343002f531f8ed9126dea.md5.import/bullet005.0000.png-3a221778444343002f531f8ed9126dea.stex.import/bullet005.0000.png-e63fc8a58724c80066af0f66ec7e84dc.md5.import/bullet005.0000.png-e63fc8a58724c80066af0f66ec7e84dc.stex.import/bullet005.0001.png-5511c73d8a5a0edca42f9d2ab2f103cd.md5.import/bullet005.0002.png-73f089325661669ce28b05ea6b0a27a8.md5.import/bullet005.0003.png-6d6bbfbda86d9b8def8a9755a31f45ee.md5.import/bullet005.0004.png-1a57dbe0da42240dc194baa079bc3580.md5.import/bullet005.0005.png-72e45cf6379807b3557eb0b75e47f9e1.md5.import/bullet005.0006.png-d97339e615497cc4c43d027d3803a334.md5.import/bullet005.0007.png-d1041dc7ad318f8edbc4a859960153f6.md5.import/bullet005_48px_8.png-b4b62761c0c8abb6238292138e2d7e25.md5.import/bullet006.0000.png-c6f5c4257510a85502827f7d4db8075e.md5.import/bullet006.0001.png-28d541407bfa511aaba4f7246e10670c.md5.import/bullet006.0002.png-7006f63a88d64b2ba9be04db3c2ca1a8.md5.import/bullet006.0003.png-ec6a23cff2b84562df3f760bf9c5083d.md5.import/bullet006.0004.png-981ea272606916d5ef54fe737fa3772e.md5.import/bullet006.0005.png-e6aa8bbdf3828dd09f944532da5469ab.md5.import/bullet006.0006.png-a97f15e73957445148f3e0e3143f0ae5.md5.import/bullet006.0007.png-143c5ceda8ab2ca0cb9a8c32e3ffcf7f.md5.import/bullet006_48px_8.png-d97d35de5621af71df16a52118052839.md5.import/gBot_arm_l.png-93ffd4d5f8f10fd00d49b4b86f5d3294.md5.import/gBot_arm_l.png-93ffd4d5f8f10fd00d49b4b86f5d3294.stex.import/gBot_arm_r.png-5dbe68126e6a223100f28fd460abd006.md5.import/gBot_arm_r.png-5dbe68126e6a223100f28fd460abd006.stex.import/gBot_body.png-4089e69dd555090d8a99e41e4791e25d.md5.import/gBot_body.png-4089e69dd555090d8a99e41e4791e25d.stex.import/gBot_complete.png-1ec336a9b720858d736bdf50fc1b8880.md5.import/gBot_complete.png-1ec336a9b720858d736bdf50fc1b8880.stex.import/gBot_foot_l.png-e33713d800527d1cc06ba484a64441ad.md5.import/gBot_foot_l.png-e33713d800527d1cc06ba484a64441ad.stex.import/gBot_foot_r.png-b60ea82c3318d1051b1d2ae7e6d4f338.md5.import/gBot_foot_r.png-b60ea82c3318d1051b1d2ae7e6d4f338.stex.import/gBot_forearm_l.png-0c8b1743536b9302d21ecae5caf76575.md5.import/gBot_forearm_l.png-0c8b1743536b9302d21ecae5caf76575.stex.import/gBot_forearm_r.png-d020e2629551c38947aa5d9be3c9bfdc.md5.import/gBot_forearm_r.png-d020e2629551c38947aa5d9be3c9bfdc.stex.import/gBot_head.png-5b8b9c4a66e4367adc115b51c81b82c9.md5.import/gBot_head.png-5b8b9c4a66e4367adc115b51c81b82c9.stex.import/gBot_hip.png-e18cc55e770b81b271f9a52e9b7d4821.md5.import/gBot_hip.png-e18cc55e770b81b271f9a52e9b7d4821.stex.import/gBot_jaw.png-164dc2476f85aca3ffd59b2554c107b4.md5.import/gBot_jaw.png-164dc2476f85aca3ffd59b2554c107b4.stex.import/gBot_leg_l.png-dd028368c324f074e7fc89aa204c224b.md5.import/gBot_leg_l.png-dd028368c324f074e7fc89aa204c224b.stex.import/gBot_leg_r.png-4e911ac43e2767898936431c356899f8.md5.import/gBot_leg_r.png-4e911ac43e2767898936431c356899f8.stex.import/gBot_shin_l.png-b511ea3276dc6f9e0013fbee44d358ea.md5.import/gBot_shin_l.png-b511ea3276dc6f9e0013fbee44d358ea.stex.import/gBot_shin_r.png-33ab4d653e5518b9a972deb57a39e719.md5.import/gBot_shin_r.png-33ab4d653e5518b9a972deb57a39e719.stex.import/icon.png-1ada42475fe106c59fb9885a73678c1a.md5.import/icon.png-1ada42475fe106c59fb9885a73678c1a.stex.import/icon.png-487276ed1e3a0c39cad0279d744ee560.md5.import/icon.png-b9450fb2459f5b277908511db3d050dd.md5.import/icon.png-b9450fb2459f5b277908511db3d050dd.stex.import/icon.png-ec880de02d5dab0aa15458af9d6c53ed.md5.import/icon.png-ec880de02d5dab0aa15458af9d6c53ed.stex.import/laser1.wav-8fd0fd82e2d2709e70d2e57de427bb3e.md5.import/laser1.wav-8fd0fd82e2d2709e70d2e57de427bb3e.sample.import/laser2.wav-f274251ecf3b7f8c0b94d2d6c254242f.md5.import/laser2.wav-f274251ecf3b7f8c0b94d2d6c254242f.sample.import/laser3.wav-88f488d52ff763039754bc3c16594650.md5.import/laser3.wav-88f488d52ff763039754bc3c16594650.sample.import/laser4.wav-1b4dd50542fb2f1a2ff78d2a601c2397.md5.import/laser4.wav-1b4dd50542fb2f1a2ff78d2a601c2397.sample.import/mitch-sprite.png-5809363b1de4f3e04d277f6491830b86.md5.import/mitch-sprite.png-5809363b1de4f3e04d277f6491830b86.stex.import/mitch-sprite.png-d0e9d188bc15c01a38bb25795a539530.md5.import/mitch-sprite.png-d0e9d188bc15c01a38bb25795a539530.stex.import/mitch_torso.png-eb81d53c44f0b108ab800d92726a4032.md5.import/mitch_torso.png-eb81d53c44f0b108ab800d92726a4032.stex.import/swish-7.wav-592429b5989d0d93e727519047c5fafb.md5.import/swish-7.wav-97192e558981da405ec34bae53bce701.md5.import/swish-7.wav-97192e558981da405ec34bae53bce701.sample.import/swish8mod.wav-0ae32b6ad673ba68fb29bc29d33d3706.md5.import/swish8mod.wav-0ae32b6ad673ba68fb29bc29d33d3706.sample.vscode/launch.json.vscode/settings.jsonAssets/Krank_sounds/krank_sounds/krank_sounds/industry/anchor_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/anchor_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/exit.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/exit.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/link.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/link.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_off.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_off.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_on.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_on.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_start.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_start.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/part.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/part.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/unlink.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/unlink.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/industry/wall.wavAssets/Krank_sounds/krank_sounds/krank_sounds/industry/wall.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/menu/exit.wavAssets/Krank_sounds/krank_sounds/krank_sounds/menu/exit.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/menu/part.wavAssets/Krank_sounds/krank_sounds/krank_sounds/menu/part.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/menu/wall.wavAssets/Krank_sounds/krank_sounds/krank_sounds/menu/wall.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/anchor_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/anchor_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/exit.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/exit.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/link.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/link.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_off.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_off.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_on.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_on.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_start.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_start.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/part.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/part.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/unlink.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/unlink.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/space/wall.wavAssets/Krank_sounds/krank_sounds/krank_sounds/space/wall.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/anchor_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/anchor_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/exit.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/exit.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/link.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/link.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_off.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_off.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_on.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_on.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_start.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_start.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/part.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/part.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/unlink.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/unlink.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/summer/wall.wavAssets/Krank_sounds/krank_sounds/krank_sounds/summer/wall.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/anchor_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/anchor_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/exit.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/exit.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/link.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/link.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_action.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_action.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_off.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_off.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_on.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_on.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_start.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_start.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/part.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/part.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/unlink.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/unlink.wav.importAssets/Krank_sounds/krank_sounds/krank_sounds/water/wall.wavAssets/Krank_sounds/krank_sounds/krank_sounds/water/wall.wav.importAssets/PracAnim/Node2D.gdAssets/PracAnim/Node2D.gd.uidAssets/PracAnim/ShaderTester.gdAssets/PracAnim/ShaderTester.gd.uidAssets/PracAnim/ShaderTester.tscnAssets/PracAnim/gBot_arm_l.pngAssets/PracAnim/gBot_arm_l.png.importAssets/PracAnim/gBot_arm_r.pngAssets/PracAnim/gBot_arm_r.png.importAssets/PracAnim/gBot_body.pngAssets/PracAnim/gBot_body.png.importAssets/PracAnim/gBot_complete.pngAssets/PracAnim/gBot_complete.png.importAssets/PracAnim/gBot_foot_l.pngAssets/PracAnim/gBot_foot_l.png.importAssets/PracAnim/gBot_foot_r.pngAssets/PracAnim/gBot_foot_r.png.importAssets/PracAnim/gBot_forearm_l.pngAssets/PracAnim/gBot_forearm_l.png.importAssets/PracAnim/gBot_forearm_r.pngAssets/PracAnim/gBot_forearm_r.png.importAssets/PracAnim/gBot_head.pngAssets/PracAnim/gBot_head.png.importAssets/PracAnim/gBot_hip.pngAssets/PracAnim/gBot_hip.png.importAssets/PracAnim/gBot_jaw.pngAssets/PracAnim/gBot_jaw.png.importAssets/PracAnim/gBot_leg_l.pngAssets/PracAnim/gBot_leg_l.png.importAssets/PracAnim/gBot_leg_r.pngAssets/PracAnim/gBot_leg_r.png.importAssets/PracAnim/gBot_pieces.pngAssets/PracAnim/gBot_pieces.png.importAssets/PracAnim/gBot_shin_l.pngAssets/PracAnim/gBot_shin_l.png.importAssets/PracAnim/gBot_shin_r.pngAssets/PracAnim/gBot_shin_r.png.importAssets/Shaders/BodySprites.tscnAssets/Shaders/CurtainColorRect.tscnAssets/Shaders/Malocchio.tresAssets/Shaders/Monochrome.gdshaderAssets/Shaders/Monochrome.gdshader.uidAssets/Shaders/Monochrome.tresAssets/Shaders/SelectionOutline.gdshaderAssets/Shaders/SelectionOutline.gdshader.uidAssets/Shaders/ShockWave.gdshaderAssets/Shaders/ShockWave.gdshader.uidAssets/Sound/65516_iscence_deep-bass-wave-130 (online-audio-converter.com).wavAssets/Sound/65516_iscence_deep-bass-wave-130 (online-audio-converter.com).wav.importAssets/Sound/Caketown.oggAssets/Sound/Caketown.ogg.importAssets/Sound/Dialogue_blip.wavAssets/Sound/Dialogue_blip.wav.importAssets/Sound/EndGameTheme.wavAssets/Sound/EndGameTheme.wav.importAssets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ambient Style/Ove Melaa - Psycho Behind The Keys.mp3Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ambient Style/Ove Melaa - Psycho Behind The Keys.mp3.importAssets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Heaven Sings.mp3Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Heaven Sings.mp3.importAssets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Theme Crystalized .mp3Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Theme Crystalized .mp3.importAssets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Times.mp3Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Times.mp3.importAssets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Dark.oggAssets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Dark.ogg.importAssets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - High Stakes,Low Chances.mp3Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - High Stakes,Low Chances.mp3.importAssets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Italo Unlimited.mp3Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Italo Unlimited.mp3.importAssets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Power Of Thy YES.mp3Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Power Of Thy YES.mp3.importAssets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Super Ninja Assasin.mp3Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Super Ninja Assasin.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/Ove Melaa - DrumLoop 1 64BPM.mp3Assets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/Ove Melaa - DrumLoop 1 64BPM.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/Ove Melaa - DrumLoop 1.mp3Assets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/Ove Melaa - DrumLoop 1.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Dark Loop.oggAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Dark Loop.ogg.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop A.oggAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop A.ogg.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop B.oggAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop B.ogg.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Supa Powa Loop A.mp3Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Supa Powa Loop A.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - They Ate My Family.mp3Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - They Ate My Family.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Tube Ambient Loop.oggAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Tube Ambient Loop.ogg.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Whoozer.mp3Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Whoozer.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa -Supa Powa C.mp3Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa -Supa Powa C.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/Ove Melaa Supa Powa Loop B.mp3Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa Supa Powa Loop B.mp3.importAssets/Sound/EssentialGameAudiopack/Loops/OveMelaa - Trance Bit Bit Loop.oggAssets/Sound/EssentialGameAudiopack/Loops/OveMelaa - Trance Bit Bit Loop.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/01.mp3Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/01.mp3.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/01.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/01.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/02.mp3Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/02.mp3.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/02.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/02.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/03.mp3Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/03.mp3.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/03.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/03.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/01.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/01.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/02.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/02.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/03.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/03.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/04.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/04.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/05.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/05.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/06.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/06.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/07.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/07.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/08.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/08.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/09.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/09.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/10.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/10.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/100.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/101.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/101.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/102.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/102.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/103.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/103.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/104.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/104.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/105.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/105.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/106.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/106.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/107.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/107.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/108.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/108.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/109.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/109.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/11.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/11.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/110.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/110.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/111.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/111.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/12.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/12.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/13.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/13.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/14.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/14.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/15.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/15.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/16.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/16.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/17.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/17.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/18.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/18.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/19.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/19.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/20.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/20.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/21.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/21.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/22.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/22.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/23.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/23.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/24.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/24.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/25.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/25.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/26.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/26.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/27.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/27.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/28.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/28.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/29.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/29.ogg.importAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/30.oggAssets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/File
    ... command output truncated for persistence ...
    und Effects/AbstractPackSFX/Files/AbstractSfx/51.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/51.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/52.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/52.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/53.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/53.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/54.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/54.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/55.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/55.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/56.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/56.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/57.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/57.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/58.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/58.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/59.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/59.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/60.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/60.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/61.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/61.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/62.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/62.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/63.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/63.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/64.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/64.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/65.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/65.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/66.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/66.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/67.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/67.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/68.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/68.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/69.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/69.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/70.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/70.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/71.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/71.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/72.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/72.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/73.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/73.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/74.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/74.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/75.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/75.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/76.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/76.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/77.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/77.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/78.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/78.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/79.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/79.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/80.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/80.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/81.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/81.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/82.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/82.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/83.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/83.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/84.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/84.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/85.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/85.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/86.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/86.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/87.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/87.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/88.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/88.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/89.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/89.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/90.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/90.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/91.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/91.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/92.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/92.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/93.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/93.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/94.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/94.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/95.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/95.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/96.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/96.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/97.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/97.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/98.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/98.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/99.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/99.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/appleeat.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/appleeat.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/click.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/click.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/door.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/door.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/gem.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/gem.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/key.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/key.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/lvlup.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/lvlup.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/pot.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/pot.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/potpickup.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/potpickup.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/s_gem.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/s_gem.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/swhit.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/swhit.ogg.importAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/win.oggAssets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/win.ogg.importAssets/Sound/SFX/Fire.wavAssets/Sound/SFX/Fire.wav.importAssets/Sound/SFX/HeartBreak.wavAssets/Sound/SFX/HeartBreak.wav.importAssets/Sound/SFX/Laser Sounds/laser1.wavAssets/Sound/SFX/Laser Sounds/laser1.wav.importAssets/Sound/SFX/Laser Sounds/laser2.wavAssets/Sound/SFX/Laser Sounds/laser2.wav.importAssets/Sound/SFX/Laser Sounds/laser3.wavAssets/Sound/SFX/Laser Sounds/laser3.wav.importAssets/Sound/SFX/Laser Sounds/laser4.wavAssets/Sound/SFX/Laser Sounds/laser4.wav.importAssets/Sound/SFX/Mitch SFX/AinTunez-SSJ-Vegeta-Theme-_Fauxchestral-Version_.oggAssets/Sound/SFX/Mitch SFX/AinTunez-SSJ-Vegeta-Theme-_Fauxchestral-Version_.ogg.importAssets/Sound/SFX/Mitch SFX/MalocchioPortalSFX.wavAssets/Sound/SFX/Mitch SFX/MalocchioPortalSFX.wav.importAssets/Sound/SFX/Mitch SFX/boyz.pngAssets/Sound/SFX/Mitch SFX/boyz.png.importAssets/Sound/SFX/Mitch SFX/warning.wavAssets/Sound/SFX/Mitch SFX/warning.wav.importAssets/Sound/SFX/Walk_in.wavAssets/Sound/SFX/Walk_in.wav.importAssets/Sound/SFX/beep.wavAssets/Sound/SFX/beep.wav.importAssets/Sound/SFX/closing door.oggAssets/Sound/SFX/closing door.ogg.importAssets/Sound/SFX/swish-7.wavAssets/Sound/SFX/swish-7.wav.importAssets/Sound/SFX/swish8mod.wavAssets/Sound/SFX/swish8mod.wav.importAssets/Sound/canadit1.oggAssets/Sound/canadit1.ogg.importAssets/Sound/canadite2.oggAssets/Sound/canadite2.ogg.importAssets/Sound/candidate3.oggAssets/Sound/candidate3.ogg.importAssets/Sound/candidate4.oggAssets/Sound/candidate4.ogg.importAssets/Sound/default_bus_layout.tresAssets/Sound/desktop.iniAssets/Sprites/Alex/alex.pngAssets/Sprites/Alex/alex.png.importAssets/Sprites/AttackBar.pngAssets/Sprites/AttackBar.png.importAssets/Sprites/BarBackground.pngAssets/Sprites/BarBackground.png.importAssets/Sprites/DialogueNextIndicator.pngAssets/Sprites/DialogueNextIndicator.png.importAssets/Sprites/Gabe/gabe.aseAssets/Sprites/Gabe/gabe.pngAssets/Sprites/Gabe/gabe.png.importAssets/Sprites/Gabe/gabe_head.pngAssets/Sprites/Gabe/gabe_head.png.importAssets/Sprites/HealthBarBackground.pngAssets/Sprites/HealthBarBackground.png.importAssets/Sprites/HealthBarFill.pngAssets/Sprites/HealthBarFill.png.importAssets/Sprites/Indicator.pngAssets/Sprites/Indicator.png.importAssets/Sprites/Item 3-1.png.pngAssets/Sprites/Item 3-1.png.png.importAssets/Sprites/LeftHeart.pngAssets/Sprites/LeftHeart.png.importAssets/Sprites/Mike/mike-boss.aseAssets/Sprites/Mike/mike.pngAssets/Sprites/Mike/mike.png.importAssets/Sprites/Mike/weapons/weapon_0.pngAssets/Sprites/Mike/weapons/weapon_0.png.importAssets/Sprites/Mike/weapons/weapon_1.pngAssets/Sprites/Mike/weapons/weapon_1.png.importAssets/Sprites/Mike/weapons/weapon_10.pngAssets/Sprites/Mike/weapons/weapon_10.png.importAssets/Sprites/Mike/weapons/weapon_11.pngAssets/Sprites/Mike/weapons/weapon_11.png.importAssets/Sprites/Mike/weapons/weapon_12.pngAssets/Sprites/Mike/weapons/weapon_12.png.importAssets/Sprites/Mike/weapons/weapon_13.pngAssets/Sprites/Mike/weapons/weapon_13.png.importAssets/Sprites/Mike/weapons/weapon_14.pngAssets/Sprites/Mike/weapons/weapon_14.png.importAssets/Sprites/Mike/weapons/weapon_15.pngAssets/Sprites/Mike/weapons/weapon_15.png.importAssets/Sprites/Mike/weapons/weapon_16.pngAssets/Sprites/Mike/weapons/weapon_16.png.importAssets/Sprites/Mike/weapons/weapon_17.pngAssets/Sprites/Mike/weapons/weapon_17.png.importAssets/Sprites/Mike/weapons/weapon_18.pngAssets/Sprites/Mike/weapons/weapon_18.png.importAssets/Sprites/Mike/weapons/weapon_19.pngAssets/Sprites/Mike/weapons/weapon_19.png.importAssets/Sprites/Mike/weapons/weapon_2.pngAssets/Sprites/Mike/weapons/weapon_2.png.importAssets/Sprites/Mike/weapons/weapon_20.pngAssets/Sprites/Mike/weapons/weapon_20.png.importAssets/Sprites/Mike/weapons/weapon_21.pngAssets/Sprites/Mike/weapons/weapon_21.png.importAssets/Sprites/Mike/weapons/weapon_22.pngAssets/Sprites/Mike/weapons/weapon_22.png.importAssets/Sprites/Mike/weapons/weapon_23.pngAssets/Sprites/Mike/weapons/weapon_23.png.importAssets/Sprites/Mike/weapons/weapon_24.pngAssets/Sprites/Mike/weapons/weapon_24.png.importAssets/Sprites/Mike/weapons/weapon_25.pngAssets/Sprites/Mike/weapons/weapon_25.png.importAssets/Sprites/Mike/weapons/weapon_26.pngAssets/Sprites/Mike/weapons/weapon_26.png.importAssets/Sprites/Mike/weapons/weapon_27.pngAssets/Sprites/Mike/weapons/weapon_27.png.importAssets/Sprites/Mike/weapons/weapon_28.pngAssets/Sprites/Mike/weapons/weapon_28.png.importAssets/Sprites/Mike/weapons/weapon_29.pngAssets/Sprites/Mike/weapons/weapon_29.png.importAssets/Sprites/Mike/weapons/weapon_3.pngAssets/Sprites/Mike/weapons/weapon_3.png.importAssets/Sprites/Mike/weapons/weapon_30.pngAssets/Sprites/Mike/weapons/weapon_30.png.importAssets/Sprites/Mike/weapons/weapon_31.pngAssets/Sprites/Mike/weapons/weapon_31.png.importAssets/Sprites/Mike/weapons/weapon_32.pngAssets/Sprites/Mike/weapons/weapon_32.png.importAssets/Sprites/Mike/weapons/weapon_33.pngAssets/Sprites/Mike/weapons/weapon_33.png.importAssets/Sprites/Mike/weapons/weapon_34.pngAssets/Sprites/Mike/weapons/weapon_34.png.importAssets/Sprites/Mike/weapons/weapon_35.pngAssets/Sprites/Mike/weapons/weapon_35.png.importAssets/Sprites/Mike/weapons/weapon_36.pngAssets/Sprites/Mike/weapons/weapon_36.png.importAssets/Sprites/Mike/weapons/weapon_37.pngAssets/Sprites/Mike/weapons/weapon_37.png.importAssets/Sprites/Mike/weapons/weapon_38.pngAssets/Sprites/Mike/weapons/weapon_38.png.importAssets/Sprites/Mike/weapons/weapon_39.pngAssets/Sprites/Mike/weapons/weapon_39.png.importAssets/Sprites/Mike/weapons/weapon_4.pngAssets/Sprites/Mike/weapons/weapon_4.png.importAssets/Sprites/Mike/weapons/weapon_40.pngAssets/Sprites/Mike/weapons/weapon_40.png.importAssets/Sprites/Mike/weapons/weapon_41.pngAssets/Sprites/Mike/weapons/weapon_41.png.importAssets/Sprites/Mike/weapons/weapon_42.pngAssets/Sprites/Mike/weapons/weapon_42.png.importAssets/Sprites/Mike/weapons/weapon_43.pngAssets/Sprites/Mike/weapons/weapon_43.png.importAssets/Sprites/Mike/weapons/weapon_44.pngAssets/Sprites/Mike/weapons/weapon_44.png.importAssets/Sprites/Mike/weapons/weapon_45.pngAssets/Sprites/Mike/weapons/weapon_45.png.importAssets/Sprites/Mike/weapons/weapon_46.pngAssets/Sprites/Mike/weapons/weapon_46.png.importAssets/Sprites/Mike/weapons/weapon_47.pngAssets/Sprites/Mike/weapons/weapon_47.png.importAssets/Sprites/Mike/weapons/weapon_48.pngAssets/Sprites/Mike/weapons/weapon_48.png.importAssets/Sprites/Mike/weapons/weapon_49.pngAssets/Sprites/Mike/weapons/weapon_49.png.importAssets/Sprites/Mike/weapons/weapon_5.pngAssets/Sprites/Mike/weapons/weapon_5.png.importAssets/Sprites/Mike/weapons/weapon_50.pngAssets/Sprites/Mike/weapons/weapon_50.png.importAssets/Sprites/Mike/weapons/weapon_6.pngAssets/Sprites/Mike/weapons/weapon_6.png.importAssets/Sprites/Mike/weapons/weapon_7.pngAssets/Sprites/Mike/weapons/weapon_7.png.importAssets/Sprites/Mike/weapons/weapon_8.pngAssets/Sprites/Mike/weapons/weapon_8.png.importAssets/Sprites/Mitch/Attacks/Beam.pngAssets/Sprites/Mitch/Attacks/Beam.png.importAssets/Sprites/Mitch/Attacks/Begin.pngAssets/Sprites/Mitch/Attacks/Begin.png.importAssets/Sprites/Mitch/Attacks/M_RightattackLeg.pngAssets/Sprites/Mitch/Attacks/M_RightattackLeg.png.importAssets/Sprites/Mitch/Attacks/MalocchioSpriteSheet(1).pngAssets/Sprites/Mitch/Attacks/MalocchioSpriteSheet(1).png.importAssets/Sprites/Mitch/Attacks/MalocchioSpriteSheet.pngAssets/Sprites/Mitch/Attacks/MalocchioSpriteSheet.png.importAssets/Sprites/Mitch/Attacks/PaintBrush.pngAssets/Sprites/Mitch/Attacks/PaintBrush.png.importAssets/Sprites/Mitch/BarBackground.pngAssets/Sprites/Mitch/BarBackground.png.importAssets/Sprites/Mitch/Mitch_head.pngAssets/Sprites/Mitch/Mitch_head.png.importAssets/Sprites/Mitch/Mitch_hip.pngAssets/Sprites/Mitch/Mitch_hip.png.importAssets/Sprites/Mitch/Mitch_left_foot.pngAssets/Sprites/Mitch/Mitch_left_foot.png.importAssets/Sprites/Mitch/Mitch_left_shin-sheet.pngAssets/Sprites/Mitch/Mitch_left_shin-sheet.png.importAssets/Sprites/Mitch/Mitch_left_shin.pngAssets/Sprites/Mitch/Mitch_left_shin.png.importAssets/Sprites/Mitch/Mitch_left_thigh-sheet.pngAssets/Sprites/Mitch/Mitch_left_thigh-sheet.png.importAssets/Sprites/Mitch/Mitch_left_thigh.pngAssets/Sprites/Mitch/Mitch_left_thigh.png.importAssets/Sprites/Mitch/Mitch_leg.pngAssets/Sprites/Mitch/Mitch_leg.png.importAssets/Sprites/Mitch/Mitch_right_foot.pngAssets/Sprites/Mitch/Mitch_right_foot.png.importAssets/Sprites/Mitch/Mitch_right_shin-sheet.pngAssets/Sprites/Mitch/Mitch_right_shin-sheet.png.importAssets/Sprites/Mitch/Mitch_right_shin.pngAssets/Sprites/Mitch/Mitch_right_shin.png.importAssets/Sprites/Mitch/Mitch_right_thigh-sheet.pngAssets/Sprites/Mitch/Mitch_right_thigh-sheet.png.importAssets/Sprites/Mitch/Mitch_right_thigh.pngAssets/Sprites/Mitch/Mitch_right_thigh.png.importAssets/Sprites/Mitch/mitch-sprite-sheet.pngAssets/Sprites/Mitch/mitch-sprite-sheet.png.importAssets/Sprites/Mitch/mitch-sprite.pngAssets/Sprites/Mitch/mitch-sprite.png.importAssets/Sprites/Mitch/mitch_torso.pngAssets/Sprites/Mitch/mitch_torso.png.importAssets/Sprites/Mitch/mitch_torsod.pngAssets/Sprites/Mitch/mitch_torsod.png.importAssets/Sprites/Mitch_Leg_attack.aseAssets/Sprites/Mitch_leg.aseAssets/Sprites/Pixel.pngAssets/Sprites/Pixel.png.importAssets/Sprites/Rafi/rafi.pngAssets/Sprites/Rafi/rafi.png.importAssets/Sprites/RightHeart.pngAssets/Sprites/RightHeart.png.importAssets/Sprites/Sprite-0002.aseAssets/Sprites/TextBoxSprite.pngAssets/Sprites/TextBoxSprite.png.importAssets/Sprites/all_weapons.pngAssets/Sprites/all_weapons.png.importAssets/Sprites/hit - yellow.pngAssets/Sprites/hit - yellow.png.importAssets/Sprites/icon.pngAssets/Sprites/icon.png.importAssets/Sprites/mitch-sprite.asepriteAssets/Sprites/trash_bin_back.pngAssets/Sprites/trash_bin_back.png.importAssets/Sprites/trash_bin_front.pngAssets/Sprites/trash_bin_front.png.importAssets/Texture/NewMalPort.pngAssets/Texture/NewMalPort.png.importAssets/Texture/RadialGradient.pngAssets/Texture/RadialGradient.png.importAssets/Texture/TItle Text.pngAssets/Texture/TItle Text.png.importAssets/Texture/basement_menu_collapsed - Copy(1).pngAssets/Texture/basement_menu_collapsed - Copy(1).png.importAssets/Texture/basement_menu_collapsed.png.importAssets/Texture/curtain.pngAssets/Texture/curtain.png.importAssets/Texture/fire5.pngAssets/Texture/fire5.png.importAssets/Texture/menu_normal.pngAssets/Texture/menu_normal.png.importAssets/Texture/trash_bin.pngAssets/Texture/trash_bin.png.importAssets/bullet005.sifzAssets/bullet006.sifzAssets/slkscrb.ttfAssets/slkscrb.ttf.importAssets/text/Cave-Story.ttfAssets/text/Cave-Story.ttf.importAssets/text/GameFont.tresAssets/text/Game_font.tresAssets/text/MainMenuButtons.tresAssets/text/VT323-Regular.ttfAssets/text/VT323-Regular.ttf.importAssets/text/new_styleboxflat_hover_theme.tresBDTempICCON-256.icoCLAUDE.mdREADME.mdSrc/Actors/Alex/Alex.gdSrc/Actors/Alex/Alex.gd.uidSrc/Actors/Alex/Alex.tscnSrc/Actors/Alex/Attacks/Equalizer.gdSrc/Actors/Alex/Attacks/Equalizer.gd.uidSrc/Actors/Alex/Attacks/Equalizer.tscnSrc/Actors/Alex/Attacks/MusicNote.gdSrc/Actors/Alex/Attacks/MusicNote.gd.uidSrc/Actors/Alex/Attacks/MusicNote.tscnSrc/Actors/Alex/Attacks/NoteGem.gdSrc/Actors/Alex/Attacks/NoteGem.gd.uidSrc/Actors/Alex/Attacks/NoteGem.tscnSrc/Actors/Alex/Attacks/SpaceBubble.gdSrc/Actors/Alex/Attacks/SpaceBubble.gd.uidSrc/Actors/Alex/Attacks/SpaceBubble.tscnSrc/Actors/Alex/Attacks/Staff.gdSrc/Actors/Alex/Attacks/Staff.gd.uidSrc/Actors/Alex/Attacks/Staff.tscnSrc/Actors/Alex/Attacks/Vinyl.gdSrc/Actors/Alex/Attacks/Vinyl.gd.uidSrc/Actors/Alex/Attacks/Vinyl.tscnSrc/Actors/Alex/Confetti.gdSrc/Actors/Alex/Confetti.gd.uidSrc/Actors/Alex/Phases/AlexStage.gdSrc/Actors/Alex/Phases/AlexStage.gd.uidSrc/Actors/Alex/Phases/Stage1.gdSrc/Actors/Alex/Phases/Stage1.gd.uidSrc/Actors/Alex/Phases/Stage1.tscnSrc/Actors/Alex/Phases/Stage2.gdSrc/Actors/Alex/Phases/Stage2.gd.uidSrc/Actors/Alex/Phases/Stage2.tscnSrc/Actors/Alex/Phases/Stage3.gdSrc/Actors/Alex/Phases/Stage3.gd.uidSrc/Actors/Alex/Phases/Stage3.tscnSrc/Actors/ArenaStage.gdSrc/Actors/ArenaStage.gd.uidSrc/Actors/Boss.gdSrc/Actors/Boss.gd.uidSrc/Actors/BossStage.gdSrc/Actors/BossStage.gd.uidSrc/Actors/Gabe/Attacks/AppleLogo.gdSrc/Actors/Gabe/Attacks/AppleLogo.gd.uidSrc/Actors/Gabe/Attacks/AppleLogo.tscnSrc/Actors/Gabe/Attacks/BeachBall.gdSrc/Actors/Gabe/Attacks/BeachBall.gd.uidSrc/Actors/Gabe/Attacks/BeachBall.tscnSrc/Actors/Gabe/Attacks/CakeSlice.gdSrc/Actors/Gabe/Attacks/CakeSlice.gd.uidSrc/Actors/Gabe/Attacks/CakeSlice.tscnSrc/Actors/Gabe/Attacks/Car.gdSrc/Actors/Gabe/Attacks/Car.gd.uidSrc/Actors/Gabe/Attacks/Car.tscnSrc/Actors/Gabe/Attacks/FireLine.gdSrc/Actors/Gabe/Attacks/FireLine.gd.uidSrc/Actors/Gabe/Attacks/Gerald.gdSrc/Actors/Gabe/Attacks/Gerald.gd.uidSrc/Actors/Gabe/Attacks/Gerald.tscnSrc/Actors/Gabe/Attacks/IceCreamCake.gdSrc/Actors/Gabe/Attacks/IceCreamCake.gd.uidSrc/Actors/Gabe/Attacks/IceCreamCake.tscnSrc/Actors/Gabe/Attacks/RoadRoller.gdSrc/Actors/Gabe/Attacks/RoadRoller.gd.uidSrc/Actors/Gabe/Attacks/RoadRoller.tscnSrc/Actors/Gabe/Attacks/Tire.gdSrc/Actors/Gabe/Attacks/Tire.gd.uidSrc/Actors/Gabe/Attacks/Tire.tscnSrc/Actors/Gabe/Attacks/Wrench.gdSrc/Actors/Gabe/Attacks/Wrench.gd.uidSrc/Actors/Gabe/Attacks/Wrench.tscnSrc/Actors/Gabe/Blessing.gdSrc/Actors/Gabe/Blessing.gd.uidSrc/Actors/Gabe/Blessing.tscnSrc/Actors/Gabe/Gabe.gdSrc/Actors/Gabe/Gabe.gd.uidSrc/Actors/Gabe/Gabe.tscnSrc/Actors/Gabe/GabeTheme.tresSrc/Actors/Gabe/Halo.gdSrc/Actors/Gabe/Halo.gd.uidSrc/Actors/Gabe/Menacing.gdSrc/Actors/Gabe/Menacing.gd.uidSrc/Actors/Gabe/Phases/GabeStage.gdSrc/Actors/Gabe/Phases/GabeStage.gd.uidSrc/Actors/Gabe/Phases/Stage1.gdSrc/Actors/Gabe/Phases/Stage1.gd.uidSrc/Actors/Gabe/Phases/Stage1.tscnSrc/Actors/Gabe/Phases/Stage2.gdSrc/Actors/Gabe/Phases/Stage2.gd.uidSrc/Actors/Gabe/Phases/Stage2.tscnSrc/Actors/Gabe/Phases/Stage3.gdSrc/Actors/Gabe/Phases/Stage3.gd.uidSrc/Actors/Gabe/Phases/Stage3.tscnSrc/Actors/Mike/Attacks/Cursor3D.gdSrc/Actors/Mike/Attacks/Cursor3D.gd.uidSrc/Actors/Mike/Attacks/Cursor3D.tscnSrc/Actors/Mike/Attacks/EdgeWall.gdSrc/Actors/Mike/Attacks/EdgeWall.gd.uidSrc/Actors/Mike/Attacks/EdgeWall.tscnSrc/Actors/Mike/Attacks/Extrude.gdSrc/Actors/Mike/Attacks/Extrude.gd.uidSrc/Actors/Mike/Attacks/Extrude.tscnSrc/Actors/Mike/Attacks/LoopCut.gdSrc/Actors/Mike/Attacks/LoopCut.gd.uidSrc/Actors/Mike/Attacks/LoopCut.tscnSrc/Actors/Mike/Attacks/RenderTile.gdSrc/Actors/Mike/Attacks/RenderTile.gd.uidSrc/Actors/Mike/Attacks/RenderTile.tscnSrc/Actors/Mike/Attacks/Slash.gdSrc/Actors/Mike/Attacks/Slash.gd.uidSrc/Actors/Mike/Attacks/Slash.tscnSrc/Actors/Mike/Attacks/Weapon.gdSrc/Actors/Mike/Attacks/Weapon.gd.uidSrc/Actors/Mike/Attacks/Weapon.tscnSrc/Actors/Mike/Attacks/WireCube.gdSrc/Actors/Mike/Attacks/WireCube.gd.uidSrc/Actors/Mike/Attacks/WireCube.tscnSrc/Actors/Mike/Mike.gdSrc/Actors/Mike/Mike.gd.uidSrc/Actors/Mike/Mike.tscnSrc/Actors/Mike/Phases/MikeStage.gdSrc/Actors/Mike/Phases/MikeStage.gd.uidSrc/Actors/Mike/Phases/Stage1.gdSrc/Actors/Mike/Phases/Stage1.gd.uidSrc/Actors/Mike/Phases/Stage1.tscnSrc/Actors/Mike/Phases/Stage2.gdSrc/Actors/Mike/Phases/Stage2.gd.uidSrc/Actors/Mike/Phases/Stage2.tscnSrc/Actors/Mike/Phases/Stage3.gdSrc/Actors/Mike/Phases/Stage3.gd.uidSrc/Actors/Mike/Phases/Stage3.tscnSrc/Actors/Mitch/Attacks/KidneyShard.gdSrc/Actors/Mitch/Attacks/KidneyShard.gd.uidSrc/Actors/Mitch/Attacks/KidneyShard.tscnSrc/Actors/Mitch/Attacks/KidneyStone.gdSrc/Actors/Mitch/Attacks/KidneyStone.gd.uidSrc/Actors/Mitch/Attacks/KidneyStone.tscnSrc/Actors/Mitch/Malocchio.gdSrc/Actors/Mitch/Malocchio.gd.uidSrc/Actors/Mitch/Malocchio.tscnSrc/Actors/Mitch/MalocchioPath.gdSrc/Actors/Mitch/MalocchioPath.gd.uidSrc/Actors/Mitch/MalocchioPath.tscnSrc/Actors/Mitch/Mitch.gdSrc/Actors/Mitch/Mitch.gd.uidSrc/Actors/Mitch/Mitch.tscnSrc/Actors/Mitch/PaintBrushBullets/BoomerangBullet.gdSrc/Actors/Mitch/PaintBrushBullets/BoomerangBullet.gd.uidSrc/Actors/Mitch/PaintBrushBullets/BoomerangBullet.tscnSrc/Actors/Mitch/PaintBrushBullets/BoomerangBulletRow.gdSrc/Actors/Mitch/PaintBrushBullets/BoomerangBulletRow.gd.uidSrc/Actors/Mitch/PaintBrushBullets/BoomerangBulletRow.tscnSrc/Actors/Mitch/PaintBrushBullets/PaintBrushBoomerangAttack.tscnSrc/Actors/Mitch/Phases/MitchStage.gdSrc/Actors/Mitch/Phases/MitchStage.gd.uidSrc/Actors/Mitch/Phases/Stage1.gdSrc/Actors/Mitch/Phases/Stage1.gd.uidSrc/Actors/Mitch/Phases/Stage1.tscnSrc/Actors/Mitch/Phases/Stage2.gdSrc/Actors/Mitch/Phases/Stage2.gd.uidSrc/Actors/Mitch/Phases/Stage2.tscnSrc/Actors/Mitch/Phases/Stage3.gdSrc/Actors/Mitch/Phases/Stage3.gd.uidSrc/Actors/Mitch/Phases/Stage3.tscnSrc/Actors/Mitch/shockwave.tscnSrc/Actors/Player/Player.gdSrc/Actors/Player/Player.gd.uidSrc/Actors/Player/Player.tscnSrc/Actors/Rafi/Phases/Stage1.gdSrc/Actors/Rafi/Phases/Stage1.gd.uidSrc/Actors/Rafi/Phases/Stage1.tscnSrc/Actors/Rafi/Phases/Stage2.gdSrc/Actors/Rafi/Phases/Stage2.gd.uidSrc/Actors/Rafi/Phases/Stage2.tscnSrc/Actors/Rafi/Phases/Stage3.gdSrc/Actors/Rafi/Phases/Stage3.gd.uidSrc/Actors/Rafi/Phases/Stage3.tscnSrc/Actors/Rafi/Rafi.gdSrc/Actors/Rafi/Rafi.gd.uidSrc/Actors/Rafi/Rafi.tscnSrc/CutScenes/Intro.gdSrc/CutScenes/Intro.gd.uidSrc/CutScenes/Intro.tscnSrc/CutScenes/IntroAlex.gdSrc/CutScenes/IntroAlex.gd.uidSrc/CutScenes/IntroAlex.tscnSrc/CutScenes/IntroGabe.gdSrc/CutScenes/IntroGabe.gd.uidSrc/CutScenes/IntroGabe.tscnSrc/CutScenes/IntroMike.gdSrc/CutScenes/IntroMike.gd.uidSrc/CutScenes/IntroMike.tscnSrc/CutScenes/IntroMitch.gdSrc/CutScenes/IntroMitch.gd.uidSrc/CutScenes/IntroMitch.tscnSrc/CutScenes/IntroRafi.gdSrc/CutScenes/IntroRafi.gd.uidSrc/CutScenes/IntroRafi.tscnSrc/CutScenes/dialogues/Alex/AlexDeathConvo.jsonSrc/CutScenes/dialogues/Alex/IntoStage2Convo.jsonSrc/CutScenes/dialogues/Alex/IntoStage3Convo.jsonSrc/CutScenes/dialogues/Alex/IntroAlex.jsonSrc/CutScenes/dialogues/Gabe/GabeDeathConvo.jsonSrc/CutScenes/dialogues/Gabe/IntoStage2Convo.jsonSrc/CutScenes/dialogues/Gabe/IntoStage3Convo.jsonSrc/CutScenes/dialogues/Gabe/IntroGabe.jsonSrc/CutScenes/dialogues/Mike/IntoStage2Convo.jsonSrc/CutScenes/dialogues/Mike/IntoStage3Convo.jsonSrc/CutScenes/dialogues/Mike/IntroMike.jsonSrc/CutScenes/dialogues/Mike/MikeDeathConvo.jsonSrc/CutScenes/dialogues/Mitch/IntoStage2Convo.jsonSrc/CutScenes/dialogues/Mitch/IntoStage3Convo.jsonSrc/CutScenes/dialogues/Mitch/IntroMitch.jsonSrc/CutScenes/dialogues/Mitch/MitchDeathConvo.jsonSrc/CutScenes/dialogues/Mitch/TestDialogue.jsonSrc/CutScenes/dialogues/Rafi/IntoStage2Convo.jsonSrc/CutScenes/dialogues/Rafi/IntoStage3Convo.jsonSrc/CutScenes/dialogues/Rafi/IntroRafi.jsonSrc/CutScenes/dialogues/Rafi/RafiDeathConvo.jsonSrc/Interface/AlexFight.tscnSrc/Interface/AttackBar.gdSrc/Interface/AttackBar.gd.uidSrc/Interface/AttackBar.tscnSrc/Interface/DialogueBox.gdSrc/Interface/DialogueBox.gd.uidSrc/Interface/DialogueBox.tscnSrc/Interface/GabeFight.tscnSrc/Interface/HitCamera.gdSrc/Interface/HitCamera.gd.uidSrc/Interface/Main.gdSrc/Interface/Main.gd.uidSrc/Interface/Main.tscnSrc/Interface/Menus/BossSelect.gdSrc/Interface/Menus/BossSelect.gd.uidSrc/Interface/Menus/BossSelect.tscnSrc/Interface/Menus/DeathMenu.gdSrc/Interface/Menus/DeathMenu.gd.uidSrc/Interface/Menus/DeathMenu.tscnSrc/Interface/Menus/Fire.tscnSrc/Interface/Menus/FireSprite.gdSrc/Interface/Menus/FireSprite.gd.uidSrc/Interface/Menus/MainMenu.gdSrc/Interface/Menus/MainMenu.gd.uidSrc/Interface/Menus/MainMenu.tscnSrc/Interface/Menus/MenuButton.gdSrc/Interface/Menus/MenuButton.gd.uidSrc/Interface/Menus/MenuButton.tscnSrc/Interface/Menus/OptionMenu.gdSrc/Interface/Menus/OptionMenu.gd.uidSrc/Interface/Menus/OptionMenu.tscnSrc/Interface/Menus/TheEnd.tscnSrc/Interface/Menus/ToBeContinued.tscnSrc/Interface/MikeFight.tscnSrc/Interface/OnHitCamera.tscnSrc/Interface/PlayerUI/Counter.tscnSrc/Interface/PlayerUI/HealthBar.tscnSrc/Interface/PlayerUI/Interface.gdSrc/Interface/PlayerUI/Interface.gd.uidSrc/Interface/PlayerUI/Interface.tscnSrc/Interface/RafiFight.tscnSrc/Interface/RageEffect.gdSrc/Interface/RageEffect.gd.uidSrc/Interface/SpeechBubble.gdSrc/Interface/SpeechBubble.gd.uidSrc/Interface/SpeechBubble.tscnSrc/Progress.gdSrc/Progress.gd.uidSrc/Settings.gdSrc/Settings.gd.uidSrc/objects/BattleArea/BattleSquare.tscnSrc/objects/Bouncer.gdSrc/objects/Bouncer.gd.uidSrc/objects/HitSpark.gdSrc/objects/HitSpark.gd.uidSrc/objects/LaserBeam.gdSrc/objects/LaserBeam.gd.uidSrc/objects/LaserBeam.tscnSrc/objects/PixelArt.gdSrc/objects/PixelArt.gd.uidSrc/objects/Projectile.gdSrc/objects/Projectile.gd.uidSrc/objects/WarningZone.gdSrc/objects/WarningZone.gd.uidaddons/GodotTIE/GodotTIE_icon.pngaddons/GodotTIE/GodotTIE_icon.png.importaddons/GodotTIE/GodotTIE_plugin.gdaddons/GodotTIE/GodotTIE_plugin.gd.uidaddons/GodotTIE/plugin.cfgaddons/GodotTIE/text_interface_engine.gdaddons/GodotTIE/text_interface_engine.gd.uiddefault_env.tresexport_presets.cfgicon.icologs/godot.loglogs/godot_2021-01-09_13-40-02.loglogs/godot_2021-01-11_15-22-51.logproject.godotscripts/ReflectCurve.pyscripts/alex_sprite.pyscripts/gabe_final_theme.pyscripts/gabe_jojo_sprite.pyscripts/pixel_figure.pyscripts/rafi_sprite.py
    ✓ • 364ms

## Activity

    $ Get-Content Assets/Sound/default_bus_layout.tres; Get-Content Assets/PracAnim/ShaderTester.tscn -First 12; git count-objects -vH; Get-Content Src/Actors/Gabe/GabeTheme.tres; git status --short; Get-Content .vscode/launch.json; git ls-files *.tres; git ls-files .import | Measure-Object
    [gd_resource type="AudioBusLayout" format=2]
    
    [resource]
    bus/0/volume_db = -0.130497
    bus/1/name = "Music"
    bus/1/solo = false
    bus/1/mute = false
    bus/1/bypass_fx = false
    bus/1/volume_db = 0.0
    bus/1/send = "Master"
    bus/2/name = "SFX"
    bus/2/solo = false
    bus/2/mute = false
    bus/2/bypass_fx = false
    bus/2/volume_db = 0.0
    bus/2/send = "Master"
    bus/3/name = "Player Hit"
    bus/3/solo = false
    bus/3/mute = false
    bus/3/bypass_fx = false
    bus/3/volume_db = -11.952
    bus/3/send = "SFX"
    [gd_scene load_steps=6 format=2]
    
    [ext_resource path="res://Src/Actors/Mitch/Malocchio.tscn" type="PackedScene" id=1]
    [ext_resource path="res://Assets/PracAnim/ShaderTester.gd" type="Script" id=2]
    [ext_resource path="res://Assets/Texture/boyz.png" type="Texture2D" id=3]
    [ext_resource path="res://Src/Actors/Mitch/shockwave.tscn" type="PackedScene" id=4]
    [ext_resource path="res://Assets/PracAnim/Node2D.gd" type="Script" id=5]
    
    [node name="Node" type="Node"]
    script = ExtResource( 2 )
    
    [node name="Node2D" type="Node2D" parent="."]
    count: 2612
    size: 102.91 MiB
    in-pack: 1800
    packs: 1
    size-pack: 173.92 MiB
    prune-packable: 0
    garbage: 0
    size-garbage: 0 bytes
    [gd_resource type="AudioStreamSynchronized" format=3]
    
    [ext_resource type="AudioStream" path="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop A.ogg" id="1_jrf6t"]
    [ext_resource type="AudioStream" path="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop B.ogg" id="2_xrfoc"]
    
    [resource]
    stream_count = 2
    stream_0/stream = ExtResource("1_jrf6t")
    stream_0/volume = 0.0
    stream_1/stream = ExtResource("2_xrfoc")
    stream_1/volume = -80.0
    {
        // Use IntelliSense to learn about possible attributes.
        // Hover to view descriptions of existing attributes.
        // For more information, visit: https://go.microsoft.com/fwlink/?linkid=830387
        "version": "0.2.0",
        "configurations": [
            {
                "name": "Godot",
                "type": "godot",
                "request": "launch",
                "project": "${workspaceFolder}",
                "port": 6007,
                "address": "127.0.0.1",
                "launch_game_instance": true,
                "launch_scene": false
            }
        ]
    }
    Assets/Shaders/Malocchio.tres
    Assets/Shaders/Monochrome.tres
    Assets/Sound/default_bus_layout.tres
    Assets/text/GameFont.tres
    Assets/text/Game_font.tres
    Assets/text/MainMenuButtons.tres
    Assets/text/new_styleboxflat_hover_theme.tres
    Src/Actors/Gabe/GabeTheme.tres
    default_env.tres
    
    
    Count    : 178
    Average  :
    Sum      :
    Maximum  :
    Minimum  :
    Property :
    
    
    
    ✓ • 867ms

## Assistant

All 21 dialogue files parsed, and the 164 entries have the required fields. I also found two missing resource paths, one in project settings and one in a scratch scene. I’ll check their impact on exports and use an isolated copy for tests that advance the story, so your saves stay untouched.

## User

> While the attack bar or dialogue is on screen, should movement keys still let the player reposition the hidden heart?

Freeze the heart until defense resumes

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; $ErrorActionPreference = 'Stop'
        New-Item -ItemType Directory -Path $project | Select-Object FullName
        Copy-Item -LiteralPath 'Src','Assets','addons','project.godot','default_env.tres','export_presets.cfg','BDTempICCON-256.ico','icon.ico' -Destination $project -Recurse
        Set-Content -LiteralPath (Join-Path $project 'override.cfg') -Value @'
        [application]
        config/name="BDReviewIsolated1798132091455"
        '@ -Encoding ascii
        & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --path $project --import --log-file "$review/import.log" | Select-Object -Last 4
        & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --path $project --export-release Web "$review/test.html" --log-file "$review/web.log" | Select-Object -Last 3
        & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --path $project --export-release 'Windows Desktop' "$review/test.exe" --log-file "$review/windows.log" | Select-Object -Last 3
        Get-ChildItem $review | Select-Object Name,Length
    
    FullName
    --------
    C:\Users\dbwfh\AppData\Local\Temp\BDReview_1798132091455\game
    [   0% ] loading_editor_layout | Loading editor layout...
    [  16% ] loading_editor_layout | Loading docks...
    [ DONE ] loading_editor_layout
    
    ERROR: Error opening file 'res://icon.png'.
       at: load_image (core/io/image_loader.cpp:91)
    WARNING: 50 ObjectDB instances were leaked at exit (run with `--verbose` for details).
       at: cleanup (core/object/object.cpp:2536)
    ERROR: 23 resources still in use at exit (run with --verbose for details).
       at: clear (core/io/resource.cpp:822)
    
    ERROR: 7 RID allocations of type 'PN13RendererDummy14TextureStorage12DummyTextureE' were leaked at exit.
    ERROR: 2 RID allocations of type 'PN18TextServerAdvanced12FontAdvancedE' were leaked at exit.
    WARNING: Resources Modification: Icon size "16" is missing.
       at: add_message (./editor/export/editor_export_platform.h:267)
    WARNING: Resources Modification: Icon size "32" is missing.
       at: add_message (./editor/export/editor_export_platform.h:267)
    WARNING: Resources Modification: Icon size "48" is missing.
       at: add_message (./editor/export/editor_export_platform.h:267)
    WARNING: Resources Modification: Icon size "64" is missing.
       at: add_message (./editor/export/editor_export_platform.h:267)
    WARNING: Resources Modification: Icon size "128" is missing.
       at: add_message (./editor/export/editor_export_platform.h:267)
    ERROR: Failed loading resource: res://Assets/Texture/boyz.png.
       at: _load (core/io/resource_loader.cpp:317)
    WARNING: Project export for preset "Windows Desktop" completed with warnings.
       at: _fs_changed (editor/editor_node.cpp:1422)
    [  98% ] savepack | Storing File: res://project.binary
    [ DONE ] savepack
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    ✓ • 17.28s

## User

> If Accept is already held when the attack bar appears, should it immediately spend the turn for zero damage?

Require a new press

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; Get-ChildItem $review | Select-Object Name,Length; Select-String -Path "$review/web.log","$review/windows.log" -Pattern 'ERROR:|WARNING:|/IntroAlex.json|/weapon_31|/ShaderTester' | ForEach-Object { $_.Filename + ' ' + $_.Line }; git status --short; git ls-files | Select-String 'PracAnim|test|Test|logs/'
    
    Name                           Length
    ----                           ------
    game
    import.log                     71724
    test.apple-touch-icon.png      11944
    test.audio.position.worklet.js 2973
    test.audio.worklet.js          7298
    test.exe                       109128192
    test.html                      5441
    test.icon.png                  5700
    test.js                        279815
    test.pck                       119095856
    test.png                       21443
    test.wasm                      39514754
    walk.gd                        2641
    walk.log                       0
    web.log                        105388
    windows.log                    155340
    web.log [  50% ] savepack | Storing File: res://Src/CutScenes/dialogues/Alex/IntroAlex.json
    web.log [  86% ] savepack | Storing File: res://.godot/imported/weapon_31.png-797c1e885f1e6b1c1bd5939fa8ac9f4f.ctex
    web.log [  86% ] savepack | Storing File: res://Assets/Sprites/Mike/weapons/weapon_31.png.import
    web.log ERROR: Error opening file 'res://icon.png'.
    windows.log WARNING: Resources Modification: Icon size "16" is missing.
    windows.log WARNING: Resources Modification: Icon size "32" is missing.
    windows.log WARNING: Resources Modification: Icon size "48" is missing.
    windows.log WARNING: Resources Modification: Icon size "64" is missing.
    windows.log WARNING: Resources Modification: Icon size "128" is missing.
    windows.log [   9% ] savepack | Storing File: res://Assets/PracAnim/ShaderTester.gdc
    windows.log ERROR: Failed loading resource: res://Assets/Texture/boyz.png.
    windows.log [  63% ] savepack | Storing File: res://.godot/imported/weapon_31.png-797c1e885f1e6b1c1bd5939fa8ac9f4f.ctex
    windows.log [  63% ] savepack | Storing File: res://Assets/Sprites/Mike/weapons/weapon_31.png.import
    windows.log [  88% ] savepack | Storing File: res://Src/CutScenes/dialogues/Alex/IntroAlex.json
    windows.log [  98% ] savepack | Storing File: res://Assets/PracAnim/ShaderTester.gd.remap
    windows.log [  98% ] savepack | Storing File: res://Assets/PracAnim/ShaderTester.tscn.remap
    windows.log WARNING: Project export for preset "Windows Desktop" completed with warnings.
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    ✓ • 765ms

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; Set-Content -LiteralPath "$review/walk.gd" -Value @'
        extends SceneTree
        var last := ""
        var tick := 0
        var observed := 0
        var turn := 0
        var did_end := false
        var held := false
        var first := true
        var saved_pos := Vector2.ZERO
        var index := 0
        func _initialize():
            print("isolated? ", OS.get_user_data_dir())
            if not OS.get_user_data_dir().contains("BDReviewIsolated"):
                quit()
                return
            process_frame.connect(drive)
            change_scene_to_file.call_deferred("res://Src/CutScenes/Intro.tscn")
        func accept(on):
            if held == on: return
            var e := InputEventAction.new()
            e.action = &"ui_accept"
            e.pressed = on
            Input.parse_input_event(e)
            Input.flush_buffered_events()
            held = on
        func drive():
            var s = current_scene
            tick += 1
            if s == null: return
            if s.scene_file_path != last:
                last = s.scene_file_path
                print("scene ",tick," ",last)
                if s.has_node("Player"):
                    s.player.health = 20000
                    if did_end:
                        print("end restart -> ",last)
                        quit()
                        return
                if s.name == "TheEnd":
                    print("progress ",root.get_node("Progress")._config.encode_to_text())
                    did_end = true
                    s.get_node("Restart").pressed.emit()
                    return
            if s.name == "MainMenu":
                s.get_node("VBoxContainer/Start").pressed.emit()
                return
            var bar = s.get_node_or_null("AttackBar")
            if bar:
                if observed != bar.get_instance_id():
                    observed = bar.get_instance_id()
                    turn += 1
                    index = 0
                    var active := []
                    for a in s.find_children("*","Area2D",true,false):
                        if a.collision_layer == 4 and a.global_position.distance_to(Vector2(960,800)) < 400:
                            active.append(a.name)
                    var laser = s.find_child("LaserBeam",true,false)
                    print("bar ",turn," ",s.boss.name, " ",s.boss.stage_index+1, " HP ",s.boss.health," nearby ",active," laser ", laser.get_node("AnimationPlayer").current_animation if laser else "")
                    if turn == 1:
                        print("held strike? ", bar._struck, " damage ",bar.get_damage())
                        saved_pos = s.player.position
                        Input.action_press("right")
                        first = false
                index += 1
                if turn == 1 and index == 11:
                    print("hidden? ",not s.player.visible," moved ",s.player.position - saved_pos)
                    Input.action_release("right")
                accept(not bar._struck and bar.get_damage() >= 55)
            elif s.has_node("DialogueBox") or last.contains("Intro"):
                accept(tick % 7 == 0)
            else:
                accept(first and s.has_node("Player"))
        
        '@ -Encoding ascii
        & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --fixed-fps 60 --path $project --log-file "$review/walk.log" -s "$review/walk.gd" --quit-after 95000
    Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
    
    isolated? C:/Users/dbwfh/AppData/Roaming/Godot/app_userdata/BDReviewIsolated1798132091455
    scene 2 res://Src/CutScenes/Intro.tscn
    scene 8 res://Src/Interface/Menus/MainMenu.tscn
    scene 9 res://Src/CutScenes/IntroMitch.tscn
    scene 243 res://Src/Interface/Main.tscn
    bar 1 Mitch 1 HP 100 nearby [] laser
    held strike? false damage 0
    hidden? true moved (83.33325, 0.0)
    bar 2 Mitch 1 HP 45 nearby [] laser
    bar 3 Mitch 2 HP 100 nearby [] laser
    bar 4 Mitch 2 HP 45 nearby [] laser
    ERROR: Found the key outside the animation range. Consider using the clean-up option in AnimationTrackEditor to fix it.
       at: _find (scene/resources/animation.cpp:2442)
    bar 5 Mitch 3 HP 100 nearby [] laser firelaser
    bar 6 Mitch 3 HP 43 nearby [] laser FasterFireLaser
    scene 11709 res://Src/CutScenes/IntroGabe.tscn
    scene 12191 res://Src/Interface/GabeFight.tscn
    bar 7 Gabe 1 HP 100 nearby [] laser
    bar 8 Gabe 1 HP 45 nearby [] laser
    bar 9 Gabe 2 HP 100 nearby [] laser
    bar 10 Gabe 2 HP 45 nearby [&"@Area2D@915", &"@Area2D@916"] laser
    bar 11 Gabe 3 HP 100 nearby [&"Gerald"] laser
    bar 12 Gabe 3 HP 43 nearby [] laser
    scene 22510 res://Src/CutScenes/IntroMike.tscn
    scene 22811 res://Src/Interface/MikeFight.tscn
    bar 13 Mike 1 HP 100 nearby [] laser
    bar 14 Mike 1 HP 45 nearby [] laser
    bar 15 Mike 2 HP 100 nearby [] laser
    bar 16 Mike 2 HP 45 nearby [] laser
    bar 17 Mike 3 HP 100 nearby [&"WireCube"] laser
    bar 18 Mike 3 HP 43 nearby [&"@Area2D@1482"] laser
    scene 31610 res://Src/CutScenes/IntroRafi.tscn
    scene 31743 res://Src/Interface/RafiFight.tscn
    bar 19 Rafi 1 HP 100 nearby [] laser
    bar 20 Rafi 1 HP 45 nearby [] laser
    bar 21 Rafi 2 HP 100 nearby [] laser
    bar 22 Rafi 2 HP 45 nearby [] laser
    bar 23 Rafi 3 HP 100 nearby [] laser
    bar 24 Rafi 3 HP 43 nearby [] laser
    scene 38554 res://Src/CutScenes/IntroAlex.tscn
    scene 38715 res://Src/Interface/AlexFight.tscn
    bar 25 Alex 1 HP 100 nearby [&"@Area2D@1815"] laser
    bar 26 Alex 1 HP 45 nearby [&"@Area2D@1897"] laser
    bar 27 Alex 2 HP 100 nearby [] laser
    bar 28 Alex 2 HP 45 nearby [] laser
    bar 29 Alex 3 HP 100 nearby [] laser
    bar 30 Alex 3 HP 43 nearby [] laser
    scene 47213 res://Src/Interface/Menus/TheEnd.tscn
    progress [unlocked]
    
    IntroGabe=true
    IntroMike=true
    IntroRafi=true
    IntroAlex=true
    TheEnd=true
    
    scene 47214 res://Src/Interface/AlexFight.tscn
    end restart -> res://Src/Interface/AlexFight.tscn
    WARNING: 6 ObjectDB instances were leaked at exit (run with `--verbose` for details).
       at: cleanup (core/object/object.cpp:2536)
    ERROR: 3 resources still in use at exit (run with --verbose for details).
       at: clear (core/io/resource.cpp:822)
    ✓ • 13.24s

## User

> After defeating Alex, what should Restart on The End do?

It should not be an option

## Assistant

The headless run reached The End through all 15 stages with boosted player health. I reproduced the hidden heart moving and confirmed that Restart launches Alex again. I’ll check held input separately and trace the animation error Godot reported during Mitch’s final stage.

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; Set-Content -LiteralPath "$review/inputs.gd" -Value @'
        extends SceneTree
        var t = 0
        var step = 0
        var count = 0
        var last = ""
        func _initialize():
            if not OS.get_user_data_dir().contains("BDReviewIsolated"):
                quit()
                return
            process_frame.connect(run)
            change_scene_to_file.call_deferred("res://Src/Interface/MikeFight.tscn")
        func run():
            t += 1
            var s = current_scene
            if s == null: return
            if last != s.scene_file_path:
                last = s.scene_file_path
                print(t," scene ",last)
                if last.ends_with("DeathMenu.tscn"):
                    s.get_node("Restart").pressed.emit()
                    return
                if last.ends_with("MikeFight.tscn"):
                    if step == 0:
                        s.player.take_hit(s.player.health)
                        step = 1
                        return
                    elif step == 1:
                        s.player.health = 5000
                        var e = InputEventAction.new()
                        e.action = &"ui_accept"
                        e.pressed = true
                        Input.parse_input_event(e)
                        Input.flush_buffered_events()
                        step = 2
                        print("press ",t," registered ", Input.is_action_pressed("ui_accept"))
                if last.ends_with("BossSelect.tscn"):
                    print("buttons after reload ",s.get_node("%Bosses").get_child_count())
                    change_scene_to_file.call_deferred("res://Src/Actors/Mitch/Malocchio.tscn")
                    return
                if last.ends_with("Malocchio.tscn"):
                    s.summon()
                    return
            if step == 2 and s.has_node("AttackBar"):
                var b = s.get_node("AttackBar")
                count += 1
                if count <= 3: print("bar frame ",count," at ",t," held ",Input.is_action_pressed("ui_accept")," struck ",b._struck," rating ",b.get_node("Rating").text)
                if count == 5: step = 3
            elif step == 3 and not s.has_node("AttackBar"):
                print("HP after bar ",s.boss.health)
                step = 4
                change_scene_to_file.call_deferred("res://Src/Interface/Menus/BossSelect.tscn")
        
        '@ -Encoding ascii
        & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --fixed-fps 60 --path $project --log-file "$review/inputs.log" -s "$review/inputs.gd" --quit-after 3000
    Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
    
    2 scene res://Src/Interface/MikeFight.tscn
    303 scene res://Src/Interface/Menus/DeathMenu.tscn
    304 scene res://Src/Interface/MikeFight.tscn
    press 304 registered true
    bar frame 1 at 1594 held true struck false rating GREAT 84
    bar frame 2 at 1595 held true struck true rating WEAK 0
    bar frame 3 at 1596 held true struck true rating WEAK 0
    HP after bar 100
    1717 scene res://Src/Interface/Menus/BossSelect.tscn
    buttons after reload 5
    1718 scene res://Src/Actors/Mitch/Malocchio.tscn
    ERROR: Found the key outside the animation range. Consider using the clean-up option in AnimationTrackEditor to fix it.
       at: _find (scene/resources/animation.cpp:2442)
    ERROR: 17 RID allocations of type 'PN13RendererDummy14TextureStorage12DummyTextureE' were leaked at exit.
    ERROR: 2 RID allocations of type 'PN18TextServerAdvanced12FontAdvancedE' were leaked at exit.
    WARNING: 115 ObjectDB instances were leaked at exit (run with `--verbose` for details).
       at: cleanup (core/object/object.cpp:2536)
    ERROR: 33 resources still in use at exit (run with --verbose for details).
       at: clear (core/io/resource.cpp:822)
    ✓ • 1.20s

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; Get-Content "$review/test.html" | Select-String -Pattern 'fileSizes' | ForEach-Object { $_.Line }; Get-ChildItem -LiteralPath "$project/.godot/imported" -File | Where-Object Extension -ne '.md5' | ForEach-Object { "$($_.Length) $($_.Name)" }; Get-Content "$review/web.log" | Select-String -Pattern 'Storing File: res://.godot/imported/' | ForEach-Object { $_.Line.Split('/')[-1].Trim() }
    const GODOT_CONFIG = {"args":[],"canvasResizePolicy":2,"emscriptenPoolSize":8,"ensureCrossOriginIsolationHeaders":true,"executable":"test","experimentalVK":false,"fileSizes":{"test.pck":71087124,"test.wasm":39514754},"focusCanvas":true,"gdextensionLibs":[],"godotPoolSize":4};
    459743 01.mp3-b32b0cad0d9b14148842daef517814e7.mp3str
    12913 01.ogg-1b2072af4f7db23885fd8424fe9d9a2c.oggvorbisstr
    486333 01.ogg-3aa66cd2f6c0838139705a2df8ae08fa.oggvorbisstr
    486333 01.ogg-5fad9481ab1fc1b261a07112ad5cbd8c.oggvorbisstr
    12913 01.ogg-664a81b97321ae60fcd7ba4e7a037268.oggvorbisstr
    459743 02.mp3-1823549f15172c418097c672f477184d.mp3str
    10765 02.ogg-06cc1690a0c5064e28d962d03e298343.oggvorbisstr
    795169 02.ogg-6e9e3e9cd98d381f3e58f0f746440c79.oggvorbisstr
    10765 02.ogg-cd7432d44ec0b9b5f87efc6349b105d9.oggvorbisstr
    795169 02.ogg-e92b5836e62d182104caf9331f4d950a.oggvorbisstr
    459743 03.mp3-0d78cbba4ac3d80094de8259418336b8.mp3str
    9965 03.ogg-14104149cc1edb5aa893701ecf0ad3d3.oggvorbisstr
    9965 03.ogg-57fb171a3bdedc166012c917f1b94aaa.oggvorbisstr
    788049 03.ogg-81eb5d594f2063eecb53c0aaa10a7a78.oggvorbisstr
    788049 03.ogg-8c1fcc319774dc066b982e1aa1905582.oggvorbisstr
    9861 04.ogg-3461da4aac285e04bc538723e24a7312.oggvorbisstr
    9861 04.ogg-a372c7dbe0e1b25bbd5d177ddf04af49.oggvorbisstr
    9573 05.ogg-88e2c1c13c47d6874ab3f747afd118b4.oggvorbisstr
    9573 05.ogg-cd4046baeb62a280f2508fb36f7b8c89.oggvorbisstr
    17785 06.ogg-7aa7e51b5fc4f9a77f2f43a20af4bc32.oggvorbisstr
    17785 06.ogg-88e88c4582d73a0615507d5330438542.oggvorbisstr
    14029 07.ogg-5ca60e87e89eeaafb97c9579fc7356e4.oggvorbisstr
    14029 07.ogg-7593bfe54f741f37a053c969d6b18676.oggvorbisstr
    8357 08.ogg-8484c51a6890c792f622e9de176b9545.oggvorbisstr
    8357 08.ogg-cbcb8a6fa43e87c104c5dbc1f7690a46.oggvorbisstr
    15593 09.ogg-0bd6ed1f05097a9e97a6eaccd8a4f32e.oggvorbisstr
    15593 09.ogg-1152e539a952138284dffab23296d080.oggvorbisstr
    40741 1.wav-6afda549ba0e5bf4ea1c9c4fd1ed4450.sample
    47477 10.ogg-80b67d0c69166647dba3ac8aaa517f4a.oggvorbisstr
    47477 10.ogg-c8404eb0603ab6ed19f9bb232a290046.oggvorbisstr
    38441 100.ogg-4931804553327c13ba0c144f1d265b90.oggvorbisstr
    56341 101.ogg-7d81eddbfdcebef3504eb4184aac95c3.oggvorbisstr
    56341 101.ogg-b147ae87b46a72bcd3748b4ae00c2553.oggvorbisstr
    106557 102.ogg-2d5371fbc575fc52809678b271ade3e5.oggvorbisstr
    106557 102.ogg-717a674bbc6c917d651a6ddf8ed1dfb1.oggvorbisstr
    60601 103.ogg-05466e2e15b61ca089d6ddf272aebec0.oggvorbisstr
    60601 103.ogg-64cd0b8c9c2e08f61c925d3972b391b9.oggvorbisstr
    56665 104.ogg-0a89eda4595539d52d9a1c61e6f08488.oggvorbisstr
    56665 104.ogg-c204a743e4b43e71ea34904c07ba556b.oggvorbisstr
    316917 105.ogg-5e33628a888094926c246d08a5fa49de.oggvorbisstr
    316917 105.ogg-8e4378c5ef0c8ff421574cb19739a4b1.oggvorbisstr
    105333 106.ogg-4401e7a74e62a6702692eff059d981e9.oggvorbisstr
    105333 106.ogg-5afa336d11f51ea551a6552ea7538ac1.oggvorbisstr
    10269 107.ogg-c9f8f80f0761fb6ec6175ef865f8cccc.oggvorbisstr
    10269 107.ogg-ea26e40cd1a4d155e29ffc8fcd1213cc.oggvorbisstr
    43961 108.ogg-382b5b573de1deff599436b58de2419e.oggvorbisstr
    43961 108.ogg-7acb469d46f9fa327fa92abc9083e075.oggvorbisstr
    6585 109.ogg-d1e11d4c4b900fa068c889f6c1da49cb.oggvorbisstr
    6585 109.ogg-e9f3ed8b1878f97762160af59c933545.oggvorbisstr
    21125 11.ogg-5b78c4972ade076bb42f442b069c4f9f.oggvorbisstr
    21125 11.ogg-bdff1c4572afd7e21ece12578ece9fdf.oggvorbisstr
    13733 110.ogg-712327909e5425ab45088d2caca295e5.oggvorbisstr
    13733 110.ogg-f87653e8567db0d90128daa434b91098.oggvorbisstr
    14305 111.ogg-08a4c46b618e19b48c06151fe20623c4.oggvorbisstr
    14305 111.ogg-1e743f910956ba4c66699e3d4e82f30c.oggvorbisstr
    26045 12.ogg-565d5fd8e9a3cdf011ec4f382cc5d882.oggvorbisstr
    26045 12.ogg-89bc5cddd0bf199efc45ce8052438e8c.oggvorbisstr
    14041 13.ogg-19931d16f5d903e99ad97f975af3a6f5.oggvorbisstr
    14053 13.ogg-7f4a769530c485d2412d495e0fc82d92.oggvorbisstr
    31553 14.ogg-5bfb56de64a47eb64c3c51ab468d3111.oggvorbisstr
    31553 14.ogg-7441f379d8154151ca69e8a50000e9b8.oggvorbisstr
    20189 15.ogg-60d8834f85cc7da2367315d326972680.oggvorbisstr
    20189 15.ogg-a2b13d6f3e1de1f36583f005147f11b1.oggvorbisstr
    25033 16.ogg-0833341cc279d1697ed1c369b4069130.oggvorbisstr
    25033 16.ogg-f742fc8241cb7b6ab7321d63821d619d.oggvorbisstr
    25001 17.ogg-00a3318c2bd739e24cb9ef43f00305c3.oggvorbisstr
    25001 17.ogg-4756c4b01646b6cf42df633bf0e22117.oggvorbisstr
    14133 18.ogg-32e264d909317a835d445cd5c9d5e029.oggvorbisstr
    14133 18.ogg-db2640896e12d4593edb89be63cc3a5f.oggvorbisstr
    9929 19.ogg-d04e733bd5b8144d212240df8c6b2683.oggvorbisstr
    9929 19.ogg-ebba6baa82d4fdef13ddd4651b7f1e5f.oggvorbisstr
    22461 20.ogg-2921f44f89a90ea445cb256d1f8f772f.oggvorbisstr
    22461 20.ogg-fb4e702f3fe34e3b4fd3033b1cc50981.oggvorbisstr
    12737 21.ogg-5a6642f08fece0a408b550aa47779a78.oggvorbisstr
    12737 21.ogg-fa5340efb8555f2c8eab7a335dcf55ac.oggvorbisstr
    10517 22.ogg-15b7710039d5c38411c4d69eb818b840.oggvorbisstr
    10517 22.ogg-fd9aca4554e483e6d541410c7f05685c.oggvorbisstr
    58841 23.ogg-18e795d4dc79a09d1f378034ccc197d2.oggvorbisstr
    58841 23.ogg-c65c701e39b8027e8fc7ac9dd832f633.oggvorbisstr
    16737 24.ogg-35ad5d9c9e130940df2ba3fa22809e54.oggvorbisstr
    16737 24.ogg-835a699e2598124041afea7b6788932d.oggvorbisstr
    28433 25.ogg-8042adf9b8c14726ab9d9c184c9f8cd0.oggvorbisstr
    28433 25.ogg-a72bcc85fec3e68b0e22b63ee84ec781.oggvorbisstr
    28165 26.ogg-32ed7cc0d6ca0f2aefcd7122a2d3ec32.oggvorbisstr
    28165 26.ogg-91d1a422518d5faed62e0fc43156b643.oggvorbisstr
    27545 27.ogg-35371df63a7ec140d22fa0b157b61e97.oggvorbisstr
    27545 27.ogg-d4c0ffcdc8114ff70f3a5e6ee44fd0bf.oggvorbisstr
    13257 28.ogg-6dd0092669c27eda0a7f5eac79ca78e0.oggvorbisstr
    13257 28.ogg-de85011ff6931ad7c9310d855142b625.oggvorbisstr
    14825 29.ogg-1c807ac08bc5faf5c63738de103a3e92.oggvorbisstr
    14825 29.ogg-fbe935075c97be84915fa4b273cbd206.oggvorbisstr
    12513 30.ogg-79308627cc529cb3a6e021bd643206d4.oggvorbisstr
    12513 30.ogg-b9f39558d2157ba2fab646277e68633c.oggvorbisstr
    18661 31.ogg-3355865db9e6b22f535b804ee7eb27da.oggvorbisstr
    18661 31.ogg-a70938a77941675a4625394f55038143.oggvorbisstr
    30461 32.ogg-5609aef42ba4d4a9a2be97bb282fdbd0.oggvorbisstr
    30461 32.ogg-7969f62cac9534077ec9f943a1f25fbf.oggvorbisstr
    68765 33.ogg-5bd50c157abbafbed5b992b95fbe550a.oggvorbisstr
    68765 33.ogg-6922e18fb970519b56c2428109697020.oggvorbisstr
    17457 34.ogg-505e12125c1142a2ac4b12bd843a69c0.oggvorbisstr
    17457 34.ogg-c906b8fc64f76283fabc88302812b1aa.oggvorbisstr
    19193 35.ogg-9950f36aafa99b741d07de66aafe66a9.oggvorbisstr
    19193 35.ogg-bfa8414fc7adf70f5fa4c6213083d1bb.oggvorbisstr
    39593 36.ogg-3f9a644bb87d455d506a232dc75f2d78.oggvorbisstr
    39593 36.ogg-65dc9e930d6029a245c1423734055e8f.oggvorbisstr
    16829 37.ogg-48384c56ba7a9950f2c615f2ff5aafa6.oggvorbisstr
    16829 37.ogg-4d2a3c6d06600f492fa10a04d9d4766e.oggvorbisstr
    22173 38.ogg-ba76cc1ca264d71c982070902d9bc63a.oggvorbisstr
    22173 38.ogg-c33541901704e7205c054ddb20756eab.oggvorbisstr
    43241 39.ogg-1a81c65015217be60b33781a8d19cf2c.oggvorbisstr
    43241 39.ogg-d3adcf116a245bfd076060a0526e65b7.oggvorbisstr
    22853 40.ogg-b2a41b489886c57969489dfece88a083.oggvorbisstr
    22853 40.ogg-f77a26984f12be3ee25bd35fb6bc3669.oggvorbisstr
    125233 41.ogg-5c9055c47ff0630ad01d3232f7dc1567.oggvorbisstr
    125233 41.ogg-ca3ed990bcc566d591392d6249c644c7.oggvorbisstr
    138157 42.ogg-7840832ad5d8033a4b811d0b4e32544a.oggvorbisstr
    138157 42.ogg-860470947cf9ca138c80c86e7ea0b2f0.oggvorbisstr
    515467 426318__mtjohnson__rocks-falling.wav-539c0f4a78fcf57a2d9fa60d1d88d7c0.sample
    93113 43.ogg-7cb55b8bbfc5a5a680cf803c4e1cc3a7.oggvorbisstr
    93113 43.ogg-e866cd95f462379686d4dc788e4e9fd2.oggvorbisstr
    19921 44.ogg-f4232ed4f3d48860edcaffe0c0fa2b32.oggvorbisstr
    19921 44.ogg-f49e98d22badfe0297482237ddd69f0b.oggvorbisstr
    19453 45.ogg-3d395ca50787a12d3d767b2a310f7935.oggvorbisstr
    19453 45.ogg-7a44f1a759592c57bdd41d4ea712cfe6.oggvorbisstr
    19773 46.ogg-ba5d6297c0cd8527e734cb0dc7172a50.oggvorbisstr
    19773 46.ogg-d8e1792601f9681001e28c674d6437f0.oggvorbisstr
    34389 47.ogg-ab650f47ba373909b75870201f408dc2.oggvorbisstr
    34389 47.ogg-da8970e91549f66dddf154f3763409c1.oggvorbisstr
    34481 48.ogg-132b7d8b5c9bb65e7abc5d97d2753dfe.oggvorbisstr
    34481 48.ogg-3335404a61cd24e516322672fd665242.oggvorbisstr
    22397 49.ogg-bc95a51610cfab762771e53eb4814bef.oggvorbisstr
    22397 49.ogg-f2c60ee816e5267ec894af9314974f0b.oggvorbisstr
    12813 50.ogg-9eb035a1d2622ae185014b5946e0fa87.oggvorbisstr
    12813 50.ogg-ec81ed6fc9bcb081181f5964dbdeeb10.oggvorbisstr
    95685 51.ogg-35abeac3dea1b12aeff4ba07e40b95b7.oggvorbisstr
    95685 51.ogg-663434f4653391c8b0102b4ebc48dde4.oggvorbisstr
    17377 52.ogg-020c7171ca3fcfe29eabcd844bc0457a.oggvorbisstr
    17377 52.ogg-63d6153c204a3eb4f4311813982e8690.oggvorbisstr
    17705 53.ogg-a73ea91303a0cd812a6d56c83eb34c77.oggvorbisstr
    17705 53.ogg-cfd7f7478837cbaf31591486d835599e.oggvorbisstr
    27553 54.ogg-42eaff03f478540c06d1b5f45161beed.oggvorbisstr
    27553 54.ogg-ca8f3649ce5f1ba3dd438c854ce2cff1.oggvorbisstr
    15585 55.ogg-4b144389bd0e8cd2bf7b88956e2f7056.oggvorbisstr
    15585 55.ogg-f987ea54f79dd2672debea5043a8c3df.oggvorbisstr
    12389 56.ogg-0b6ca09c2d15cbab464617f384d7270f.oggvorbisstr
    12389 56.ogg-6b282bf3ac5f30f64146122369569354.oggvorbisstr
    14485 57.ogg-6a4b1520e8e0d94fc2d80759c74dd86c.oggvorbisstr
    14485 57.ogg-a19fa0eaf81c37dc9b644fb4b89b43dc.oggvorbisstr
    38985 58.ogg-09051c1f585f8d549790e5857bbcbf8b.oggvorbisstr
    38985 58.ogg-f66887ff56ef267788541cdc662df8ed.oggvorbisstr
    14141 59.ogg-6d60994f050ab33f1bff5e0d9e2d821b.oggvorbisstr
    14141 59.ogg-832dbc9f809d111231aa1328f329a3e7.oggvorbisstr
    26905 60.ogg-67b1d86e6d47b2c6f3b35a1add7b7fa9.oggvorbisstr
    26905 60.ogg-c347eb7bf481ca5bb175d4a045ab3b97.oggvorbisstr
    19141 61.ogg-e05777b6fdd372435c444523e502fd8d.oggvorbisstr
    19141 61.ogg-f9167d1369c35dfd2bc3ddd615a3ee64.oggvorbisstr
    9073 62.ogg-3259b872fdb59568e68f2c14e38eb5e0.oggvorbisstr
    9073 62.ogg-c34157acb928535585e6f1fc28e48b38.oggvorbisstr
    10165 63.ogg-9dbdf35134aa838dccf0ca38f69a9d29.oggvorbisstr
    10165 63.ogg-a459a2d535d8620aa5ed85cef2923b12.oggvorbisstr
    15513 64.ogg-187b3a8f79b46320d79a9eee781b0d1c.oggvorbisstr
    15513 64.ogg-54a01758affdc1f5e5176868e49ade8d.oggvorbisstr
    9233 65.ogg-5430115d3430dff5d20311a629ee3b53.oggvorbisstr
    9233 65.ogg-eee57d8540b7628a96516cda92e4270f.oggvorbisstr
    2844241 65516_iscence_deep-bass-wave-130 (online-audio-converter.com).wav-172de64118d014e992ece125f09f56f7.sample
    8229 66.ogg-4a9ce49bcd85f54a1442c8b71bb937cb.oggvorbisstr
    8229 66.ogg-953e1d31536f957c1e7bf00a726f84a5.oggvorbisstr
    7573 67.ogg-1d4c4abd405bde712d600ffedf3bc456.oggvorbisstr
    7573 67.ogg-3b941b0e181ea23c915a52f944f8b244.oggvorbisstr
    11781 68.ogg-90b46cf82d3693ec53aa4f439ecc0b59.oggvorbisstr
    11781 68.ogg-91cf63fd98a7192c9fc2381423862ef0.oggvorbisstr
    14489 69.ogg-9275ad1ab45272bf4f2cd0d69dafcb43.oggvorbisstr
    14489 69.ogg-ae9e048d17db465081c117a37547c6bd.oggvorbisstr
    10101 70.ogg-3bb974f40c2eacb8eca4f4636b1306c4.oggvorbisstr
    10101 70.ogg-eb0c67711ce08849b4f21baaefb0d394.oggvorbisstr
    12941 71.ogg-7ae391b735e4ce08d3f0608a927cf9b1.oggvorbisstr
    12941 71.ogg-97b5fde0a920fc0c2a7e6a4752ae8d56.oggvorbisstr
    13313 72.ogg-e5cfe93c7757b22df38ce7c5418d79ae.oggvorbisstr
    13313 72.ogg-f3bdb1b40072841da152d2143e78bd7d.oggvorbisstr
    10217 73.ogg-43420555360dce5111a59ad9de67c5c2.oggvorbisstr
    10217 73.ogg-70e28a6ce4644c10709a9e39bf750cc2.oggvorbisstr
    32317 74.ogg-3c879221c55bb21e5f41ed1479d6f7a0.oggvorbisstr
    32317 74.ogg-c507e2742f6fd21ef6b3ebbf15fad768.oggvorbisstr
    25725 75.ogg-161edaf8f28841cc3edef03d48d43e7a.oggvorbisstr
    25725 75.ogg-cb51aac6de90ac150d5373815622a60e.oggvorbisstr
    15277 76.ogg-53d4d50704fcc058463c602b0bb55890.oggvorbisstr
    15277 76.ogg-75a2b87e6d3b5ece38ad82b38a9768c2.oggvorbisstr
    8389 77.ogg-0be1dc4e76882081ccf85c0d855b357c.oggvorbisstr
    8389 77.ogg-14a07b416b1ad38f62e76fcd4ae7a0a1.oggvorbisstr
    48461 78.ogg-1da149398496658571057f5f4ddbd9a6.oggvorbisstr
    48461 78.ogg-dcdf6b602b18a60d4494797d687ec237.oggvorbisstr
    7225 79.ogg-146e07fdf44238427b46676fabb708e9.oggvorbisstr
    7225 79.ogg-a106f90796f0c0d75703c1d0dcce8874.oggvorbisstr
    8901 80.ogg-94127cf9c6458ca7a869636c25c1214b.oggvorbisstr
    8901 80.ogg-fddcc647ca3946f992fd7f171cc46ced.oggvorbisstr
    13033 81.ogg-3c52b1b7dbf4fb224059bfaf96e17b98.oggvorbisstr
    13033 81.ogg-4087b58ebed5ffee054d39323040e0e5.oggvorbisstr
    27249 82.ogg-8ef9e0e8ca18f299acfdedd81e51e44e.oggvorbisstr
    27249 82.ogg-e370a8a50ef0f7a6b8a8c3dcee82e79d.oggvorbisstr
    54473 83.ogg-0201d7aea65bbfc204465f9c060e40c6.oggvorbisstr
    54473 83.ogg-4b3dae474fcbb5e79ed0761e51823157.oggvorbisstr
    74429 84.ogg-b178f457a843bebe0689ebe767c3a7a5.oggvorbisstr
    74429 84.ogg-e0d07127b1ed7a10fc348625ab08988f.oggvorbisstr
    44929 85.ogg-05a985617c53ad0e6749113dc7816c80.oggvorbisstr
    44929 85.ogg-3bee0d30f82c1634852e4e616712c416.oggvorbisstr
    57545 86.ogg-0bfce987d08ffcd8cad7e8b3842f6bee.oggvorbisstr
    57545 86.ogg-3671445c3b912b5dd8f74253c92a60bb.oggvorbisstr
    30013 87.ogg-8d341fea2a7a90d58d40c2c92af18ee4.oggvorbisstr
    30013 87.ogg-fe803cf078962d522389e55cf68b4848.oggvorbisstr
    34629 88.ogg-b9be694895ecb6f903c4a46441ca1fe8.oggvorbisstr
    34629 88.ogg-ee321aa49c8f9a40c75da14d4c3c9464.oggvorbisstr
    7909 89.ogg-68a6ae1c002d354e7a236388e4644e63.oggvorbisstr
    7909 89.ogg-e264cf8d43346f9a9148b0e378fcdbf7.oggvorbisstr
    12229 90.ogg-20e2026f78a677218bdafb0c3185b6fa.oggvorbisstr
    12229 90.ogg-35ec71be61a2536df7ce0bd550d13816.oggvorbisstr
    18057 91.ogg-3553e0f4688efee2f1a3431ef0c3b3c2.oggvorbisstr
    18057 91.ogg-8447083cec41418cb5a5139f9d0858a8.oggvorbisstr
    13557 92.ogg-057f4b4214698cfd4d767986f59b8d51.oggvorbisstr
    13557 92.ogg-f744f880a81c7f0ee4e41943a168274c.oggvorbisstr
    32581 93.ogg-30b20535188172bad71de50eef46642e.oggvorbisstr
    32581 93.ogg-4fd608cf1614d114341431e34c62b03c.oggvorbisstr
    19849 94.ogg-3b434fb4ac640e503b03a2c04cd9fd09.oggvorbisstr
    19849 94.ogg-5b0c97593743f3f044eae81f6cbb048e.oggvorbisstr
    16489 95.ogg-6bb2c6c2285bdddc93d9b92d8010c79a.oggvorbisstr
    16489 95.ogg-aed6e669a2153f0715a1b0204f5da9b0.oggvorbisstr
    49221 96.ogg-a3edd929dfae4624c1eec89af4820ece.oggvorbisstr
    49221 96.ogg-a5cae7dab92924a6dd92db83776bcccf.oggvorbisstr
    16761 97.ogg-748a54fac1c42d378f59397a43d8e7bc.oggvorbisstr
    16761 97.ogg-fedc7b43b43142ce70636304cec6b2f5.oggvorbisstr
    17545 98.ogg-3f879d19e0c4e05a11acf5f714032d53.oggvorbisstr
    17545 98.ogg-85f2dd97180f7f23cf0a17614f605e47.oggvorbisstr
    17753 99.ogg-9b060bd4d6ecc7630731971d0fcc071f.oggvorbisstr
    17753 99.ogg-ac202896ef285c738f528dc334cabea6.oggvorbisstr
    966363 AinTunez-SSJ-Vegeta-Theme-_Fauxchestral-Version_.ogg-6624650fe14423a44afd9543eb9bdeba.oggvorbisstr
    766 alex.png-0d0c32e43bd35dd05a4f44f668a7a9db.ctex
    6880 all_weapons.png-950c3bfe2fe89b3fce9b603678af3b6c.ctex
    312975 anchor_action.wav-1cbf4c4e404a642e8245f6f1f6f7856c.sample
    418723 anchor_action.wav-8b3fcc7f30fded7c4bf2811cfb1519f2.sample
    631259 anchor_action.wav-d51c7d4697691f813c12d44772582729.sample
    386903 anchor_action.wav-df092f57fbcf3f8edcdc5e3fefbb76db.sample
    7929 appleeat.ogg-24b4f0d64b01e2f06c8ec05ffd746544.oggvorbisstr
    7929 appleeat.ogg-a4a9b1a70fe8526c28e4978c359b7f55.oggvorbisstr
    7914 AttackBar.png-34a428924bda893441afc268cf5795a1.ctex
    416 BarBackground.png-703ddf21a2eb9b91b6fd764ea7997bb0.ctex
    88952 BarBackground.png-9119662d40af98f9b45473beb2bd32d1.ctex
    5870 basement_menu_collapsed - Copy(1).png-10ec05b2ea2219438e2dd5edb043aad6.ctex
    236 Beam.png-8e9f21baadc570f7a6b98a941e9aa580.ctex
    9555 beep.wav-f82bb2537121fb2b826a8e5e94e8f6c3.sample
    294 Begin.png-8f6a9d0a429be7fb9eaa8b2e2b3a5460.ctex
    514316 boyz.png-313dee39e3d5ee9ed3a0ab73e519de53.ctex
    3329548 Caketown.ogg-43d01f0d1727c055a6603bac81bbc4ec.oggvorbisstr
    38441 canadit1.ogg-6659ad56ae6116e8dd8950de60c87be7.oggvorbisstr
    81788 canadite2.ogg-6152b8ddb3ad6b3046dc38d57bf3253d.oggvorbisstr
    45980 candidate3.ogg-a04a30388513881171155428a205da90.oggvorbisstr
    87380 candidate4.ogg-197ae9ab4aabf089f27a1d7eea5e8735.oggvorbisstr
    5224 Cave-Story.ttf-966010d176bab942ea476c1ffef43922.fontdata
    8633 click.ogg-141e52416b2dd464b76a853a56c8a384.oggvorbisstr
    8633 click.ogg-3c53b68c06f61d7889a762a355959cf2.oggvorbisstr
    254927 closing door.ogg-32d085d2a623bf9497312b067644e2d4.oggvorbisstr
    36427 Coin 1.wav-0d8fbdb9b07a8fa4709bd387e16a5f18.sample
    25547 Coin 2.wav-1ee06c4b95216e98659a604932161c03.sample
    36623 Coin 3.wav-f942ccab4bd2e62ed61e25352bd8f607.sample
    25479 Coin 4.wav-759b99cdc287cbe310a6c97ddfeb9892.sample
    22967 Coin 5.wav-c329b666cf96bcc4dba44cb71fb8a621.sample
    79068 curtain.png-92e807136733f115074068e746d1b6cf.ctex
    160 DialogueNextIndicator.png-d25a2be3f8c5488c82433e139e62e5a7.ctex
    16483 Dialogue_blip.wav-c0c2578e9c535f1838f5295a4ee644cf.sample
    35793 door.ogg-25652521c9eab1c5bf4b0fcd3df1f6a6.oggvorbisstr
    35793 door.ogg-4ac813bf463a49345904840b5413f09c.oggvorbisstr
    17555030 EndGameTheme.wav-f29a46bb5c7dd17d948e8bdc83010776.sample
    177019 Exit 1.wav-90840f9a5c05d089166565bed12fadb4.sample
    177015 Exit 2.wav-1bc7f136ece3f9a56fdc5809d6983507.sample
    23639 Exit 3.wav-98069acc058ec98911471650d808b014.sample
    941283 exit.wav-0dc5f79f268e475e8349e9e63f68a953.sample
    387891 exit.wav-b0223e37f1c29f03fa474ae297c8a917.sample
    496823 exit.wav-ca8e531d10e56b5bda6fe556359e28a2.sample
    278559 exit.wav-d723bd7dd15425ee80886d4dad809491.sample
    387891 exit.wav-e7e115a609ffe00b4cfb1468e3ad4ab0.sample
    231939 Explosion 1.wav-1b9ff4010a88cb693a4c40060c539a3b.sample
    56335 Explosion 2.wav-b194a06b6e83fa2c38d628a524776264.sample
    51435 Explosion 3.wav-92c8d4da52fb513081456322b1679e3b.sample
    51407 Explosion 4.wav-4b4299f349ef4bba97f8197d9335ff81.sample
    23743 Explosion 5.wav-078ffb924b2e91fc762c64c9ab787ff3.sample
    5054015 Fire.wav-041feda6bf218eae946041f56041a9a1.sample
    29304 fire5.png-60ef3f82aad22ba15c15a766ad53da6d.ctex
    141499 Fly 1.wav-7172f32c5a86b94e1786e8f12cf17803.sample
    125435 Fly 2.wav-360f7ae6d2d2368eb0ff65cd8430e4ea.sample
    40087 Fly 3.wav-9c3cf37bab48e7f9d1daaeefca8f2f88.sample
    902 gabe.png-99da5d9c0a2b3b035bebccd564ac873f.ctex
    666443 GabeFinalTheme.wav-a85050d17127d9c292099dd6a9189bb9.sample
    272 gabe_head.png-d9787d2e6eb7008db5e49846d9854a89.ctex
    10058 gBot_arm_l.png-93ffd4d5f8f10fd00d49b4b86f5d3294.ctex
    22548 gBot_arm_r.png-5dbe68126e6a223100f28fd460abd006.ctex
    29162 gBot_body.png-4089e69dd555090d8a99e41e4791e25d.ctex
    245800 gBot_complete.png-1ec336a9b720858d736bdf50fc1b8880.ctex
    11864 gBot_foot_l.png-e33713d800527d1cc06ba484a64441ad.ctex
    13796 gBot_foot_r.png-b60ea82c3318d1051b1d2ae7e6d4f338.ctex
    14442 gBot_forearm_l.png-0c8b1743536b9302d21ecae5caf76575.ctex
    22204 gBot_forearm_r.png-d020e2629551c38947aa5d9be3c9bfdc.ctex
    82248 gBot_head.png-5b8b9c4a66e4367adc115b51c81b82c9.ctex
    14354 gBot_hip.png-e18cc55e770b81b271f9a52e9b7d4821.ctex
    36420 gBot_jaw.png-164dc2476f85aca3ffd59b2554c107b4.ctex
    9062 gBot_leg_l.png-dd028368c324f074e7fc89aa204c224b.ctex
    11254 gBot_leg_r.png-4e911ac43e2767898936431c356899f8.ctex
    369460 gBot_pieces.png-969965865bf2ceb2d47fde928b660bf0.ctex
    13472 gBot_shin_l.png-b511ea3276dc6f9e0013fbee44d358ea.ctex
    15370 gBot_shin_r.png-33ab4d653e5518b9a972deb57a39e719.ctex
    28245 gem.ogg-572edeede5455d7438359ca4a0720a52.oggvorbisstr
    28245 gem.ogg-7de7d0e7cd0f61c038110716083ca828.oggvorbisstr
    140 GodotTIE_icon.png-06c5755e573090fa68219dcd4c5b75cc.ctex
    2554 HealthBarBackground.png-8e0e6a5d27b4faf98b758732f153f9b8.ctex
    2252 HealthBarFill.png-aef7bac3b54a815db8eff2373c5a8537.ctex
    240599 HeartBreak.wav-891c8b77b794695686024a34fb37dc69.sample
    25992 hit - yellow.png-54161317c27f5b48ffec73b83491fcec.ctex
    15731 Hit 1.wav-8653bbcc34f851435f808f211aeaaf68.sample
    12703 Hit 2.wav-7e9c1411a902c95aa47d0ab2e42a042f.sample
    18979 Hit 3.wav-a199017df304434785917ee6f7edfdec.sample
    10515 Hit 4.wav-0522e46258b30d06cff93b62b14d8e46.sample
    13003 Hit 5.wav-3c017acfd0fa811c01de3ac3c4c3790c.sample
    13003 Hit 6.wav-031c267de32370775fe8bf30b4963dee.sample
    1520 icon.png-1ada42475fe106c59fb9885a73678c1a.ctex
    94 Indicator.png-74151ad4fec335bf602d52bb1a82c875.ctex
    1859676 IntroAudio.ogg-488912fd17e567a215a79f10f81c9c41.oggvorbisstr
    204 Item 3-1.png.png-fd8f6d57c2d922973d541e7f4c4a0564.ctex
    41395 Jump 1.wav-c34750d2ad2be12b182a7cae8c1f6a73.sample
    41395 Jump 2.wav-942c6b51d17f9b5b87c29d78187e46ec.sample
    24783 Jump 3.wav-c1dda51765ec7eaadcc8a2d88e8d11e2.sample
    27563 Jump 4.wav-c34007316346413bc129b1f58c631c84.sample
    19641 key.ogg-4f940cbe991bdf5e77d6319ad11b8e2f.oggvorbisstr
    19641 key.ogg-91e5952ee64f32b49fefe7fbd6cebb0b.oggvorbisstr
    69223 laser1.wav-c40ea5447e4cb217d477a48929d15954.sample
    75211 laser2.wav-e40e9bba317d16218acc7784b6bc61fb.sample
    71651 laser3.wav-18f8ab526db6cbaf1dec82907453e391.sample
    62355 laser4.wav-1a251cf2a68c16e379900bbccba0a7ed.sample
    254 LeftHeart.png-2db5eb4b041b76afb77f34ddad95449d.ctex
    194555 link.wav-4bc39897d7da5b6f5862af2c3b3d38bf.sample
    317915 link.wav-88e4f6bf0ff92e5c269ad6a078e49410.sample
    224391 link.wav-9413ec4baa452ed4f2c9bfca89bc7840.sample
    261455 link.wav-ac5d3887648c31c273322a401c809595.sample
    54949 lvlup.ogg-0f6b9513aa0f9405d91ec42dceda34ca.oggvorbisstr
    54949 lvlup.ogg-48a9f16360b1172189e8d8170090b219.oggvorbisstr
    355707 magnet_action.wav-3972a1491d9974908c4a6fd3506efa66.sample
    446291 magnet_action.wav-86ae3ddba16986d2e89d510998948094.sample
    342391 magnet_action.wav-d9f82ef9aa70c8fdf68802cd334e80bd.sample
    460515 magnet_action.wav-e1cdb4409e747ce1ff0e91640a5448ee.sample
    213407 magnet_off.wav-504b939aca47ca4d9bd61284901c233f.sample
    202443 magnet_off.wav-6b3397e72127d723d1e20df77554ca40.sample
    184151 magnet_off.wav-b0a6a5462a828b1bdf6c51f6cf126c72.sample
    1063883 magnet_off.wav-e5bd9a49a291c2c218e219dcb3db4a5e.sample
    371971 magnet_on.wav-1f7ebe9dfb29d557adb45c77d985dbe7.sample
    128859 magnet_on.wav-3d961612313f18c3e01829f93f711392.sample
    887439 magnet_on.wav-47e8dc620731870a4e13cf4bfe8764e2.sample
    355615 magnet_on.wav-9accdfee6d25c42b4530d8f154a1e6a5.sample
    174663 magnet_start.wav-15b5e6a686ebaf48052ed64816210630.sample
    303763 magnet_start.wav-429c3115974156251464851d2e70a793.sample
    182715 magnet_start.wav-b931b7e147d115b3dbd79f302de8b344.sample
    1028587 magnet_start.wav-f4c84f1c601b74f1c793618e455df73d.sample
    691487 Main MenuOST .ogg-b28d6c2237574d27117b0462eb950f71.oggvorbisstr
    823275 MalocchioPortalSFX.wav-bee3427694c50eaf188dcfa88748f9c6.sample
    592 MalocchioSpriteSheet(1).png-f252a17d7e9a4ad8fc0c083efbda7a96.ctex
    584 MalocchioSpriteSheet.png-8ec58e8a0fca8055f5ece80df28778c1.ctex
    4632 menu_normal.png-71cef92c36c937fd13512c9f89b63b16.ctex
    770 mike.png-66556d68554d99982f579492239c0e0f.ctex
    3888 mitch-sprite-sheet.png-5df4b7f5e44101eacae02e1401af7f70.ctex
    3888 mitch-sprite.png-d0e9d188bc15c01a38bb25795a539530.ctex
    4002061 MitchSoundTrack.ogg-b872473ee6e8d1cac17e967da2e4b530.oggvorbisstr
    610 Mitch_head.png-bade7795dde538a7e46c991df5e92273.ctex
    304 Mitch_hip.png-2c04a870ceb42a333b10a0f6dbc7ac06.ctex
    298 Mitch_left_foot.png-0fdfa45206d3675001c5d5d50589c97f.ctex
    242 Mitch_left_shin-sheet.png-ec800980a42d2c89c4f85e1cece85719.ctex
    238 Mitch_left_shin.png-8dc1ffd7c72b15b8390efa006cdbf94d.ctex
    196 Mitch_left_thigh-sheet.png-fc52cbf64e8bb7fc7289379e47cec365.ctex
    186 Mitch_left_thigh.png-2faf49b8ec696486833bb2d109861a38.ctex
    204 Mitch_leg.png-a510f6860790456c9ff5e49e2a87660b.ctex
    276 Mitch_right_foot.png-1f89cb4b8e7dad8eada5fd475530cb6a.ctex
    254 Mitch_right_shin-sheet.png-d65e9457eaeb195e4f4119bafa9fb6b5.ctex
    246 Mitch_right_shin.png-beb3d7233a21f6a5ce45f156d5fafe99.ctex
    238 Mitch_right_thigh-sheet.png-cde0859a90bc2fd664f74616b30a3f49.ctex
    230 Mitch_right_thigh.png-d74a04679be2ef802926c60b7538d44c.ctex
    940 mitch_torso.png-eb81d53c44f0b108ab800d92726a4032.ctex
    940 mitch_torsod.png-f201068b8172873c1e01628d550bfae9.ctex
    474 M_RightattackLeg.png-3cf8f67f8569edc1b582050c669ebea4.ctex
    1428 NewMalPort.png-3f715236c1ac246effe62ef815601a32.ctex
    22287 Noise Select 1.wav-627ca166b41796b7820b06c8c024e30c.sample
    22287 Noise Select 2.wav-4dbdcec65f891955f9a9471866355d6e.sample
    26491 Noise Select 3.wav-efbfd38ad0f3d1c477582e846772f0aa.sample
    1418553 One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX) (online-audio-converter.com).wav-c32555c6b53212a2c709a6c192eb9e9d.sample
    212183 One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3-a24d834623a9341664a28537088ec78f.mp3str
    862016 One Man Symphony - Royalty Free Soundtrack Collection - 142 Random Noise 5 (SFX) (online-audio-converter.com).wav-9d8af39f8f3a9bcd7ea3bc9fddcc41cc.sample
    3733197 Ove Melaa - Dark Loop.ogg-53c218e5e64db152c448bbbb8f1fae17.oggvorbisstr
    3733197 Ove Melaa - Dark Loop.ogg-65f2e3a5aa2e46b3c6a041868207b74e.oggvorbisstr
    3733197 Ove Melaa - Dark.ogg-028b4f2b49222030b095981c56edf774.oggvorbisstr
    3733197 Ove Melaa - Dark.ogg-b3b0ed2e381d282095c886ed8036e007.oggvorbisstr
    301859 Ove Melaa - DrumLoop 1 64BPM.mp3-288df78cafa53072e64aaec2ad279b45.mp3str
    172815 Ove Melaa - DrumLoop 1.mp3-4631ae21989c2ed5cb379377d1c0655a.mp3str
    795169 Ove Melaa - General Snus Loop A.ogg-7552467fbe0bea1e9e20a138075296e2.oggvorbisstr
    795169 Ove Melaa - General Snus Loop A.ogg-d470a6c68c8985a058296a6b92dd253b.oggvorbisstr
    788049 Ove Melaa - General Snus Loop B.ogg-67d9dd8f1738962e4d2c6f514a2e293d.oggvorbisstr
    788049 Ove Melaa - General Snus Loop B.ogg-f2297e5600bab8d4a3c55120c4806a04.oggvorbisstr
    4268187 Ove Melaa - Heaven Sings.mp3-fa3d4e2a08d38905b955eda01e31e5b3.mp3str
    2120515 Ove Melaa - High Stakes,Low Chances.mp3-6700d82e0dc5f5dea215e72577251333.mp3str
    1313855 Ove Melaa - Italo Unlimited.mp3-4fec85f5a7b6d8851b7f54c43d2e4df9.mp3str
    1376027 Ove Melaa - Power Of Thy YES.mp3-f50e3f7610962aee87d053a022fa9c48.mp3str
    1219815 Ove Melaa - Psycho Behind The Keys.mp3-ada46d228631851482fa862a21f5d002.mp3str
    459755 Ove Melaa - Supa Powa Loop A.mp3-44432b576ba5a24a55227d228b1de78d.mp3str
    845219 Ove Melaa - Super Ninja Assasin.mp3-69b7948b4bdba4fb6d211b03b37cabd9.mp3str
    3361319 Ove Melaa - Theme Crystalized .mp3-371153322d9d781fad8bdc3647bd7e1c.mp3str
    1165479 Ove Melaa - They Ate My Family.mp3-138fd7ab2c12d10f42b9402659aa4ea0.mp3str
    2744831 Ove Melaa - Times.mp3-0042dc37fc731f738cad3e5e36ed2259.mp3str
    486333 Ove Melaa - Tube Ambient Loop.ogg-aafa18de9e998ae7621551098ba2fa90.oggvorbisstr
    486333 Ove Melaa - Tube Ambient Loop.ogg-de099727f94cdbaa59d138fff27265b6.oggvorbisstr
    258495 Ove Melaa - Whoozer.mp3-6bb4fe488b4d414d5ef107609739003d.mp3str
    459743 Ove Melaa -Supa Powa C.mp3-1f0a3b9a74c2e3221689c0f2f60700e1.mp3str
    459743 Ove Melaa Supa Powa Loop B.mp3-3471bb366f3bcf2cf0c5c535457cfe94.mp3str
    248449 OveMelaa - Trance Bit Bit Loop.ogg-5492b901b4df14e1c44fbdfad1ccb4d0.oggvorbisstr
    248449 OveMelaa - Trance Bit Bit Loop.ogg-5c8b0d221bf8fc2e1f6866de832d2586.oggvorbisstr
    228 PaintBrush.png-08f1045f226adb8132848bf557ee39bd.ctex
    180211 part.wav-743d123f3fb6ce8cb21220c16f6a297d.sample
    180087 part.wav-c4e58f73886045f39acb85f478c84a27.sample
    180211 part.wav-da25bf5756a353d5a21057f348a0ed57.sample
    190815 part.wav-de3617382f8a67a5ab83464e9ef24304.sample
    61835 part.wav-ea818bebd2f37159d3c9dbbce1a73f82.sample
    94 Pixel.png-fb753cc92e60991e3098c748a7b25cf9.ctex
    27545 pot.ogg-2c0c801978ca515405c7ad221c16f3a4.oggvorbisstr
    27545 pot.ogg-ef0cbfdc7a9939c85d9d51dfda8e300f.oggvorbisstr
    13569 potpickup.ogg-37faa0e798579355886aaccace2c3638.oggvorbisstr
    13569 potpickup.ogg-aa9e7369d26bbb6331350607a7f4108d.oggvorbisstr
    80939 Powerup 1.wav-5b2c31e88a2dd2ef0e71269bddccdb51.sample
    65007 Powerup 2.wav-78a0d3a9ed496fae20473e38a1066503.sample
    22107 Powerup 3.wav-76c76a2dc903189849333d77154e7bff.sample
    10272 RadialGradient.png-260e8fabe00d83a07da839326a778fa3.ctex
    670 rafi.png-7f3cbc12dc3a3afc348c10438dc09c71.ctex
    232 RightHeart.png-7fcdeaceaa33b2e8eaa1b562e0b8b459.ctex
    10515 Select 1.wav-91cb15aa8a21aed4c56451b25d4f3913.sample
    12167 Select 2.wav-994d777ae31913661125c4d26dae2a3e.sample
    10515 Select 3.wav-81c007af9b8c38d9efdab4418975738e.sample
    26635 Select 4.wav-294649f9459131a956d259b63b70e853.sample
    28955 Shoot 1.wav-efacf8ff3d191cd4d79b645a20f2b118.sample
    10871 Shoot 2.wav-f75bee005caf257058fea984e6889622.sample
    19247 Shoot 3.wav-238382b06af924d9472865e6e17827cb.sample
    7819 slkscrb.ttf-1145a656fc08278db5f184ecb536e388.fontdata
    1335975 Stage3Mitch.ogg-9d10ad1f6b880e25ded737cb00f9259e.oggvorbisstr
    22901 swhit.ogg-0cbbf6221fa071ac82d8a1f315378559.oggvorbisstr
    22901 swhit.ogg-30c8c3dcb318d465ea83a925b49ffb35.oggvorbisstr
    33479 swish-7.wav-453c19b72e9c92e689898bcdef1e8773.sample
    135307 swish8mod.wav-f64f291d0f5b122cccac9a2e8a196df0.sample
    49245 s_gem.ogg-1a29f4c0a6bf8d25c009ae19a6ac71bb.oggvorbisstr
    49245 s_gem.ogg-2cf1b50a0a725c3e446365fbc9f8d936.oggvorbisstr
    10515 Talk 1.wav-abc76ea69171d749ea9deca15db635b9.sample
    10515 Talk 2.wav-fee75e88a2c872b14d71d819e96ff077.sample
    10515 Talk 3.wav-829ac2bf623012d5f192ea8e72a118fa.sample
    10515 Talk 4.wav-a32bbe40935f3225e253a96a52efe570.sample
    158 TextBoxSprite.png-22a52394f2f15a32c1723ab537a31d29.ctex
    8794 TItle Text.png-3bdcb90597b495ae4378643c49328122.ctex
    832 trash_bin.png-9a44779316632ec91e6484deabd54eed.ctex
    196 trash_bin_back.png-a352232cd1e2586573a80bd4db322f19.ctex
    426 trash_bin_front.png-d51157103f11d8de7f5ef9921e19f654.ctex
    224587 unlink.wav-40184bbc9f190ea08185ac6960d12978.sample
    193407 unlink.wav-7523888ae81e5d5a1a25bd2b5bd4f31a.sample
    161055 unlink.wav-824279be18b7814a240faaff7fbeed87.sample
    180955 unlink.wav-f220a9b7e1885d59b7b676b3b9b620d6.sample
    58994 VT323-Regular.ttf-066baf624b80143b6ee2b96955d0a070.fontdata
    1929576 Walk_in.wav-223d15176a905c7b3c9c778d19f104d9.sample
    54427 wall.wav-30bae56a6a348e504a2b99ba8120dbd9.sample
    168771 wall.wav-5e2c428fe635cbc7178724c1ffa430e1.sample
    158167 wall.wav-7ecd3a278b05cf548d4fe5cf1652e80a.sample
    254815 wall.wav-a12b2bbf9c541bd79ea39b126d982685.sample
    214235 wall.wav-dec73031206f3514db6cced02b9136fa.sample
    882559 warning.wav-6c13cf618e300c3eb1579a2eace68290.sample
    256 weapon_0.png-4990cf21938ac4d3c4714ad9da78fc49.ctex
    248 weapon_1.png-af6cc5c6a7d954eb9d6761858e3101cd.ctex
    344 weapon_10.png-1e64e5638592fe589d5a7481afb58ea9.ctex
    260 weapon_11.png-f06932c8e294c7dc4430d9bbe9d74b97.ctex
    234 weapon_12.png-7f01493e19a18600ae38dafc33309b10.ctex
    244 weapon_13.png-634ee4ef3b7a41879caec783a1dbce31.ctex
    334 weapon_14.png-7cace00b1f54a27d7c4b6ef37998d277.ctex
    206 weapon_15.png-00178cdeb62793ac9f58817a192380e4.ctex
    222 weapon_16.png-67825575a70040cc5f908c5845662770.ctex
    228 weapon_17.png-3b89e172bfc86446e4ae26a127febb32.ctex
    238 weapon_18.png-e141efcb3c7b5027e1900d4488008bc3.ctex
    310 weapon_19.png-7691958ca8ea29db045af58a06725a24.ctex
    242 weapon_2.png-618430533c8bcd2a33cec61060bea249.ctex
    274 weapon_20.png-aa534b65de793e1f9e04b32226712657.ctex
    304 weapon_21.png-2ba7624a5163919215b42355c1645632.ctex
    272 weapon_22.png-e167dfab1a10325b1ac5ddc6c891cbb2.ctex
    212 weapon_23.png-1f6b9b1565363f8c293aac74af7efc2f.ctex
    234 weapon_24.png-642280800b2872af64983507e7e7c021.ctex
    222 weapon_25.png-e6a138ad5d5754679e2efed2404ad27f.ctex
    210 weapon_26.png-86da38d0c274ecf2f90561716b51dcf1.ctex
    222 weapon_27.png-379883d75c9c620c6b674c6d1fd0b1bf.ctex
    208 weapon_28.png-445dd43daa206d77309cd249ad86d5f2.ctex
    236 weapon_29.png-e4802ef4a07e48dad88050f1e53a4e5a.ctex
    248 weapon_3.png-8aa59d5abf6404ab7c3d6f1c88955349.ctex
    174 weapon_30.png-55e203a674af1527ffddd80cfdc5be7c.ctex
    368 weapon_31.png-797c1e885f1e6b1c1bd5939fa8ac9f4f.ctex
    176 weapon_32.png-303d48d19b770e778f1179e4ef46c797.ctex
    276 weapon_33.png-b4623abf2ebcbf1b628a2fe0ac9fc611.ctex
    196 weapon_34.png-03908e6813d8bf431c8b2efcbbefa31d.ctex
    308 weapon_35.png-989f64135f9cec730610e911c760a7a2.ctex
    292 weapon_36.png-2f83c05bfae28d50971d412f8d258565.ctex
    310 weapon_37.png-2719d8ef64da9bf7433ce2051852cb1e.ctex
    288 weapon_38.png-7a998810328737861517156f87d4475f.ctex
    284 weapon_39.png-e3224b6926468e1b1b9225e408c47c7c.ctex
    292 weapon_4.png-0c091e50ce98b664e6f6fb6f9351b0e6.ctex
    308 weapon_40.png-16d0d63bb5d3641ad57021a7dc930f98.ctex
    266 weapon_41.png-ebbdd23426c3f02273e929f5bc6d605c.ctex
    288 weapon_42.png-5314363a635030758742d84ea5036cd1.ctex
    262 weapon_43.png-e11787bd8870f6b4c8b98534df59db1d.ctex
    234 weapon_44.png-3a6258a24a18e04ba54e7b07408ee98e.ctex
    260 weapon_45.png-cc4d153347227e110c6bdc58b4701e50.ctex
    256 weapon_46.png-dfb2f877e83e88b28e6c0e5ceae53bc3.ctex
    224 weapon_47.png-e8ec487d3e32f56c3c89c6a5b64e8577.ctex
    314 weapon_48.png-b0d4be429700c58b7f5b3cd200773767.ctex
    312 weapon_49.png-c5fe9d949b10b87501eac1de7bdb05d5.ctex
    330 weapon_5.png-913ddb7e752284df4d0ee1a8afe5998b.ctex
    274 weapon_50.png-555f74d83c3819a979558759ba382dd1.ctex
    322 weapon_6.png-1c5549ad81cd4248fc0719cc1bd4157f.ctex
    334 weapon_7.png-fbc8b87d38d8e4dafa8d16fc6d879097.ctex
    330 weapon_8.png-6b7cf9d6ff5762ceea78a71d3246cde2.ctex
    54097 win.ogg-732571dd3fb7dd01758bd820e86c2f62.oggvorbisstr
    54097 win.ogg-854069a4b0760feabb8f57d85895c796.oggvorbisstr
    21207 Wrong 1.wav-67afb7e91c353947208c21f92eb5eb7e.sample
    21207 Wrong 2.wav-e9bcf23c784ba1991988208f4c4af9c3.sample
    11819 Wrong 3.wav-aa1e7ce8106f9d508aa31ba67f8aba11.sample
    GodotTIE_icon.png-06c5755e573090fa68219dcd4c5b75cc.ctex
    Ove Melaa - Psycho Behind The Keys.mp3-ada46d228631851482fa862a21f5d002.mp3str
    Ove Melaa - Dark.ogg-028b4f2b49222030b095981c56edf774.oggvorbisstr
    Ove Melaa - High Stakes,Low Chances.mp3-6700d82e0dc5f5dea215e72577251333.mp3str
    Ove Melaa - Super Ninja Assasin.mp3-69b7948b4bdba4fb6d211b03b37cabd9.mp3str
    Ove Melaa - Dark Loop.ogg-65f2e3a5aa2e46b3c6a041868207b74e.oggvorbisstr
    Ove Melaa - General Snus Loop A.ogg-d470a6c68c8985a058296a6b92dd253b.oggvorbisstr
    Ove Melaa - General Snus Loop B.ogg-f2297e5600bab8d4a3c55120c4806a04.oggvorbisstr
    Ove Melaa - Supa Powa Loop A.mp3-44432b576ba5a24a55227d228b1de78d.mp3str
    Ove Melaa - They Ate My Family.mp3-138fd7ab2c12d10f42b9402659aa4ea0.mp3str
    Ove Melaa - Tube Ambient Loop.ogg-de099727f94cdbaa59d138fff27265b6.oggvorbisstr
    Ove Melaa - Whoozer.mp3-6bb4fe488b4d414d5ef107609739003d.mp3str
    Ove Melaa -Supa Powa C.mp3-1f0a3b9a74c2e3221689c0f2f60700e1.mp3str
    Ove Melaa Supa Powa Loop B.mp3-3471bb366f3bcf2cf0c5c535457cfe94.mp3str
    OveMelaa - Trance Bit Bit Loop.ogg-5492b901b4df14e1c44fbdfad1ccb4d0.oggvorbisstr
    01.ogg-664a81b97321ae60fcd7ba4e7a037268.oggvorbisstr
    02.ogg-cd7432d44ec0b9b5f87efc6349b105d9.oggvorbisstr
    03.ogg-14104149cc1edb5aa893701ecf0ad3d3.oggvorbisstr
    04.ogg-3461da4aac285e04bc538723e24a7312.oggvorbisstr
    05.ogg-cd4046baeb62a280f2508fb36f7b8c89.oggvorbisstr
    06.ogg-88e88c4582d73a0615507d5330438542.oggvorbisstr
    07.ogg-7593bfe54f741f37a053c969d6b18676.oggvorbisstr
    08.ogg-8484c51a6890c792f622e9de176b9545.oggvorbisstr
    09.ogg-1152e539a952138284dffab23296d080.oggvorbisstr
    10.ogg-80b67d0c69166647dba3ac8aaa517f4a.oggvorbisstr
    11.ogg-5b78c4972ade076bb42f442b069c4f9f.oggvorbisstr
    12.ogg-89bc5cddd0bf199efc45ce8052438e8c.oggvorbisstr
    13.ogg-19931d16f5d903e99ad97f975af3a6f5.oggvorbisstr
    14.ogg-7441f379d8154151ca69e8a50000e9b8.oggvorbisstr
    15.ogg-60d8834f85cc7da2367315d326972680.oggvorbisstr
    16.ogg-0833341cc279d1697ed1c369b4069130.oggvorbisstr
    17.ogg-00a3318c2bd739e24cb9ef43f00305c3.oggvorbisstr
    18.ogg-db2640896e12d4593edb89be63cc3a5f.oggvorbisstr
    19.ogg-ebba6baa82d4fdef13ddd4651b7f1e5f.oggvorbisstr
    20.ogg-fb4e702f3fe34e3b4fd3033b1cc50981.oggvorbisstr
    21.ogg-fa5340efb8555f2c8eab7a335dcf55ac.oggvorbisstr
    22.ogg-15b7710039d5c38411c4d69eb818b840.oggvorbisstr
    23.ogg-c65c701e39b8027e8fc7ac9dd832f633.oggvorbisstr
    24.ogg-35ad5d9c9e130940df2ba3fa22809e54.oggvorbisstr
    25.ogg-8042adf9b8c14726ab9d9c184c9f8cd0.oggvorbisstr
    26.ogg-32ed7cc0d6ca0f2aefcd7122a2d3ec32.oggvorbisstr
    27.ogg-d4c0ffcdc8114ff70f3a5e6ee44fd0bf.oggvorbisstr
    28.ogg-6dd0092669c27eda0a7f5eac79ca78e0.oggvorbisstr
    29.ogg-fbe935075c97be84915fa4b273cbd206.oggvorbisstr
    30.ogg-b9f39558d2157ba2fab646277e68633c.oggvorbisstr
    31.ogg-3355865db9e6b22f535b804ee7eb27da.oggvorbisstr
    32.ogg-5609aef42ba4d4a9a2be97bb282fdbd0.oggvorbisstr
    33.ogg-6922e18fb970519b56c2428109697020.oggvorbisstr
    34.ogg-c906b8fc64f76283fabc88302812b1aa.oggvorbisstr
    35.ogg-bfa8414fc7adf70f5fa4c6213083d1bb.oggvorbisstr
    36.ogg-3f9a644bb87d455d506a232dc75f2d78.oggvorbisstr
    37.ogg-48384c56ba7a9950f2c615f2ff5aafa6.oggvorbisstr
    38.ogg-ba76cc1ca264d71c982070902d9bc63a.oggvorbisstr
    39.ogg-1a81c65015217be60b33781a8d19cf2c.oggvorbisstr
    40.ogg-f77a26984f12be3ee25bd35fb6bc3669.oggvorbisstr
    41.ogg-ca3ed990bcc566d591392d6249c644c7.oggvorbisstr
    42.ogg-860470947cf9ca138c80c86e7ea0b2f0.oggvorbisstr
    43.ogg-e866cd95f462379686d4dc788e4e9fd2.oggvorbisstr
    44.ogg-f49e98d22badfe0297482237ddd69f0b.oggvorbisstr
    45.ogg-3d395ca50787a12d3d767b2a310f7935.oggvorbisstr
    46.ogg-d8e1792601f9681001e28c674d6437f0.oggvorbisstr
    47.ogg-da8970e91549f66dddf154f3763409c1.oggvorbisstr
    48.ogg-3335404a61cd24e516322672fd665242.oggvorbisstr
    49.ogg-bc95a51610cfab762771e53eb4814bef.oggvorbisstr
    50.ogg-9eb035a1d2622ae185014b5946e0fa87.oggvorbisstr
    51.ogg-35abeac3dea1b12aeff4ba07e40b95b7.oggvorbisstr
    52.ogg-020c7171ca3fcfe29eabcd844bc0457a.oggvorbisstr
    53.ogg-cfd7f7478837cbaf31591486d835599e.oggvorbisstr
    54.ogg-ca8f3649ce5f1ba3dd438c854ce2cff1.oggvorbisstr
    55.ogg-4b144389bd0e8cd2bf7b88956e2f7056.oggvorbisstr
    56.ogg-0b6ca09c2d15cbab464617f384d7270f.oggvorbisstr
    57.ogg-6a4b1520e8e0d94fc2d80759c74dd86c.oggvorbisstr
    58.ogg-09051c1f585f8d549790e5857bbcbf8b.oggvorbisstr
    59.ogg-6d60994f050ab33f1bff5e0d9e2d821b.oggvorbisstr
    60.ogg-c347eb7bf481ca5bb175d4a045ab3b97.oggvorbisstr
    61.ogg-f9167d1369c35dfd2bc3ddd615a3ee64.oggvorbisstr
    62.ogg-3259b872fdb59568e68f2c14e38eb5e0.oggvorbisstr
    63.ogg-9dbdf35134aa838dccf0ca38f69a9d29.oggvorbisstr
    64.ogg-54a01758affdc1f5e5176868e49ade8d.oggvorbisstr
    65.ogg-eee57d8540b7628a96516cda92e4270f.oggvorbisstr
    66.ogg-953e1d31536f957c1e7bf00a726f84a5.oggvorbisstr
    67.ogg-3b941b0e181ea23c915a52f944f8b244.oggvorbisstr
    68.ogg-91cf63fd98a7192c9fc2381423862ef0.oggvorbisstr
    69.ogg-ae9e048d17db465081c117a37547c6bd.oggvorbisstr
    70.ogg-eb0c67711ce08849b4f21baaefb0d394.oggvorbisstr
    71.ogg-97b5fde0a920fc0c2a7e6a4752ae8d56.oggvorbisstr
    72.ogg-e5cfe93c7757b22df38ce7c5418d79ae.oggvorbisstr
    73.ogg-70e28a6ce4644c10709a9e39bf750cc2.oggvorbisstr
    74.ogg-3c879221c55bb21e5f41ed1479d6f7a0.oggvorbisstr
    75.ogg-161edaf8f28841cc3edef03d48d43e7a.oggvorbisstr
    76.ogg-53d4d50704fcc058463c602b0bb55890.oggvorbisstr
    77.ogg-14a07b416b1ad38f62e76fcd4ae7a0a1.oggvorbisstr
    78.ogg-dcdf6b602b18a60d4494797d687ec237.oggvorbisstr
    79.ogg-146e07fdf44238427b46676fabb708e9.oggvorbisstr
    80.ogg-94127cf9c6458ca7a869636c25c1214b.oggvorbisstr
    81.ogg-4087b58ebed5ffee054d39323040e0e5.oggvorbisstr
    82.ogg-8ef9e0e8ca18f299acfdedd81e51e44e.oggvorbisstr
    83.ogg-0201d7aea65bbfc204465f9c060e40c6.oggvorbisstr
    84.ogg-e0d07127b1ed7a10fc348625ab08988f.oggvorbisstr
    85.ogg-3bee0d30f82c1634852e4e616712c416.oggvorbisstr
    86.ogg-0bfce987d08ffcd8cad7e8b3842f6bee.oggvorbisstr
    87.ogg-fe803cf078962d522389e55cf68b4848.oggvorbisstr
    88.ogg-ee321aa49c8f9a40c75da14d4c3c9464.oggvorbisstr
    89.ogg-e264cf8d43346f9a9148b0e378fcdbf7.oggvorbisstr
    90.ogg-35ec71be61a2536df7ce0bd550d13816.oggvorbisstr
    91.ogg-8447083cec41418cb5a5139f9d0858a8.oggvorbisstr
    92.ogg-057f4b4214698cfd4d767986f59b8d51.oggvorbisstr
    93.ogg-4fd608cf1614d114341431e34c62b03c.oggvorbisstr
    94.ogg-3b434fb4ac640e503b03a2c04cd9fd09.oggvorbisstr
    95.ogg-aed6e669a2153f0715a1b0204f5da9b0.oggvorbisstr
    96.ogg-a5cae7dab92924a6dd92db83776bcccf.oggvorbisstr
    97.ogg-748a54fac1c42d378f59397a43d8e7bc.oggvorbisstr
    98.ogg-85f2dd97180f7f23cf0a17614f605e47.oggvorbisstr
    99.ogg-ac202896ef285c738f528dc334cabea6.oggvorbisstr
    101.ogg-b147ae87b46a72bcd3748b4ae00c2553.oggvorbisstr
    102.ogg-717a674bbc6c917d651a6ddf8ed1dfb1.oggvorbisstr
    103.ogg-05466e2e15b61ca089d6ddf272aebec0.oggvorbisstr
    104.ogg-c204a743e4b43e71ea34904c07ba556b.oggvorbisstr
    105.ogg-5e33628a888094926c246d08a5fa49de.oggvorbisstr
    106.ogg-5afa336d11f51ea551a6552ea7538ac1.oggvorbisstr
    107.ogg-ea26e40cd1a4d155e29ffc8fcd1213cc.oggvorbisstr
    108.ogg-7acb469d46f9fa327fa92abc9083e075.oggvorbisstr
    109.ogg-e9f3ed8b1878f97762160af59c933545.oggvorbisstr
    110.ogg-712327909e5425ab45088d2caca295e5.oggvorbisstr
    111.ogg-1e743f910956ba4c66699e3d4e82f30c.oggvorbisstr
    appleeat.ogg-a4a9b1a70fe8526c28e4978c359b7f55.oggvorbisstr
    click.ogg-141e52416b2dd464b76a853a56c8a384.oggvorbisstr
    door.ogg-25652521c9eab1c5bf4b0fcd3df1f6a6.oggvorbisstr
    gem.ogg-7de7d0e7cd0f61c038110716083ca828.oggvorbisstr
    key.ogg-4f940cbe991bdf5e77d6319ad11b8e2f.oggvorbisstr
    lvlup.ogg-0f6b9513aa0f9405d91ec42dceda34ca.oggvorbisstr
    pot.ogg-ef0cbfdc7a9939c85d9d51dfda8e300f.oggvorbisstr
    potpickup.ogg-aa9e7369d26bbb6331350607a7f4108d.oggvorbisstr
    swhit.ogg-0cbbf6221fa071ac82d8a1f315378559.oggvorbisstr
    s_gem.ogg-2cf1b50a0a725c3e446365fbc9f8d936.oggvorbisstr
    win.ogg-732571dd3fb7dd01758bd820e86c2f62.oggvorbisstr
    IntroAudio.ogg-488912fd17e567a215a79f10f81c9c41.oggvorbisstr
    Main MenuOST .ogg-b28d6c2237574d27117b0462eb950f71.oggvorbisstr
    Stage3Mitch.ogg-9d10ad1f6b880e25ded737cb00f9259e.oggvorbisstr
    Coin 1.wav-0d8fbdb9b07a8fa4709bd387e16a5f18.sample
    Coin 2.wav-1ee06c4b95216e98659a604932161c03.sample
    Coin 3.wav-f942ccab4bd2e62ed61e25352bd8f607.sample
    Coin 4.wav-759b99cdc287cbe310a6c97ddfeb9892.sample
    Coin 5.wav-c329b666cf96bcc4dba44cb71fb8a621.sample
    Exit 1.wav-90840f9a5c05d089166565bed12fadb4.sample
    Exit 2.wav-1bc7f136ece3f9a56fdc5809d6983507.sample
    Exit 3.wav-98069acc058ec98911471650d808b014.sample
    Explosion 1.wav-1b9ff4010a88cb693a4c40060c539a3b.sample
    Explosion 2.wav-b194a06b6e83fa2c38d628a524776264.sample
    Explosion 3.wav-92c8d4da52fb513081456322b1679e3b.sample
    Explosion 4.wav-4b4299f349ef4bba97f8197d9335ff81.sample
    Explosion 5.wav-078ffb924b2e91fc762c64c9ab787ff3.sample
    Fly 1.wav-7172f32c5a86b94e1786e8f12cf17803.sample
    Fly 2.wav-360f7ae6d2d2368eb0ff65cd8430e4ea.sample
    Fly 3.wav-9c3cf37bab48e7f9d1daaeefca8f2f88.sample
    Hit 1.wav-8653bbcc34f851435f808f211aeaaf68.sample
    Hit 2.wav-7e9c1411a902c95aa47d0ab2e42a042f.sample
    Hit 3.wav-a199017df304434785917ee6f7edfdec.sample
    Hit 4.wav-0522e46258b30d06cff93b62b14d8e46.sample
    Hit 5.wav-3c017acfd0fa811c01de3ac3c4c3790c.sample
    Hit 6.wav-031c267de32370775fe8bf30b4963dee.sample
    Jump 1.wav-c34750d2ad2be12b182a7cae8c1f6a73.sample
    Jump 2.wav-942c6b51d17f9b5b87c29d78187e46ec.sample
    Jump 3.wav-c1dda51765ec7eaadcc8a2d88e8d11e2.sample
    Jump 4.wav-c34007316346413bc129b1f58c631c84.sample
    Noise Select 1.wav-627ca166b41796b7820b06c8c024e30c.sample
    Noise Select 2.wav-4dbdcec65f891955f9a9471866355d6e.sample
    Noise Select 3.wav-efbfd38ad0f3d1c477582e846772f0aa.sample
    Powerup 1.wav-5b2c31e88a2dd2ef0e71269bddccdb51.sample
    Powerup 2.wav-78a0d3a9ed496fae20473e38a1066503.sample
    Powerup 3.wav-76c76a2dc903189849333d77154e7bff.sample
    Select 1.wav-91cb15aa8a21aed4c56451b25d4f3913.sample
    Select 2.wav-994d777ae31913661125c4d26dae2a3e.sample
    Select 3.wav-81c007af9b8c38d9efdab4418975738e.sample
    Select 4.wav-294649f9459131a956d259b63b70e853.sample
    Shoot 1.wav-efacf8ff3d191cd4d79b645a20f2b118.sample
    Shoot 2.wav-f75bee005caf257058fea984e6889622.sample
    Shoot 3.wav-238382b06af924d9472865e6e17827cb.sample
    Talk 1.wav-abc76ea69171d749ea9deca15db635b9.sample
    Talk 2.wav-fee75e88a2c872b14d71d819e96ff077.sample
    Talk 3.wav-829ac2bf623012d5f192ea8e72a118fa.sample
    Talk 4.wav-a32bbe40935f3225e253a96a52efe570.sample
    Wrong 1.wav-67afb7e91c353947208c21f92eb5eb7e.sample
    Wrong 2.wav-e9bcf23c784ba1991988208f4c4af9c3.sample
    Wrong 3.wav-aa1e7ce8106f9d508aa31ba67f8aba11.sample
    slkscrb.ttf-1145a656fc08278db5f184ecb536e388.fontdata
    trash_bin.png-9a44779316632ec91e6484deabd54eed.ctex
    TItle Text.png-3bdcb90597b495ae4378643c49328122.ctex
    RadialGradient.png-260e8fabe00d83a07da839326a778fa3.ctex
    NewMalPort.png-3f715236c1ac246effe62ef815601a32.ctex
    menu_normal.png-71cef92c36c937fd13512c9f89b63b16.ctex
    fire5.png-60ef3f82aad22ba15c15a766ad53da6d.ctex
    curtain.png-92e807136733f115074068e746d1b6cf.ctex
    basement_menu_collapsed - Copy(1).png-10ec05b2ea2219438e2dd5edb043aad6.ctex
    VT323-Regular.ttf-066baf624b80143b6ee2b96955d0a070.fontdata
    laser1.wav-c40ea5447e4cb217d477a48929d15954.sample
    laser2.wav-e40e9bba317d16218acc7784b6bc61fb.sample
    laser3.wav-18f8ab526db6cbaf1dec82907453e391.sample
    laser4.wav-1a251cf2a68c16e379900bbccba0a7ed.sample
    AinTunez-SSJ-Vegeta-Theme-_Fauxchestral-Version_.ogg-6624650fe14423a44afd9543eb9bdeba.oggvorbisstr
    boyz.png-313dee39e3d5ee9ed3a0ab73e519de53.ctex
    MalocchioPortalSFX.wav-bee3427694c50eaf188dcfa88748f9c6.sample
    warning.wav-6c13cf618e300c3eb1579a2eace68290.sample
    1.wav-6afda549ba0e5bf4ea1c9c4fd1ed4450.sample
    426318__mtjohnson__rocks-falling.wav-539c0f4a78fcf57a2d9fa60d1d88d7c0.sample
    beep.wav-f82bb2537121fb2b826a8e5e94e8f6c3.sample
    closing door.ogg-32d085d2a623bf9497312b067644e2d4.oggvorbisstr
    Fire.wav-041feda6bf218eae946041f56041a9a1.sample
    HeartBreak.wav-891c8b77b794695686024a34fb37dc69.sample
    swish8mod.wav-f64f291d0f5b122cccac9a2e8a196df0.sample
    swish-7.wav-453c19b72e9c92e689898bcdef1e8773.sample
    Walk_in.wav-223d15176a905c7b3c9c778d19f104d9.sample
    65516_iscence_deep-bass-wave-130 (online-audio-converter.com).wav-172de64118d014e992ece125f09f56f7.sample
    Caketown.ogg-43d01f0d1727c055a6603bac81bbc4ec.oggvorbisstr
    canadit1.ogg-6659ad56ae6116e8dd8950de60c87be7.oggvorbisstr
    canadite2.ogg-6152b8ddb3ad6b3046dc38d57bf3253d.oggvorbisstr
    candidate3.ogg-a04a30388513881171155428a205da90.oggvorbisstr
    candidate4.ogg-197ae9ab4aabf089f27a1d7eea5e8735.oggvorbisstr
    Dialogue_blip.wav-c0c2578e9c535f1838f5295a4ee644cf.sample
    EndGameTheme.wav-f29a46bb5c7dd17d948e8bdc83010776.sample
    GabeFinalTheme.wav-a85050d17127d9c292099dd6a9189bb9.sample
    MitchSoundTrack.ogg-b872473ee6e8d1cac17e967da2e4b530.oggvorbisstr
    One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX) (online-audio-converter.com).wav-c32555c6b53212a2c709a6c192eb9e9d.sample
    One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3-a24d834623a9341664a28537088ec78f.mp3str
    One Man Symphony - Royalty Free Soundtrack Collection - 142 Random Noise 5 (SFX) (online-audio-converter.com).wav-9d8af39f8f3a9bcd7ea3bc9fddcc41cc.sample
    alex.png-0d0c32e43bd35dd05a4f44f668a7a9db.ctex
    gabe.png-99da5d9c0a2b3b035bebccd564ac873f.ctex
    gabe_head.png-d9787d2e6eb7008db5e49846d9854a89.ctex
    weapon_0.png-4990cf21938ac4d3c4714ad9da78fc49.ctex
    weapon_1.png-af6cc5c6a7d954eb9d6761858e3101cd.ctex
    weapon_2.png-618430533c8bcd2a33cec61060bea249.ctex
    weapon_3.png-8aa59d5abf6404ab7c3d6f1c88955349.ctex
    weapon_4.png-0c091e50ce98b664e6f6fb6f9351b0e6.ctex
    weapon_5.png-913ddb7e752284df4d0ee1a8afe5998b.ctex
    weapon_6.png-1c5549ad81cd4248fc0719cc1bd4157f.ctex
    weapon_7.png-fbc8b87d38d8e4dafa8d16fc6d879097.ctex
    weapon_8.png-6b7cf9d6ff5762ceea78a71d3246cde2.ctex
    weapon_10.png-1e64e5638592fe589d5a7481afb58ea9.ctex
    weapon_11.png-f06932c8e294c7dc4430d9bbe9d74b97.ctex
    weapon_12.png-7f01493e19a18600ae38dafc33309b10.ctex
    weapon_13.png-634ee4ef3b7a41879caec783a1dbce31.ctex
    weapon_14.png-7cace00b1f54a27d7c4b6ef37998d277.ctex
    weapon_15.png-00178cdeb62793ac9f58817a192380e4.ctex
    weapon_16.png-67825575a70040cc5f908c5845662770.ctex
    weapon_17.png-3b89e172bfc86446e4ae26a127febb32.ctex
    weapon_18.png-e141efcb3c7b5027e1900d4488008bc3.ctex
    weapon_19.png-7691958ca8ea29db045af58a06725a24.ctex
    weapon_20.png-aa534b65de793e1f9e04b32226712657.ctex
    weapon_21.png-2ba7624a5163919215b42355c1645632.ctex
    weapon_22.png-e167dfab1a10325b1ac5ddc6c891cbb2.ctex
    weapon_23.png-1f6b9b1565363f8c293aac74af7efc2f.ctex
    weapon_24.png-642280800b2872af64983507e7e7c021.ctex
    weapon_25.png-e6a138ad5d5754679e2efed2404ad27f.ctex
    weapon_26.png-86da38d0c274ecf2f90561716b51dcf1.ctex
    weapon_27.png-379883d75c9c620c6b674c6d1fd0b1bf.ctex
    weapon_28.png-445dd43daa206d77309cd249ad86d5f2.ctex
    weapon_29.png-e4802ef4a07e48dad88050f1e53a4e5a.ctex
    weapon_30.png-55e203a674af1527ffddd80cfdc5be7c.ctex
    weapon_31.png-797c1e885f1e6b1c1bd5939fa8ac9f4f.ctex
    weapon_32.png-303d48d19b770e778f1179e4ef46c797.ctex
    weapon_33.png-b4623abf2ebcbf1b628a2fe0ac9fc611.ctex
    weapon_34.png-03908e6813d8bf431c8b2efcbbefa31d.ctex
    weapon_35.png-989f64135f9cec730610e911c760a7a2.ctex
    weapon_36.png-2f83c05bfae28d50971d412f8d258565.ctex
    weapon_37.png-2719d8ef64da9bf7433ce2051852cb1e.ctex
    weapon_38.png-7a998810328737861517156f87d4475f.ctex
    weapon_39.png-e3224b6926468e1b1b9225e408c47c7c.ctex
    weapon_40.png-16d0d63bb5d3641ad57021a7dc930f98.ctex
    weapon_41.png-ebbdd23426c3f02273e929f5bc6d605c.ctex
    weapon_42.png-5314363a635030758742d84ea5036cd1.ctex
    weapon_43.png-e11787bd8870f6b4c8b98534df59db1d.ctex
    weapon_44.png-3a6258a24a18e04ba54e7b07408ee98e.ctex
    weapon_45.png-cc4d153347227e110c6bdc58b4701e50.ctex
    weapon_46.png-dfb2f877e83e88b28e6c0e5ceae53bc3.ctex
    weapon_47.png-e8ec487d3e32f56c3c89c6a5b64e8577.ctex
    weapon_48.png-b0d4be429700c58b7f5b3cd200773767.ctex
    weapon_49.png-c5fe9d949b10b87501eac1de7bdb05d5.ctex
    weapon_50.png-555f74d83c3819a979558759ba382dd1.ctex
    mike.png-66556d68554d99982f579492239c0e0f.ctex
    Beam.png-8e9f21baadc570f7a6b98a941e9aa580.ctex
    Begin.png-8f6a9d0a429be7fb9eaa8b2e2b3a5460.ctex
    MalocchioSpriteSheet(1).png-f252a17d7e9a4ad8fc0c083efbda7a96.ctex
    MalocchioSpriteSheet.png-8ec58e8a0fca8055f5ece80df28778c1.ctex
    M_RightattackLeg.png-3cf8f67f8569edc1b582050c669ebea4.ctex
    PaintBrush.png-08f1045f226adb8132848bf557ee39bd.ctex
    BarBackground.png-703ddf21a2eb9b91b6fd764ea7997bb0.ctex
    mitch-sprite-sheet.png-5df4b7f5e44101eacae02e1401af7f70.ctex
    mitch-sprite.png-d0e9d188bc15c01a38bb25795a539530.ctex
    Mitch_head.png-bade7795dde538a7e46c991df5e92273.ctex
    Mitch_hip.png-2c04a870ceb42a333b10a0f6dbc7ac06.ctex
    Mitch_left_foot.png-0fdfa45206d3675001c5d5d50589c97f.ctex
    Mitch_left_shin-sheet.png-ec800980a42d2c89c4f85e1cece85719.ctex
    Mitch_left_shin.png-8dc1ffd7c72b15b8390efa006cdbf94d.ctex
    Mitch_left_thigh-sheet.png-fc52cbf64e8bb7fc7289379e47cec365.ctex
    Mitch_left_thigh.png-2faf49b8ec696486833bb2d109861a38.ctex
    Mitch_leg.png-a510f6860790456c9ff5e49e2a87660b.ctex
    Mitch_right_foot.png-1f89cb4b8e7dad8eada5fd475530cb6a.ctex
    Mitch_right_shin-sheet.png-d65e9457eaeb195e4f4119bafa9fb6b5.ctex
    Mitch_right_shin.png-beb3d7233a21f6a5ce45f156d5fafe99.ctex
    Mitch_right_thigh-sheet.png-cde0859a90bc2fd664f74616b30a3f49.ctex
    Mitch_right_thigh.png-d74a04679be2ef802926c60b7538d44c.ctex
    mitch_torso.png-eb81d53c44f0b108ab800d92726a4032.ctex
    mitch_torsod.png-f201068b8172873c1e01628d550bfae9.ctex
    rafi.png-7f3cbc12dc3a3afc348c10438dc09c71.ctex
    all_weapons.png-950c3bfe2fe89b3fce9b603678af3b6c.ctex
    AttackBar.png-34a428924bda893441afc268cf5795a1.ctex
    DialogueNextIndicator.png-d25a2be3f8c5488c82433e139e62e5a7.ctex
    HealthBarBackground.png-8e0e6a5d27b4faf98b758732f153f9b8.ctex
    HealthBarFill.png-aef7bac3b54a815db8eff2373c5a8537.ctex
    hit - yellow.png-54161317c27f5b48ffec73b83491fcec.ctex
    icon.png-1ada42475fe106c59fb9885a73678c1a.ctex
    Indicator.png-74151ad4fec335bf602d52bb1a82c875.ctex
    Item 3-1.png.png-fd8f6d57c2d922973d541e7f4c4a0564.ctex
    LeftHeart.png-2db5eb4b041b76afb77f34ddad95449d.ctex
    Pixel.png-fb753cc92e60991e3098c748a7b25cf9.ctex
    RightHeart.png-7fcdeaceaa33b2e8eaa1b562e0b8b459.ctex
    TextBoxSprite.png-22a52394f2f15a32c1723ab537a31d29.ctex
    trash_bin_back.png-a352232cd1e2586573a80bd4db322f19.ctex
    trash_bin_front.png-d51157103f11d8de7f5ef9921e19f654.ctex
    Cave-Story.ttf-966010d176bab942ea476c1ffef43922.fontdata
    ✓ • 732ms

## Assistant

If the heart stays in contact with a persistent hazard such as Gabe’s spinning wheel, should it take damage again when the two-second invincibility ends?
- Yes, until the heart leaves the hazard
- Only after leaving and re-entering

Gabe’s intro triggers the same music cue on two consecutive dialogue lines. Should the second line restart the track?
- Let it continue from the first cue
- Restart it on the second line

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; Set-Content -LiteralPath "$review/edge.gd" -Value @'
        extends SceneTree
        var results := [0,0]
        var heights := []
        func _initialize():
            if not OS.get_user_data_dir().contains("BDReviewIsolated"):
                quit()
                return
            check.call_deferred()
        func check():
            var player = load("res://Src/Actors/Player/Player.tscn").instantiate()
            var ball = load("res://Src/Actors/Gabe/Attacks/BeachBall.tscn").instantiate()
            player.position = Vector2(960,800)
            ball.position = player.position
            root.add_child(player)
            root.add_child(ball)
            for i in 415:
                await process_frame
                if i in [60,180,330,395]:
                    print("frame ",i," HP ",player.health," inv ",player.invincible," overlaps ",player.get_node("ProjectileDetector").get_overlapping_areas().size())
            ball.queue_free()
            player.queue_free()
            await process_frame
            var d = load("res://Src/Interface/DialogueBox.tscn")
            var files := ["res://Src/CutScenes/dialogues/Rafi/RafiDeathConvo.json","res://Src/CutScenes/dialogues/Rafi/IntroRafi.json","res://Src/CutScenes/dialogues/Rafi/IntoStage3Convo.json","res://Src/CutScenes/dialogues/Rafi/IntoStage2Convo.json","res://Src/CutScenes/dialogues/Mitch/MitchDeathConvo.json","res://Src/CutScenes/dialogues/Mitch/IntroMitch.json","res://Src/CutScenes/dialogues/Mitch/IntoStage3Convo.json","res://Src/CutScenes/dialogues/Mitch/IntoStage2Convo.json","res://Src/CutScenes/dialogues/Mike/MikeDeathConvo.json","res://Src/CutScenes/dialogues/Mike/IntroMike.json","res://Src/CutScenes/dialogues/Mike/IntoStage3Convo.json","res://Src/CutScenes/dialogues/Mike/IntoStage2Convo.json","res://Src/CutScenes/dialogues/Gabe/IntroGabe.json","res://Src/CutScenes/dialogues/Gabe/IntoStage3Convo.json","res://Src/CutScenes/dialogues/Gabe/IntoStage2Convo.json","res://Src/CutScenes/dialogues/Gabe/GabeDeathConvo.json","res://Src/CutScenes/dialogues/Alex/IntroAlex.json","res://Src/CutScenes/dialogues/Alex/IntoStage3Convo.json","res://Src/CutScenes/dialogues/Alex/IntoStage2Convo.json","res://Src/CutScenes/dialogues/Alex/AlexDeathConvo.json"]
            for file in files:
                var dialog = d.instantiate()
                dialog.dialogue_path = file
                root.add_child(dialog)
                var txt = dialog.get_node("Panel/DialogueText")
                for i in dialog._lines.size():
                    while dialog._typing:
                        dialog._skip_requested = true
                        await process_frame
                    await process_frame
                    await process_frame
                    results[0] += 1
                    if txt.get_content_height() > txt.size.y+1:
                        print("overflow ",file," ",i," ",txt.get_content_height()," vs ",txt.size.y," scroll ",txt.get_v_scroll_bar().visible)
                        results[1] += 1
                    dialog._show_next_line()
                await process_frame
            print("total & overflow ",results)
            var bad = d.instantiate()
            bad.dialogue_path = "res://missing.json"
            root.add_child(bad)
            print("missing after add ",bad.is_queued_for_deletion())
            bad.queue_free()
            var empty = d.instantiate()
            empty.dialogue_path = "user://empty.json"
            var f := FileAccess.open(empty.dialogue_path, FileAccess.WRITE)
            f.store_string("[]")
            f.close()
            root.add_child(empty)
            print("empty queued at add ",empty.is_queued_for_deletion())
            await process_frame
            print("empty freed ", not is_instance_valid(empty))
            quit()
        
        '@ -Encoding ascii
        & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --fixed-fps 60 --path $project --log-file "$review/edge.log" -s "$review/edge.gd" --quit-after 7000
    Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
    
    frame 60 HP 120 inv true overlaps 1
    frame 180 HP 120 inv false overlaps 1
    frame 330 HP 120 inv false overlaps 1
    frame 395 HP 120 inv false overlaps 1
    overflow res://Src/CutScenes/dialogues/Gabe/GabeDeathConvo.json 9 312 vs 232.000045776367 scroll true
    total & overflow [151, 1]
    ERROR: Parse JSON failed. Error at line 0: Unknown error getting token
       at: parse_string (core/io/json.cpp:629)
       GDScript backtrace (most recent call first):
           [0] _ready (res://Src/Interface/DialogueBox.gd:42)
           [1] check (C:\Users/dbwfh/AppData/Local/Temp/BDReview_1798132091455/edge.gd:45)
    SCRIPT ERROR: Trying to assign value of type 'Nil' to a variable of type 'Array'.
       at: DialogueBox._ready (res://Src/Interface/DialogueBox.gd:42)
       GDScript backtrace (most recent call first):
           [0] _ready (res://Src/Interface/DialogueBox.gd:42)
           [1] check (C:\Users/dbwfh/AppData/Local/Temp/BDReview_1798132091455/edge.gd:45)
    missing after add false
    empty queued at add true
    empty freed true
    WARNING: 157 ObjectDB instances were leaked at exit (run with `--verbose` for details).
       at: cleanup (core/object/object.cpp:2536)
    ERROR: 3 resources still in use at exit (run with --verbose for details).
       at: clear (core/io/resource.cpp:822)
    ✓ • 746ms

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --fixed-fps 60 --path $project --log-file NUL --verbose -s "$review/edge.gd" --quit-after 7000 2>&1 | ForEach-Object { $_.ToString() } | Where-Object {$_ -match "Leaked instance|Resource still in use|Orphan node|ObjectDB|Orphaned"} | Group-Object { $_.Split(':')[0,1] -join ' ' } | Select-Object Count, Name | Format-List
    
    
    Count : 3
    Name  : Leaked instance  AudioStreamWAV
    
    Count : 153
    Name  : Leaked instance  AudioStreamPlaybackWAV
    
    Count : 1
    Name  : Leaked instance  AudioStreamPlaybackPolyphonic
    
    Count : 1
    Name  : WARNING  157 ObjectDB instances were leaked at exit (run with `--verbose` for details).
    
    Count : 1
    Name  : Hint  Leaked instances typically happen when nodes are removed from the scene tree (with `remove_child()`) but
            not freed (with `free()` or `queue_free()`).
    
    Count : 3
    Name  : Resource still in use  res
    
    
    
    ✗ (1) • 849ms

## User

> If the heart stays in contact with a persistent hazard such as Gabe’s spinning wheel, should it take damage again when the two-second invincibility ends?

Yes, until the heart leaves the hazard

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; Set-Content -LiteralPath "$review/saves.gd" -Value @'
        extends SceneTree
        func _initialize():
            if not OS.get_user_data_dir().contains("BDReviewIsolated"):
                quit()
                return
            check.call_deferred()
        func check():
            var progress = root.get_node("Progress")
            var probe = "res://TestSave.tscn"
            var disk = ConfigFile.new()
            print("before ",progress.is_unlocked(probe))
            progress.unlock(probe)
            var err = disk.load("user://progress.cfg")
            print("load error ",err," after memory ",progress.is_unlocked(probe)," disk ",disk.get_value("unlocked","TestSave",false))
            OS.delay_msec(800)
            progress.unlock(probe)
            err = disk.load("user://progress.cfg")
            print("second unlock after releasing lock ",err," memory ",progress.is_unlocked(probe)," disk ",disk.get_value("unlocked","TestSave",false))
            print("control write ",disk.save("user://progress.cfg"))
            var d = load("res://Src/Interface/DialogueBox.tscn").instantiate()
            d.dialogue_path = "res://Src/CutScenes/dialogues/Gabe/GabeDeathConvo.json"
            root.add_child(d)
            var txt = d.get_node("Panel/DialogueText")
            while d._line_index < 9:
                d._skip_requested = true
                if not d._typing: d._show_next_line()
                await process_frame
            while d._typing:
                await process_frame
            var scroll = txt.get_v_scroll_bar()
            print("natural typewriter height ",txt.get_content_height()," label ",txt.size.y," scroll ",scroll.value," max ",scroll.max_value," page ",scroll.page)
            d.queue_free()
            var menu = load("res://Src/Interface/Menus/BossSelect.tscn").instantiate()
            root.add_child(menu)
            await process_frame
            await process_frame
            menu.get_node("%Bosses").get_child(2).grab_focus()
            print("focus ",root.gui_get_focus_owner().label," preview ",menu.get_node("%Blurb").text)
            menu.queue_free()
            await process_frame
            quit()
        
        '@ -Encoding ascii
        $path = Join-Path $env:APPDATA 'Godot/app_userdata/BDReviewIsolated1798132091455/progress.cfg'
        $lock = [IO.File]::Open($path,[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::Read)
        try { & 'C:\Dev\GameDev\Engines\Godot\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe' --headless --fixed-fps 60 --path $project --log-file "$review/saves.log" -s "$review/saves.gd" --quit-after 3000 | ForEach-Object { if ($_ -like 'load error*') { $lock.Dispose() }; $_ } } finally { $lock.Dispose() }
    Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
    
    before false
    load error 0 after memory true disk false
    second unlock after releasing lock 0 memory true disk false
    control write 0
    natural typewriter height 312 label 232.000045776367 scroll 0.0 max 312.0 page 232.000045776367
    focus Mike preview Sauce master of the basement.
    WARNING: 18 ObjectDB instances were leaked at exit (run with `--verbose` for details).
       at: cleanup (core/object/object.cpp:2536)
    ERROR: 4 resources still in use at exit (run with --verbose for details).
       at: clear (core/io/resource.cpp:822)
    ✓ • 1.67s

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; rg --no-heading --no-filename '^(path|source_file)=' "$project/Assets" -g '*.import' ; git status --short
    path="res://.godot/imported/trash_bin.png-9a44779316632ec91e6484deabd54eed.ctex"
    source_file="res://Assets/Texture/trash_bin.png"
    path="res://.godot/imported/TItle Text.png-3bdcb90597b495ae4378643c49328122.ctex"
    source_file="res://Assets/Texture/TItle Text.png"
    path="res://.godot/imported/RadialGradient.png-260e8fabe00d83a07da839326a778fa3.ctex"
    source_file="res://Assets/Texture/RadialGradient.png"
    path="res://.godot/imported/NewMalPort.png-3f715236c1ac246effe62ef815601a32.ctex"
    source_file="res://Assets/Texture/NewMalPort.png"
    path="res://.godot/imported/menu_normal.png-71cef92c36c937fd13512c9f89b63b16.ctex"
    source_file="res://Assets/Texture/menu_normal.png"
    path="res://.godot/imported/fire5.png-60ef3f82aad22ba15c15a766ad53da6d.ctex"
    source_file="res://Assets/Texture/fire5.png"
    path="res://.godot/imported/curtain.png-92e807136733f115074068e746d1b6cf.ctex"
    source_file="res://Assets/Texture/curtain.png"
    path="res://.godot/imported/basement_menu_collapsed - Copy(1).png-10ec05b2ea2219438e2dd5edb043aad6.ctex"
    source_file="res://Assets/Texture/basement_menu_collapsed - Copy(1).png"
    path="res://.godot/imported/slkscrb.ttf-1145a656fc08278db5f184ecb536e388.fontdata"
    source_file="res://Assets/slkscrb.ttf"
    path="res://.godot/imported/gBot_foot_r.png-b60ea82c3318d1051b1d2ae7e6d4f338.ctex"
    source_file="res://Assets/PracAnim/gBot_foot_r.png"
    path="res://.godot/imported/gBot_body.png-4089e69dd555090d8a99e41e4791e25d.ctex"
    source_file="res://Assets/PracAnim/gBot_body.png"
    path="res://.godot/imported/VT323-Regular.ttf-066baf624b80143b6ee2b96955d0a070.fontdata"
    source_file="res://Assets/text/VT323-Regular.ttf"
    path="res://.godot/imported/Cave-Story.ttf-966010d176bab942ea476c1ffef43922.fontdata"
    source_file="res://Assets/text/Cave-Story.ttf"
    path="res://.godot/imported/gBot_shin_r.png-33ab4d653e5518b9a972deb57a39e719.ctex"
    source_file="res://Assets/PracAnim/gBot_shin_r.png"
    path="res://.godot/imported/gBot_foot_l.png-e33713d800527d1cc06ba484a64441ad.ctex"
    source_file="res://Assets/PracAnim/gBot_foot_l.png"
    path="res://.godot/imported/gBot_complete.png-1ec336a9b720858d736bdf50fc1b8880.ctex"
    source_file="res://Assets/PracAnim/gBot_complete.png"
    path="res://.godot/imported/gBot_arm_r.png-5dbe68126e6a223100f28fd460abd006.ctex"
    source_file="res://Assets/PracAnim/gBot_arm_r.png"
    path="res://.godot/imported/trash_bin_front.png-d51157103f11d8de7f5ef9921e19f654.ctex"
    source_file="res://Assets/Sprites/trash_bin_front.png"
    path="res://.godot/imported/icon.png-1ada42475fe106c59fb9885a73678c1a.ctex"
    source_file="res://Assets/Sprites/icon.png"
    path="res://.godot/imported/gBot_shin_l.png-b511ea3276dc6f9e0013fbee44d358ea.ctex"
    source_file="res://Assets/PracAnim/gBot_shin_l.png"
    path="res://.godot/imported/Walk_in.wav-223d15176a905c7b3c9c778d19f104d9.sample"
    source_file="res://Assets/Sound/SFX/Walk_in.wav"
    path="res://.godot/imported/Item 3-1.png.png-fd8f6d57c2d922973d541e7f4c4a0564.ctex"
    source_file="res://Assets/Sprites/Item 3-1.png.png"
    path="res://.godot/imported/swish8mod.wav-f64f291d0f5b122cccac9a2e8a196df0.sample"
    source_file="res://Assets/Sound/SFX/swish8mod.wav"
    path="res://.godot/imported/gBot_pieces.png-969965865bf2ceb2d47fde928b660bf0.ctex"
    source_file="res://Assets/PracAnim/gBot_pieces.png"
    path="res://.godot/imported/mitch_torsod.png-f201068b8172873c1e01628d550bfae9.ctex"
    source_file="res://Assets/Sprites/Mitch/mitch_torsod.png"
    path="res://.godot/imported/wall.wav-7ecd3a278b05cf548d4fe5cf1652e80a.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/wall.wav"
    path="res://.godot/imported/hit - yellow.png-54161317c27f5b48ffec73b83491fcec.ctex"
    source_file="res://Assets/Sprites/hit - yellow.png"
    path="res://.godot/imported/trash_bin_back.png-a352232cd1e2586573a80bd4db322f19.ctex"
    source_file="res://Assets/Sprites/trash_bin_back.png"
    path="res://.godot/imported/Indicator.png-74151ad4fec335bf602d52bb1a82c875.ctex"
    source_file="res://Assets/Sprites/Indicator.png"
    path="res://.godot/imported/gBot_arm_l.png-93ffd4d5f8f10fd00d49b4b86f5d3294.ctex"
    source_file="res://Assets/PracAnim/gBot_arm_l.png"
    path="res://.godot/imported/swish-7.wav-453c19b72e9c92e689898bcdef1e8773.sample"
    source_file="res://Assets/Sound/SFX/swish-7.wav"
    path="res://.godot/imported/gBot_leg_r.png-4e911ac43e2767898936431c356899f8.ctex"
    source_file="res://Assets/PracAnim/gBot_leg_r.png"
    path="res://.godot/imported/Mitch_left_shin-sheet.png-ec800980a42d2c89c4f85e1cece85719.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_left_shin-sheet.png"
    path="res://.godot/imported/mitch_torso.png-eb81d53c44f0b108ab800d92726a4032.ctex"
    source_file="res://Assets/Sprites/Mitch/mitch_torso.png"
    path="res://.godot/imported/One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3-a24d834623a9341664a28537088ec78f.mp3str"
    source_file="res://Assets/Sound/One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3"
    path="res://.godot/imported/HealthBarFill.png-aef7bac3b54a815db8eff2373c5a8537.ctex"
    source_file="res://Assets/Sprites/HealthBarFill.png"
    path="res://.godot/imported/TextBoxSprite.png-22a52394f2f15a32c1723ab537a31d29.ctex"
    source_file="res://Assets/Sprites/TextBoxSprite.png"
    path="res://.godot/imported/gBot_leg_l.png-dd028368c324f074e7fc89aa204c224b.ctex"
    source_file="res://Assets/PracAnim/gBot_leg_l.png"
    path="res://.godot/imported/unlink.wav-40184bbc9f190ea08185ac6960d12978.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/unlink.wav"
    path="res://.godot/imported/Mitch_right_thigh.png-d74a04679be2ef802926c60b7538d44c.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_right_thigh.png"
    path="res://.godot/imported/One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX) (online-audio-converter.com).wav-c32555c6b53212a2c709a6c192eb9e9d.sample"
    source_file="res://Assets/Sound/One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX) (online-audio-converter.com).wav"
    path="res://.godot/imported/HealthBarBackground.png-8e0e6a5d27b4faf98b758732f153f9b8.ctex"
    source_file="res://Assets/Sprites/HealthBarBackground.png"
    path="res://.godot/imported/Mitch_left_foot.png-0fdfa45206d3675001c5d5d50589c97f.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_left_foot.png"
    path="res://.godot/imported/gBot_jaw.png-164dc2476f85aca3ffd59b2554c107b4.ctex"
    source_file="res://Assets/PracAnim/gBot_jaw.png"
    path="res://.godot/imported/MitchSoundTrack.ogg-b872473ee6e8d1cac17e967da2e4b530.oggvorbisstr"
    source_file="res://Assets/Sound/MitchSoundTrack.ogg"
    path="res://.godot/imported/RightHeart.png-7fcdeaceaa33b2e8eaa1b562e0b8b459.ctex"
    source_file="res://Assets/Sprites/RightHeart.png"
    path="res://.godot/imported/warning.wav-6c13cf618e300c3eb1579a2eace68290.sample"
    source_file="res://Assets/Sound/SFX/Mitch SFX/warning.wav"
    path="res://.godot/imported/gBot_hip.png-e18cc55e770b81b271f9a52e9b7d4821.ctex"
    source_file="res://Assets/PracAnim/gBot_hip.png"
    path="res://.godot/imported/part.wav-c4e58f73886045f39acb85f478c84a27.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/part.wav"
    path="res://.godot/imported/Mitch_hip.png-2c04a870ceb42a333b10a0f6dbc7ac06.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_hip.png"
    path="res://.godot/imported/Mitch_right_thigh-sheet.png-cde0859a90bc2fd664f74616b30a3f49.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_right_thigh-sheet.png"
    path="res://.godot/imported/GabeFinalTheme.wav-a85050d17127d9c292099dd6a9189bb9.sample"
    source_file="res://Assets/Sound/GabeFinalTheme.wav"
    path="res://.godot/imported/MalocchioPortalSFX.wav-bee3427694c50eaf188dcfa88748f9c6.sample"
    source_file="res://Assets/Sound/SFX/Mitch SFX/MalocchioPortalSFX.wav"
    path="res://.godot/imported/gabe_head.png-d9787d2e6eb7008db5e49846d9854a89.ctex"
    source_file="res://Assets/Sprites/Gabe/gabe_head.png"
    path="res://.godot/imported/Mitch_head.png-bade7795dde538a7e46c991df5e92273.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_head.png"
    path="res://.godot/imported/magnet_start.wav-f4c84f1c601b74f1c793618e455df73d.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_start.wav"
    path="res://.godot/imported/gBot_head.png-5b8b9c4a66e4367adc115b51c81b82c9.ctex"
    source_file="res://Assets/PracAnim/gBot_head.png"
    path="res://.godot/imported/mitch-sprite.png-d0e9d188bc15c01a38bb25795a539530.ctex"
    source_file="res://Assets/Sprites/Mitch/mitch-sprite.png"
    path="res://.godot/imported/Mitch_right_shin.png-beb3d7233a21f6a5ce45f156d5fafe99.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_right_shin.png"
    path="res://.godot/imported/gabe.png-99da5d9c0a2b3b035bebccd564ac873f.ctex"
    source_file="res://Assets/Sprites/Gabe/gabe.png"
    path="res://.godot/imported/rafi.png-7f3cbc12dc3a3afc348c10438dc09c71.ctex"
    source_file="res://Assets/Sprites/Rafi/rafi.png"
    path="res://.godot/imported/magnet_on.wav-47e8dc620731870a4e13cf4bfe8764e2.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_on.wav"
    path="res://.godot/imported/boyz.png-313dee39e3d5ee9ed3a0ab73e519de53.ctex"
    source_file="res://Assets/Sound/SFX/Mitch SFX/boyz.png"
    path="res://.godot/imported/mitch-sprite-sheet.png-5df4b7f5e44101eacae02e1401af7f70.ctex"
    source_file="res://Assets/Sprites/Mitch/mitch-sprite-sheet.png"
    path="res://.godot/imported/gBot_forearm_r.png-d020e2629551c38947aa5d9be3c9bfdc.ctex"
    source_file="res://Assets/PracAnim/gBot_forearm_r.png"
    path="res://.godot/imported/DialogueNextIndicator.png-d25a2be3f8c5488c82433e139e62e5a7.ctex"
    source_file="res://Assets/Sprites/DialogueNextIndicator.png"
    path="res://.godot/imported/Pixel.png-fb753cc92e60991e3098c748a7b25cf9.ctex"
    source_file="res://Assets/Sprites/Pixel.png"
    path="res://.godot/imported/BarBackground.png-703ddf21a2eb9b91b6fd764ea7997bb0.ctex"
    source_file="res://Assets/Sprites/Mitch/BarBackground.png"
    path="res://.godot/imported/Mitch_right_shin-sheet.png-d65e9457eaeb195e4f4119bafa9fb6b5.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_right_shin-sheet.png"
    path="res://.godot/imported/candidate3.ogg-a04a30388513881171155428a205da90.oggvorbisstr"
    source_file="res://Assets/Sound/candidate3.ogg"
    path="res://.godot/imported/BarBackground.png-9119662d40af98f9b45473beb2bd32d1.ctex"
    source_file="res://Assets/Sprites/BarBackground.png"
    path="res://.godot/imported/gBot_forearm_l.png-0c8b1743536b9302d21ecae5caf76575.ctex"
    source_file="res://Assets/PracAnim/gBot_forearm_l.png"
    path="res://.godot/imported/Caketown.ogg-43d01f0d1727c055a6603bac81bbc4ec.oggvorbisstr"
    source_file="res://Assets/Sound/Caketown.ogg"
    path="res://.godot/imported/magnet_off.wav-e5bd9a49a291c2c218e219dcb3db4a5e.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_off.wav"
    path="res://.godot/imported/Mitch_right_foot.png-1f89cb4b8e7dad8eada5fd475530cb6a.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_right_foot.png"
    path="res://.godot/imported/canadite2.ogg-6152b8ddb3ad6b3046dc38d57bf3253d.oggvorbisstr"
    source_file="res://Assets/Sound/canadite2.ogg"
    path="res://.godot/imported/AttackBar.png-34a428924bda893441afc268cf5795a1.ctex"
    source_file="res://Assets/Sprites/AttackBar.png"
    path="res://.godot/imported/AinTunez-SSJ-Vegeta-Theme-_Fauxchestral-Version_.ogg-6624650fe14423a44afd9543eb9bdeba.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/Mitch SFX/AinTunez-SSJ-Vegeta-Theme-_Fauxchestral-Version_.ogg"
    path="res://.godot/imported/win.ogg-732571dd3fb7dd01758bd820e86c2f62.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/win.ogg"
    path="res://.godot/imported/65516_iscence_deep-bass-wave-130 (online-audio-converter.com).wav-172de64118d014e992ece125f09f56f7.sample"
    source_file="res://Assets/Sound/65516_iscence_deep-bass-wave-130 (online-audio-converter.com).wav"
    path="res://.godot/imported/Mitch_leg.png-a510f6860790456c9ff5e49e2a87660b.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_leg.png"
    path="res://.godot/imported/PaintBrush.png-08f1045f226adb8132848bf557ee39bd.ctex"
    source_file="res://Assets/Sprites/Mitch/Attacks/PaintBrush.png"
    path="res://.godot/imported/canadit1.ogg-6659ad56ae6116e8dd8950de60c87be7.oggvorbisstr"
    source_file="res://Assets/Sound/canadit1.ogg"
    path="res://.godot/imported/magnet_action.wav-e1cdb4409e747ce1ff0e91640a5448ee.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/magnet_action.wav"
    path="res://.godot/imported/wall.wav-30bae56a6a348e504a2b99ba8120dbd9.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/wall.wav"
    path="res://.godot/imported/all_weapons.png-950c3bfe2fe89b3fce9b603678af3b6c.ctex"
    source_file="res://Assets/Sprites/all_weapons.png"
    path="res://.godot/imported/click.ogg-141e52416b2dd464b76a853a56c8a384.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/click.ogg"
    path="res://.godot/imported/M_RightattackLeg.png-3cf8f67f8569edc1b582050c669ebea4.ctex"
    source_file="res://Assets/Sprites/Mitch/Attacks/M_RightattackLeg.png"
    path="res://.godot/imported/s_gem.ogg-2cf1b50a0a725c3e446365fbc9f8d936.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/s_gem.ogg"
    path="res://.godot/imported/Mitch_left_thigh.png-2faf49b8ec696486833bb2d109861a38.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_left_thigh.png"
    path="res://.godot/imported/unlink.wav-7523888ae81e5d5a1a25bd2b5bd4f31a.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/unlink.wav"
    path="res://.godot/imported/link.wav-ac5d3887648c31c273322a401c809595.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/link.wav"
    path="res://.godot/imported/MalocchioSpriteSheet.png-8ec58e8a0fca8055f5ece80df28778c1.ctex"
    source_file="res://Assets/Sprites/Mitch/Attacks/MalocchioSpriteSheet.png"
    path="res://.godot/imported/laser4.wav-1a251cf2a68c16e379900bbccba0a7ed.sample"
    source_file="res://Assets/Sound/SFX/Laser Sounds/laser4.wav"
    path="res://.godot/imported/Mitch_left_thigh-sheet.png-fc52cbf64e8bb7fc7289379e47cec365.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_left_thigh-sheet.png"
    path="res://.godot/imported/appleeat.ogg-a4a9b1a70fe8526c28e4978c359b7f55.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/appleeat.ogg"
    path="res://.godot/imported/swhit.ogg-0cbbf6221fa071ac82d8a1f315378559.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/swhit.ogg"
    path="res://.godot/imported/alex.png-0d0c32e43bd35dd05a4f44f668a7a9db.ctex"
    source_file="res://Assets/Sprites/Alex/alex.png"
    path="res://.godot/imported/laser3.wav-18f8ab526db6cbaf1dec82907453e391.sample"
    source_file="res://Assets/Sound/SFX/Laser Sounds/laser3.wav"
    path="res://.godot/imported/Mitch_left_shin.png-8dc1ffd7c72b15b8390efa006cdbf94d.ctex"
    source_file="res://Assets/Sprites/Mitch/Mitch_left_shin.png"
    path="res://.godot/imported/Dialogue_blip.wav-c0c2578e9c535f1838f5295a4ee644cf.sample"
    source_file="res://Assets/Sound/Dialogue_blip.wav"
    path="res://.godot/imported/exit.wav-0dc5f79f268e475e8349e9e63f68a953.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/exit.wav"
    path="res://.godot/imported/MalocchioSpriteSheet(1).png-f252a17d7e9a4ad8fc0c083efbda7a96.ctex"
    source_file="res://Assets/Sprites/Mitch/Attacks/MalocchioSpriteSheet(1).png"
    path="res://.godot/imported/Ove Melaa - Super Ninja Assasin.mp3-69b7948b4bdba4fb6d211b03b37cabd9.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Super Ninja Assasin.mp3"
    path="res://.godot/imported/part.wav-ea818bebd2f37159d3c9dbbce1a73f82.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/part.wav"
    path="res://.godot/imported/exit.wav-e7e115a609ffe00b4cfb1468e3ad4ab0.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/exit.wav"
    path="res://.godot/imported/potpickup.ogg-aa9e7369d26bbb6331350607a7f4108d.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/potpickup.ogg"
    path="res://.godot/imported/Begin.png-8f6a9d0a429be7fb9eaa8b2e2b3a5460.ctex"
    source_file="res://Assets/Sprites/Mitch/Attacks/Begin.png"
    path="res://.godot/imported/laser2.wav-e40e9bba317d16218acc7784b6bc61fb.sample"
    source_file="res://Assets/Sound/SFX/Laser Sounds/laser2.wav"
    path="res://.godot/imported/key.ogg-4f940cbe991bdf5e77d6319ad11b8e2f.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/key.ogg"
    path="res://.godot/imported/Ove Melaa - Power Of Thy YES.mp3-f50e3f7610962aee87d053a022fa9c48.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Power Of Thy YES.mp3"
    path="res://.godot/imported/anchor_action.wav-d51c7d4697691f813c12d44772582729.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/water/anchor_action.wav"
    path="res://.godot/imported/Beam.png-8e9f21baadc570f7a6b98a941e9aa580.ctex"
    source_file="res://Assets/Sprites/Mitch/Attacks/Beam.png"
    path="res://.godot/imported/anchor_action.wav-1cbf4c4e404a642e8245f6f1f6f7856c.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/anchor_action.wav"
    path="res://.godot/imported/candidate4.ogg-197ae9ab4aabf089f27a1d7eea5e8735.oggvorbisstr"
    source_file="res://Assets/Sound/candidate4.ogg"
    path="res://.godot/imported/laser1.wav-c40ea5447e4cb217d477a48929d15954.sample"
    source_file="res://Assets/Sound/SFX/Laser Sounds/laser1.wav"
    path="res://.godot/imported/magnet_start.wav-429c3115974156251464851d2e70a793.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_start.wav"
    path="res://.godot/imported/Ove Melaa - Italo Unlimited.mp3-4fec85f5a7b6d8851b7f54c43d2e4df9.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Italo Unlimited.mp3"
    path="res://.godot/imported/pot.ogg-ef0cbfdc7a9939c85d9d51dfda8e300f.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/pot.ogg"
    path="res://.godot/imported/gem.ogg-7de7d0e7cd0f61c038110716083ca828.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/gem.ogg"
    path="res://.godot/imported/magnet_on.wav-9accdfee6d25c42b4530d8f154a1e6a5.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_on.wav"
    path="res://.godot/imported/Ove Melaa - Dark.ogg-028b4f2b49222030b095981c56edf774.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Dark.ogg"
    path="res://.godot/imported/Ove Melaa - High Stakes,Low Chances.mp3-6700d82e0dc5f5dea215e72577251333.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - High Stakes,Low Chances.mp3"
    path="res://.godot/imported/wall.wav-a12b2bbf9c541bd79ea39b126d982685.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/menu/wall.wav"
    path="res://.godot/imported/Ove Melaa - Times.mp3-0042dc37fc731f738cad3e5e36ed2259.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Times.mp3"
    path="res://.godot/imported/magnet_off.wav-b0a6a5462a828b1bdf6c51f6cf126c72.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_off.wav"
    path="res://.godot/imported/wall.wav-5e2c428fe635cbc7178724c1ffa430e1.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/wall.wav"
    path="res://.godot/imported/lvlup.ogg-0f6b9513aa0f9405d91ec42dceda34ca.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/lvlup.ogg"
    path="res://.godot/imported/HeartBreak.wav-891c8b77b794695686024a34fb37dc69.sample"
    source_file="res://Assets/Sound/SFX/HeartBreak.wav"
    path="res://.godot/imported/door.ogg-25652521c9eab1c5bf4b0fcd3df1f6a6.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/RandomSfx/door.ogg"
    path="res://.godot/imported/magnet_action.wav-86ae3ddba16986d2e89d510998948094.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/magnet_action.wav"
    path="res://.godot/imported/Ove Melaa - Theme Crystalized .mp3-371153322d9d781fad8bdc3647bd7e1c.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Theme Crystalized .mp3"
    path="res://.godot/imported/part.wav-743d123f3fb6ce8cb21220c16f6a297d.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/menu/part.wav"
    path="res://.godot/imported/unlink.wav-f220a9b7e1885d59b7b676b3b9b620d6.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/unlink.wav"
    path="res://.godot/imported/Fire.wav-041feda6bf218eae946041f56041a9a1.sample"
    source_file="res://Assets/Sound/SFX/Fire.wav"
    path="res://.godot/imported/exit.wav-b0223e37f1c29f03fa474ae297c8a917.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/menu/exit.wav"
    path="res://.godot/imported/part.wav-de3617382f8a67a5ab83464e9ef24304.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/part.wav"
    path="res://.godot/imported/link.wav-9413ec4baa452ed4f2c9bfca89bc7840.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/summer/link.wav"
    path="res://.godot/imported/Ove Melaa - Heaven Sings.mp3-fa3d4e2a08d38905b955eda01e31e5b3.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ove Melaa - Heaven Sings.mp3"
    path="res://.godot/imported/magnet_start.wav-b931b7e147d115b3dbd79f302de8b344.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_start.wav"
    path="res://.godot/imported/Stage3Mitch.ogg-9d10ad1f6b880e25ded737cb00f9259e.oggvorbisstr"
    source_file="res://Assets/Sound/OST/Stage3Mitch.ogg"
    path="res://.godot/imported/OveMelaa - Trance Bit Bit Loop.ogg-5492b901b4df14e1c44fbdfad1ccb4d0.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/OveMelaa - Trance Bit Bit Loop.ogg"
    path="res://.godot/imported/weapon_8.png-6b7cf9d6ff5762ceea78a71d3246cde2.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_8.png"
    path="res://.godot/imported/magnet_on.wav-3d961612313f18c3e01829f93f711392.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_on.wav"
    path="res://.godot/imported/03.ogg-8c1fcc319774dc066b982e1aa1905582.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/03.ogg"
    path="res://.godot/imported/EndGameTheme.wav-f29a46bb5c7dd17d948e8bdc83010776.sample"
    source_file="res://Assets/Sound/EndGameTheme.wav"
    path="res://.godot/imported/Main MenuOST .ogg-b28d6c2237574d27117b0462eb950f71.oggvorbisstr"
    source_file="res://Assets/Sound/OST/Main MenuOST .ogg"
    path="res://.godot/imported/99.ogg-ac202896ef285c738f528dc334cabea6.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/99.ogg"
    path="res://.godot/imported/Ove Melaa Supa Powa Loop B.mp3-3471bb366f3bcf2cf0c5c535457cfe94.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa Supa Powa Loop B.mp3"
    path="res://.godot/imported/weapon_7.png-fbc8b87d38d8e4dafa8d16fc6d879097.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_7.png"
    path="res://.godot/imported/98.ogg-85f2dd97180f7f23cf0a17614f605e47.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/98.ogg"
    path="res://.godot/imported/Ove Melaa - Supa Powa Loop A.mp3-44432b576ba5a24a55227d228b1de78d.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Supa Powa Loop A.mp3"
    path="res://.godot/imported/wall.wav-dec73031206f3514db6cced02b9136fa.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/industry/wall.wav"
    path="res://.godot/imported/magnet_off.wav-6b3397e72127d723d1e20df77554ca40.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_off.wav"
    path="res://.godot/imported/IntroAudio.ogg-488912fd17e567a215a79f10f81c9c41.oggvorbisstr"
    source_file="res://Assets/Sound/OST/IntroAudio.ogg"
    path="res://.godot/imported/Ove Melaa - Psycho Behind The Keys.mp3-ada46d228631851482fa862a21f5d002.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/FullScores/Orchestral Scores/Ambient Style/Ove Melaa - Psycho Behind The Keys.mp3"
    path="res://.godot/imported/Ove Melaa -Supa Powa C.mp3-1f0a3b9a74c2e3221689c0f2f60700e1.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa -Supa Powa C.mp3"
    path="res://.godot/imported/97.ogg-748a54fac1c42d378f59397a43d8e7bc.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/97.ogg"
    path="res://.godot/imported/03.mp3-0d78cbba4ac3d80094de8259418336b8.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/03.mp3"
    path="res://.godot/imported/weapon_6.png-1c5549ad81cd4248fc0719cc1bd4157f.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_6.png"
    path="res://.godot/imported/Ove Melaa - General Snus Loop B.ogg-f2297e5600bab8d4a3c55120c4806a04.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop B.ogg"
    path="res://.godot/imported/unlink.wav-824279be18b7814a240faaff7fbeed87.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/industry/unlink.wav"
    path="res://.godot/imported/Ove Melaa - Whoozer.mp3-6bb4fe488b4d414d5ef107609739003d.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Whoozer.mp3"
    path="res://.godot/imported/96.ogg-a5cae7dab92924a6dd92db83776bcccf.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/96.ogg"
    path="res://.godot/imported/magnet_action.wav-d9f82ef9aa70c8fdf68802cd334e80bd.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/magnet_action.wav"
    path="res://.godot/imported/One Man Symphony - Royalty Free Soundtrack Collection - 142 Random Noise 5 (SFX) (online-audio-converter.com).wav-9d8af39f8f3a9bcd7ea3bc9fddcc41cc.sample"
    source_file="res://Assets/Sound/One Man Symphony - Royalty Free Soundtrack Collection - 142 Random Noise 5 (SFX) (online-audio-converter.com).wav"
    path="res://.godot/imported/02.ogg-6e9e3e9cd98d381f3e58f0f746440c79.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/02.ogg"
    path="res://.godot/imported/weapon_50.png-555f74d83c3819a979558759ba382dd1.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_50.png"
    path="res://.godot/imported/Ove Melaa - Tube Ambient Loop.ogg-de099727f94cdbaa59d138fff27265b6.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Tube Ambient Loop.ogg"
    path="res://.godot/imported/Ove Melaa - General Snus Loop A.ogg-d470a6c68c8985a058296a6b92dd253b.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop A.ogg"
    path="res://.godot/imported/95.ogg-aed6e669a2153f0715a1b0204f5da9b0.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/95.ogg"
    path="res://.godot/imported/part.wav-da25bf5756a353d5a21057f348a0ed57.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/industry/part.wav"
    path="res://.godot/imported/link.wav-88e4f6bf0ff92e5c269ad6a078e49410.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/link.wav"
    path="res://.godot/imported/Explosion 1.wav-1b9ff4010a88cb693a4c40060c539a3b.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Explosion 1.wav"
    path="res://.godot/imported/Ove Melaa - Dark Loop.ogg-65f2e3a5aa2e46b3c6a041868207b74e.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - Dark Loop.ogg"
    path="res://.godot/imported/02.mp3-1823549f15172c418097c672f477184d.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/02.mp3"
    path="res://.godot/imported/weapon_5.png-913ddb7e752284df4d0ee1a8afe5998b.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_5.png"
    path="res://.godot/imported/94.ogg-3b434fb4ac640e503b03a2c04cd9fd09.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/94.ogg"
    path="res://.godot/imported/Ove Melaa - They Ate My Family.mp3-138fd7ab2c12d10f42b9402659aa4ea0.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Ove Melaa - They Ate My Family.mp3"
    path="res://.godot/imported/win.ogg-854069a4b0760feabb8f57d85895c796.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/win.ogg"
    path="res://.godot/imported/01.ogg-3aa66cd2f6c0838139705a2df8ae08fa.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/01.ogg"
    path="res://.godot/imported/magnet_start.wav-15b5e6a686ebaf48052ed64816210630.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_start.wav"
    path="res://.godot/imported/weapon_49.png-c5fe9d949b10b87501eac1de7bdb05d5.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_49.png"
    path="res://.godot/imported/93.ogg-4fd608cf1614d114341431e34c62b03c.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/93.ogg"
    path="res://.godot/imported/Exit 3.wav-98069acc058ec98911471650d808b014.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Exit 3.wav"
    path="res://.godot/imported/01.mp3-b32b0cad0d9b14148842daef517814e7.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/01.mp3"
    path="res://.godot/imported/exit.wav-ca8e531d10e56b5bda6fe556359e28a2.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/exit.wav"
    path="res://.godot/imported/20.ogg-fb4e702f3fe34e3b4fd3033b1cc50981.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/20.ogg"
    path="res://.godot/imported/anchor_action.wav-8b3fcc7f30fded7c4bf2811cfb1519f2.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/space/anchor_action.wav"
    path="res://.godot/imported/magnet_on.wav-1f7ebe9dfb29d557adb45c77d985dbe7.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_on.wav"
    path="res://.godot/imported/weapon_48.png-b0d4be429700c58b7f5b3cd200773767.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_48.png"
    path="res://.godot/imported/s_gem.ogg-1a29f4c0a6bf8d25c009ae19a6ac71bb.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/s_gem.ogg"
    path="res://.godot/imported/105.ogg-5e33628a888094926c246d08a5fa49de.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/105.ogg"
    path="res://.godot/imported/08.ogg-8484c51a6890c792f622e9de176b9545.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/08.ogg"
    path="res://.godot/imported/Exit 2.wav-1bc7f136ece3f9a56fdc5809d6983507.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Exit 2.wav"
    path="res://.godot/imported/19.ogg-ebba6baa82d4fdef13ddd4651b7f1e5f.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/19.ogg"
    path="res://.godot/imported/Ove Melaa - DrumLoop 1 64BPM.mp3-288df78cafa53072e64aaec2ad279b45.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/Ove Melaa - DrumLoop 1 64BPM.mp3"
    path="res://.godot/imported/92.ogg-057f4b4214698cfd4d767986f59b8d51.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/92.ogg"
    path="res://.godot/imported/swhit.ogg-30c8c3dcb318d465ea83a925b49ffb35.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/RandomSfx/swhit.ogg"
    path="res://.godot/imported/weapon_47.png-e8ec487d3e32f56c3c89c6a5b64e8577.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_47.png"
    path="res://.godot/imported/Ove Melaa - DrumLoop 1.mp3-4631ae21989c2ed5cb379377d1c0655a.mp3str"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Loops/Drum Only Loops/Ove Melaa - DrumLoop 1.mp3"
    path="res://.godot/imported/magnet_off.wav-504b939aca47ca4d9bd61284901c233f.sample"
    source_file="res://Assets/Krank_sounds/krank_sounds/krank_sounds/industry/magnet_off.wav"
    path="res://.godot/imp
    ... command output truncated for persistence ...
    7c5418d79ae.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/72.ogg"
    path="res://.godot/imported/71.ogg-97b5fde0a920fc0c2a7e6a4752ae8d56.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/71.ogg"
    path="res://.godot/imported/Hit 4.wav-0522e46258b30d06cff93b62b14d8e46.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Hit 4.wav"
    path="res://.godot/imported/weapon_32.png-303d48d19b770e778f1179e4ef46c797.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_32.png"
    path="res://.godot/imported/61.ogg-f9167d1369c35dfd2bc3ddd615a3ee64.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/61.ogg"
    path="res://.godot/imported/77.ogg-14a07b416b1ad38f62e76fcd4ae7a0a1.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/77.ogg"
    path="res://.godot/imported/70.ogg-eb0c67711ce08849b4f21baaefb0d394.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/70.ogg"
    path="res://.godot/imported/75.ogg-161edaf8f28841cc3edef03d48d43e7a.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/75.ogg"
    path="res://.godot/imported/74.ogg-3c879221c55bb21e5f41ed1479d6f7a0.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/74.ogg"
    path="res://.godot/imported/73.ogg-70e28a6ce4644c10709a9e39bf750cc2.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/73.ogg"
    path="res://.godot/imported/weapon_31.png-797c1e885f1e6b1c1bd5939fa8ac9f4f.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_31.png"
    path="res://.godot/imported/Powerup 3.wav-76c76a2dc903189849333d77154e7bff.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Powerup 3.wav"
    path="res://.godot/imported/Fly 1.wav-7172f32c5a86b94e1786e8f12cf17803.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Fly 1.wav"
    path="res://.godot/imported/Explosion 5.wav-078ffb924b2e91fc762c64c9ab787ff3.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Explosion 5.wav"
    path="res://.godot/imported/69.ogg-ae9e048d17db465081c117a37547c6bd.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/69.ogg"
    path="res://.godot/imported/Explosion 4.wav-4b4299f349ef4bba97f8197d9335ff81.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Explosion 4.wav"
    path="res://.godot/imported/Hit 3.wav-a199017df304434785917ee6f7edfdec.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Hit 3.wav"
    path="res://.godot/imported/Powerup 2.wav-78a0d3a9ed496fae20473e38a1066503.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Powerup 2.wav"
    path="res://.godot/imported/Explosion 3.wav-92c8d4da52fb513081456322b1679e3b.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Explosion 3.wav"
    path="res://.godot/imported/Fly 3.wav-9c3cf37bab48e7f9d1daaeefca8f2f88.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Fly 3.wav"
    path="res://.import/basement_menu_collapsed.png-92722ec9ee00c86a3ffeb29e23099511.stex"
    source_file="res://Assets/Texture/basement_menu_collapsed.png"
    path="res://.godot/imported/Fly 2.wav-360f7ae6d2d2368eb0ff65cd8430e4ea.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Fly 2.wav"
    path="res://.godot/imported/weapon_30.png-55e203a674af1527ffddd80cfdc5be7c.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_30.png"
    path="res://.godot/imported/Explosion 2.wav-b194a06b6e83fa2c38d628a524776264.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Explosion 2.wav"
    path="res://.godot/imported/Hit 2.wav-7e9c1411a902c95aa47d0ab2e42a042f.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Hit 2.wav"
    path="res://.godot/imported/Noise Select 3.wav-efbfd38ad0f3d1c477582e846772f0aa.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Noise Select 3.wav"
    path="res://.godot/imported/Noise Select 2.wav-4dbdcec65f891955f9a9471866355d6e.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Noise Select 2.wav"
    path="res://.godot/imported/105.ogg-8e4378c5ef0c8ff421574cb19739a4b1.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/105.ogg"
    path="res://.godot/imported/05.ogg-88e2c1c13c47d6874ab3f747afd118b4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/05.ogg"
    path="res://.godot/imported/Hit 1.wav-8653bbcc34f851435f808f211aeaaf68.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Hit 1.wav"
    path="res://.godot/imported/24.ogg-835a699e2598124041afea7b6788932d.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/24.ogg"
    path="res://.godot/imported/Powerup 1.wav-5b2c31e88a2dd2ef0e71269bddccdb51.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Powerup 1.wav"
    path="res://.godot/imported/weapon_3.png-8aa59d5abf6404ab7c3d6f1c88955349.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_3.png"
    path="res://.godot/imported/14.ogg-5bfb56de64a47eb64c3c51ab468d3111.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/14.ogg"
    path="res://.godot/imported/Noise Select 1.wav-627ca166b41796b7820b06c8c024e30c.sample"
    source_file="res://Assets/Sound/SFX/8bit sounds/Noise Select 1.wav"
    path="res://.godot/imported/04.ogg-a372c7dbe0e1b25bbd5d177ddf04af49.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/04.ogg"
    path="res://.godot/imported/23.ogg-18e795d4dc79a09d1f378034ccc197d2.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/23.ogg"
    path="res://.godot/imported/10.ogg-c8404eb0603ab6ed19f9bb232a290046.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/10.ogg"
    path="res://.godot/imported/weapon_29.png-e4802ef4a07e48dad88050f1e53a4e5a.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_29.png"
    path="res://.godot/imported/closing door.ogg-32d085d2a623bf9497312b067644e2d4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/closing door.ogg"
    path="res://.godot/imported/104.ogg-0a89eda4595539d52d9a1c61e6f08488.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/104.ogg"
    path="res://.godot/imported/22.ogg-fd9aca4554e483e6d541410c7f05685c.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/22.ogg"
    path="res://.godot/imported/09.ogg-0bd6ed1f05097a9e97a6eaccd8a4f32e.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/09.ogg"
    path="res://.godot/imported/03.ogg-57fb171a3bdedc166012c917f1b94aaa.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/03.ogg"
    path="res://.godot/imported/weapon_28.png-445dd43daa206d77309cd249ad86d5f2.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_28.png"
    path="res://.godot/imported/13.ogg-7f4a769530c485d2412d495e0fc82d92.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/13.ogg"
    path="res://.godot/imported/99.ogg-9b060bd4d6ecc7630731971d0fcc071f.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/99.ogg"
    path="res://.godot/imported/03.ogg-81eb5d594f2063eecb53c0aaa10a7a78.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/03.ogg"
    path="res://.godot/imported/beep.wav-f82bb2537121fb2b826a8e5e94e8f6c3.sample"
    source_file="res://Assets/Sound/SFX/beep.wav"
    path="res://.godot/imported/21.ogg-5a6642f08fece0a408b550aa47779a78.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/21.ogg"
    path="res://.godot/imported/103.ogg-64cd0b8c9c2e08f61c925d3972b391b9.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/103.ogg"
    path="res://.godot/imported/02.ogg-06cc1690a0c5064e28d962d03e298343.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/02.ogg"
    path="res://.godot/imported/51.ogg-663434f4653391c8b0102b4ebc48dde4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/51.ogg"
    path="res://.godot/imported/08.ogg-cbcb8a6fa43e87c104c5dbc1f7690a46.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/08.ogg"
    path="res://.godot/imported/02.ogg-e92b5836e62d182104caf9331f4d950a.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/02.ogg"
    path="res://.godot/imported/12.ogg-565d5fd8e9a3cdf011ec4f382cc5d882.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/12.ogg"
    path="res://.godot/imported/weapon_27.png-379883d75c9c620c6b674c6d1fd0b1bf.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_27.png"
    path="res://.godot/imported/01.ogg-1b2072af4f7db23885fd8424fe9d9a2c.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/01.ogg"
    path="res://.godot/imported/102.ogg-2d5371fbc575fc52809678b271ade3e5.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/102.ogg"
    path="res://.godot/imported/07.ogg-5ca60e87e89eeaafb97c9579fc7356e4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/07.ogg"
    path="res://.godot/imported/01.ogg-5fad9481ab1fc1b261a07112ad5cbd8c.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/BONUS/01.ogg"
    path="res://.godot/imported/101.ogg-7d81eddbfdcebef3504eb4184aac95c3.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/101.ogg"
    path="res://.godot/imported/06.ogg-7aa7e51b5fc4f9a77f2f43a20af4bc32.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/06.ogg"
    path="res://.godot/imported/50.ogg-ec81ed6fc9bcb081181f5964dbdeeb10.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/50.ogg"
    path="res://.godot/imported/111.ogg-08a4c46b618e19b48c06151fe20623c4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/111.ogg"
    path="res://.godot/imported/108.ogg-382b5b573de1deff599436b58de2419e.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/108.ogg"
    path="res://.godot/imported/100.ogg-4931804553327c13ba0c144f1d265b90.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/100.ogg"
    path="res://.godot/imported/20.ogg-2921f44f89a90ea445cb256d1f8f772f.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/20.ogg"
    path="res://.godot/imported/weapon_26.png-86da38d0c274ecf2f90561716b51dcf1.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_26.png"
    path="res://.godot/imported/109.ogg-d1e11d4c4b900fa068c889f6c1da49cb.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/109.ogg"
    path="res://.godot/imported/107.ogg-c9f8f80f0761fb6ec6175ef865f8cccc.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/107.ogg"
    path="res://.godot/imported/110.ogg-f87653e8567db0d90128daa434b91098.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/110.ogg"
    path="res://.godot/imported/49.ogg-f2c60ee816e5267ec894af9314974f0b.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/49.ogg"
    path="res://.godot/imported/11.ogg-bdff1c4572afd7e21ece12578ece9fdf.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/11.ogg"
    path="res://.godot/imported/19.ogg-d04e733bd5b8144d212240df8c6b2683.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/19.ogg"
    path="res://.godot/imported/18.ogg-32e264d909317a835d445cd5c9d5e029.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/18.ogg"
    path="res://.godot/imported/106.ogg-4401e7a74e62a6702692eff059d981e9.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/106.ogg"
    path="res://.godot/imported/17.ogg-4756c4b01646b6cf42df633bf0e22117.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/17.ogg"
    path="res://.godot/imported/OveMelaa - Trance Bit Bit Loop.ogg-5c8b0d221bf8fc2e1f6866de832d2586.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Loops/OveMelaa - Trance Bit Bit Loop.ogg"
    path="res://.godot/imported/76.ogg-53d4d50704fcc058463c602b0bb55890.oggvorbisstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/76.ogg"
    path="res://.godot/imported/15.ogg-a2b13d6f3e1de1f36583f005147f11b1.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/15.ogg"
    path="res://.godot/imported/weapon_25.png-e6a138ad5d5754679e2efed2404ad27f.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_25.png"
    path="res://.godot/imported/16.ogg-f742fc8241cb7b6ab7321d63821d619d.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/16.ogg"
    path="res://.godot/imported/48.ogg-132b7d8b5c9bb65e7abc5d97d2753dfe.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/48.ogg"
    path="res://.godot/imported/98.ogg-3f879d19e0c4e05a11acf5f714032d53.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/98.ogg"
    path="res://.godot/imported/25.ogg-a72bcc85fec3e68b0e22b63ee84ec781.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/25.ogg"
    path="res://.godot/imported/39.ogg-d3adcf116a245bfd076060a0526e65b7.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/39.ogg"
    path="res://.godot/imported/35.ogg-9950f36aafa99b741d07de66aafe66a9.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/35.ogg"
    path="res://.godot/imported/26.ogg-91d1a422518d5faed62e0fc43156b643.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/26.ogg"
    path="res://.godot/imported/Ove Melaa - Tube Ambient Loop.ogg-aafa18de9e998ae7621551098ba2fa90.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Loops/Ove Melaa - Tube Ambient Loop.ogg"
    path="res://.godot/imported/31.ogg-a70938a77941675a4625394f55038143.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/31.ogg"
    path="res://.godot/imported/weapon_24.png-642280800b2872af64983507e7e7c021.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_24.png"
    path="res://.godot/imported/47.ogg-ab650f47ba373909b75870201f408dc2.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/47.ogg"
    path="res://.godot/imported/28.ogg-de85011ff6931ad7c9310d855142b625.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/28.ogg"
    path="res://.godot/imported/29.ogg-1c807ac08bc5faf5c63738de103a3e92.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/29.ogg"
    path="res://.godot/imported/27.ogg-35371df63a7ec140d22fa0b157b61e97.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/27.ogg"
    path="res://.godot/imported/32.ogg-7969f62cac9534077ec9f943a1f25fbf.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/32.ogg"
    path="res://.godot/imported/38.ogg-c33541901704e7205c054ddb20756eab.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/38.ogg"
    path="res://.godot/imported/weapon_23.png-1f6b9b1565363f8c293aac74af7efc2f.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_23.png"
    path="res://.godot/imported/33.ogg-5bd50c157abbafbed5b992b95fbe550a.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/33.ogg"
    path="res://.godot/imported/37.ogg-4d2a3c6d06600f492fa10a04d9d4766e.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/37.ogg"
    path="res://.godot/imported/46.ogg-ba5d6297c0cd8527e734cb0dc7172a50.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/46.ogg"
    path="res://.godot/imported/30.ogg-79308627cc529cb3a6e021bd643206d4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/30.ogg"
    path="res://.godot/imported/34.ogg-505e12125c1142a2ac4b12bd843a69c0.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/34.ogg"
    path="res://.godot/imported/44.ogg-f4232ed4f3d48860edcaffe0c0fa2b32.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/44.ogg"
    path="res://.godot/imported/40.ogg-b2a41b489886c57969489dfece88a083.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/40.ogg"
    path="res://.godot/imported/Ove Melaa - General Snus Loop B.ogg-67d9dd8f1738962e4d2c6f514a2e293d.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop B.ogg"
    path="res://.godot/imported/41.ogg-5c9055c47ff0630ad01d3232f7dc1567.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/41.ogg"
    path="res://.godot/imported/weapon_22.png-e167dfab1a10325b1ac5ddc6c891cbb2.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_22.png"
    path="res://.godot/imported/43.ogg-7cb55b8bbfc5a5a680cf803c4e1cc3a7.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/43.ogg"
    path="res://.godot/imported/74.ogg-c507e2742f6fd21ef6b3ebbf15fad768.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/74.ogg"
    path="res://.godot/imported/85.ogg-05a985617c53ad0e6749113dc7816c80.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/85.ogg"
    path="res://.godot/imported/42.ogg-7840832ad5d8033a4b811d0b4e32544a.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/42.ogg"
    path="res://.godot/imported/68.ogg-90b46cf82d3693ec53aa4f439ecc0b59.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/68.ogg"
    path="res://.godot/imported/36.ogg-65dc9e930d6029a245c1423734055e8f.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/36.ogg"
    path="res://.godot/imported/84.ogg-b178f457a843bebe0689ebe767c3a7a5.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/84.ogg"
    path="res://.godot/imported/56.ogg-6b282bf3ac5f30f64146122369569354.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/56.ogg"
    path="res://.godot/imported/62.ogg-c34157acb928535585e6f1fc28e48b38.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/62.ogg"
    path="res://.godot/imported/45.ogg-7a44f1a759592c57bdd41d4ea712cfe6.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/45.ogg"
    path="res://.godot/imported/weapon_21.png-2ba7624a5163919215b42355c1645632.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_21.png"
    path="res://.godot/imported/83.ogg-4b3dae474fcbb5e79ed0761e51823157.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/83.ogg"
    path="res://.godot/imported/69.ogg-9275ad1ab45272bf4f2cd0d69dafcb43.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/69.ogg"
    path="res://.godot/imported/70.ogg-3bb974f40c2eacb8eca4f4636b1306c4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/70.ogg"
    path="res://.godot/imported/61.ogg-e05777b6fdd372435c444523e502fd8d.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/61.ogg"
    path="res://.godot/imported/55.ogg-f987ea54f79dd2672debea5043a8c3df.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/55.ogg"
    path="res://.godot/imported/60.ogg-67b1d86e6d47b2c6f3b35a1add7b7fa9.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/60.ogg"
    path="res://.godot/imported/73.ogg-43420555360dce5111a59ad9de67c5c2.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/73.ogg"
    path="res://.godot/imported/67.ogg-1d4c4abd405bde712d600ffedf3bc456.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/67.ogg"
    path="res://.godot/imported/82.ogg-e370a8a50ef0f7a6b8a8c3dcee82e79d.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/82.ogg"
    path="res://.godot/imported/72.ogg-f3bdb1b40072841da152d2143e78bd7d.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/72.ogg"
    path="res://.godot/imported/Ove Melaa - General Snus Loop A.ogg-7552467fbe0bea1e9e20a138075296e2.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Loops/Ove Melaa - General Snus Loop A.ogg"
    path="res://.godot/imported/59.ogg-832dbc9f809d111231aa1328f329a3e7.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/59.ogg"
    path="res://.godot/imported/71.ogg-7ae391b735e4ce08d3f0608a927cf9b1.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/71.ogg"
    path="res://.godot/imported/91.ogg-3553e0f4688efee2f1a3431ef0c3b3c2.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/91.ogg"
    path="res://.godot/imported/weapon_20.png-aa534b65de793e1f9e04b32226712657.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_20.png"
    path="res://.godot/imported/76.ogg-75a2b87e6d3b5ece38ad82b38a9768c2.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/76.ogg"
    path="res://.godot/imported/58.ogg-f66887ff56ef267788541cdc662df8ed.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/58.ogg"
    path="res://.godot/imported/54.ogg-42eaff03f478540c06d1b5f45161beed.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/54.ogg"
    path="res://.godot/imported/78.ogg-1da149398496658571057f5f4ddbd9a6.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/78.ogg"
    path="res://.godot/imported/weapon_2.png-618430533c8bcd2a33cec61060bea249.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_2.png"
    path="res://.godot/imported/Ove Melaa - Dark Loop.ogg-53c218e5e64db152c448bbbb8f1fae17.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Loops/Ove Melaa - Dark Loop.ogg"
    path="res://.godot/imported/81.ogg-3c52b1b7dbf4fb224059bfaf96e17b98.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/81.ogg"
    path="res://.godot/imported/77.ogg-0be1dc4e76882081ccf85c0d855b357c.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/77.ogg"
    path="res://.godot/imported/weapon_19.png-7691958ca8ea29db045af58a06725a24.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_19.png"
    path="res://.godot/imported/90.ogg-20e2026f78a677218bdafb0c3185b6fa.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/90.ogg"
    path="res://.godot/imported/57.ogg-a19fa0eaf81c37dc9b644fb4b89b43dc.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/57.ogg"
    path="res://.godot/imported/79.ogg-a106f90796f0c0d75703c1d0dcce8874.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/79.ogg"
    path="res://.godot/imported/66.ogg-4a9ce49bcd85f54a1442c8b71bb937cb.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/66.ogg"
    path="res://.godot/imported/weapon_18.png-e141efcb3c7b5027e1900d4488008bc3.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_18.png"
    path="res://.godot/imported/75.ogg-cb51aac6de90ac150d5373815622a60e.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/75.ogg"
    path="res://.godot/imported/80.ogg-fddcc647ca3946f992fd7f171cc46ced.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/80.ogg"
    path="res://.godot/imported/87.ogg-8d341fea2a7a90d58d40c2c92af18ee4.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/87.ogg"
    path="res://.godot/imported/53.ogg-a73ea91303a0cd812a6d56c83eb34c77.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/53.ogg"
    path="res://.godot/imported/weapon_17.png-3b89e172bfc86446e4ae26a127febb32.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_17.png"
    path="res://.godot/imported/94.ogg-5b0c97593743f3f044eae81f6cbb048e.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/94.ogg"
    path="res://.godot/imported/97.ogg-fedc7b43b43142ce70636304cec6b2f5.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/97.ogg"
    path="res://.godot/imported/88.ogg-b9be694895ecb6f903c4a46441ca1fe8.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/88.ogg"
    path="res://.godot/imported/weapon_16.png-67825575a70040cc5f908c5845662770.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_16.png"
    path="res://.godot/imported/64.ogg-187b3a8f79b46320d79a9eee781b0d1c.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/64.ogg"
    path="res://.godot/imported/89.ogg-68a6ae1c002d354e7a236388e4644e63.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/89.ogg"
    path="res://.godot/imported/52.ogg-63d6153c204a3eb4f4311813982e8690.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/52.ogg"
    path="res://.godot/imported/92.ogg-f744f880a81c7f0ee4e41943a168274c.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/92.ogg"
    path="res://.godot/imported/95.ogg-6bb2c6c2285bdddc93d9b92d8010c79a.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/95.ogg"
    path="res://.godot/imported/65.ogg-5430115d3430dff5d20311a629ee3b53.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/65.ogg"
    path="res://.godot/imported/weapon_15.png-00178cdeb62793ac9f58817a192380e4.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_15.png"
    path="res://.godot/imported/63.ogg-a459a2d535d8620aa5ed85cef2923b12.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/63.ogg"
    path="res://.godot/imported/mike.png-66556d68554d99982f579492239c0e0f.ctex"
    source_file="res://Assets/Sprites/Mike/mike.png"
    path="res://.godot/imported/Ove Melaa - Dark.ogg-b3b0ed2e381d282095c886ed8036e007.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/FullScores/Retro Scores/Ove Melaa - Dark.ogg"
    path="res://.godot/imported/86.ogg-3671445c3b912b5dd8f74253c92a60bb.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/86.ogg"
    path="res://.godot/imported/weapon_10.png-1e64e5638592fe589d5a7481afb58ea9.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_10.png"
    path="res://.godot/imported/weapon_0.png-4990cf21938ac4d3c4714ad9da78fc49.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_0.png"
    path="res://.godot/imported/93.ogg-30b20535188172bad71de50eef46642e.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/93.ogg"
    path="res://.godot/imported/weapon_1.png-af6cc5c6a7d954eb9d6761858e3101cd.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_1.png"
    path="res://.godot/imported/weapon_11.png-f06932c8e294c7dc4430d9bbe9d74b97.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_11.png"
    path="res://.godot/imported/weapon_14.png-7cace00b1f54a27d7c4b6ef37998d277.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_14.png"
    path="res://.godot/imported/weapon_13.png-634ee4ef3b7a41879caec783a1dbce31.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_13.png"
    path="res://.godot/imported/weapon_12.png-7f01493e19a18600ae38dafc33309b10.ctex"
    source_file="res://Assets/Sprites/Mike/weapons/weapon_12.png"
    path="res://.godot/imported/LeftHeart.png-2db5eb4b041b76afb77f34ddad95449d.ctex"
    source_file="res://Assets/Sprites/LeftHeart.png"
    path="res://.godot/imported/96.ogg-a3edd929dfae4624c1eec89af4820ece.oggvorbisstr"
    source_file="res://Assets/Sound/SFX/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/96.ogg"
    path="res://.import/100.ogg-887cef25c099dde1b000cfa629b42ce7.oggstr"
    source_file="res://Assets/Sound/EssentialGameAudiopack/Sound Effects/AbstractPackSFX/Files/AbstractSfx/100.ogg"
    ✓ • 497ms

## User

> Gabe’s intro triggers the same music cue on two consecutive dialogue lines. Should the second line restart the track?

Not sure would have to listen to both situations

## Assistant

I reproduced two more issues. Gabe’s wheel stopped dealing damage after the first hit even though the heart stayed inside it, and a failed unlock save stayed unsaved after a second attempt. I’ll leave the repeated music cue as a listening decision and finish checking the export contents.

## Activity

    $ $review = Join-Path ([IO.Path]::GetTempPath()) 'BDReview_1798132091455'; $project = Join-Path $review 'game'; $profilePath = Join-Path $env:APPDATA 'Godot/app_userdata/BDReviewIsolated1798132091455'
        Resolve-Path -LiteralPath $review, $profilePath | Select-Object -ExpandProperty Path
        Get-ChildItem -LiteralPath $profilePath -Recurse | Select-Object -ExpandProperty Name
        Get-ChildItem -LiteralPath $review,$profilePath -Recurse -Attributes ReparsePoint | Select-Object -ExpandProperty FullName
        Get-Content "$review/windows.log" | Select-String 'Storing File: res://.godot/imported/.*\.(sample|mp3str|oggvorbisstr)$' | Measure-Object | Select-Object -ExpandProperty Count
        Select-String -Path "$review/import.log" -Pattern 'ERROR|WARNING:' | ForEach-Object { $_.Line } | Select-Object -First 8
        git ls-files '*.log' '.import/*' | Measure-Object | Select-Object -ExpandProperty Count
        git status --porcelain; git rev-parse --short HEAD; git branch --show-current; Get-Content Src/Actors/Mitch/Phases/Stage1.gd; Get-Content Src/Actors/Gabe/Attacks/BeachBall.gd | Select-Object -Last 10
    C:\Users\dbwfh\AppData\Local\Temp\BDReview_1798132091455
    C:\Users\dbwfh\AppData\Roaming\Godot\app_userdata\BDReviewIsolated1798132091455
    empty.json
    progress.cfg
    400
    [  79% ] _update_scan_actions | One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX) (online-audio-converter.com).wav
    [  79% ] _update_scan_actions | One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3
    [   8% ] reimport | One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3
    [  60% ] reimport | One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3
    [  83% ] reimport | One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX).mp3
    181
    adb1cc5
    GPTRefactor
    extends MitchStage
    ## Stage 1: paintbrushes only.
    
    
    func start() -> void:
        spawn_boomerang_sweep()
        await wait(2)
        _crossfire()
        await wait(3)
        _drop_pair()
        await wait(2)
        resume()
    
    
    func resume() -> void:
        spawn_boomerang_sweep()
        await wait(1)
        _crossfire()
        await wait(2)
        _drop_pair()
        await wait(2)
        for _round in 3:
            for gap in 3:
                spawn_boomerang_row(gap)
                await wait(1, true)
        await wait(2)
        attacks_finished.emit()
    
    
    ## Two paintbrushes crossing the arena from opposite sides.
    func _crossfire() -> void:
        spawn_boomerang(Vector2(400, 150), Vector2.LEFT)
        spawn_boomerang(Vector2(-400, 350), Vector2.RIGHT)
    
    
    ## Two paintbrushes dropping straight down either side of the centre.
    func _drop_pair() -> void:
        spawn_boomerang(Vector2(48, 0), Vector2.DOWN)
        spawn_boomerang(Vector2(-48, 0), Vector2.DOWN)
    func _dot_color(arm: int, index: int) -> Color:
        return COLORS[(arm + index) % COLORS.size()]
    
    
    func _is_spinning() -> bool:
        return _time >= FADE_TIME and _time < FADE_TIME + spin_time
    
    
    func _dot_position(arm: int, index: int, angle_offset: float) -> Vector2:
        return Vector2.from_angle(_angle + TAU * arm / arms + angle_offset) * spacing * index
    ✓ • 708ms

## Activity

    $ $ErrorActionPreference = 'Stop'
        $expected = @('C:\Users\dbwfh\AppData\Local\Temp\BDReview_1798132091455','C:\Users\dbwfh\AppData\Roaming\Godot\app_userdata\BDReviewIsolated1798132091455')
        foreach ($dir in $expected) {
            if ((Resolve-Path -LiteralPath $dir).Path -ne $dir) { throw 'Unexpected review directory' }
            if ((Get-Item -LiteralPath $dir).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Unexpected review link' }
            if (Get-ChildItem -LiteralPath $dir -Force -Recurse -Attributes ReparsePoint) { throw 'Unexpected link' }
        }
        Remove-Item -LiteralPath 'C:\Users\dbwfh\AppData\Local\Temp\BDReview_1798132091455' -Recurse -Force
        Remove-Item -LiteralPath 'C:\Users\dbwfh\AppData\Roaming\Godot\app_userdata\BDReviewIsolated1798132091455' -Recurse -Force
        git status --short
    Remove-Item : Cannot remove item C:\Users\dbwfh\AppData\Local\Temp\BDReview_1798132091455\game\.godot\editor\One Man
    Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX)
    (online-audio-converter.com).wav-c32555c6b53212a2c709a6c192eb9e9d.sample-folding-852bc3eca6e4a41e99b8af730acfa6e8.cfg:
    Could not find a part of the path 'One Man Symphony - Royalty Free Soundtrack Collection - 112 Error 2 (SFX)
    (online-audio-converter.com).wav-c32555c6b53212a2c709a6c192eb9e9d.sample-folding-852bc3eca6e4a41e99b8af730acfa6e8.cfg'.
    At line:9 char:1
    + Remove-Item -LiteralPath 'C:\Users\dbwfh\AppData\Local\Temp\BDReview_ ...
    + ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        + CategoryInfo          : WriteError: (One Man Symphon...f730acfa6e8.cfg:FileInfo) [Remove-Item], DirectoryNotFoun
       dException
        + FullyQualifiedErrorId : RemoveFileSystemItemIOError,Microsoft.PowerShell.Commands.RemoveItemCommand
    ✗ (1) • 755ms

## Activity

    $ $ErrorActionPreference='Stop'
        $review='C:\Users\dbwfh\AppData\Local\Temp\BDReview_1798132091455'
        $profileDir='C:\Users\dbwfh\AppData\Roaming\Godot\app_userdata\BDReviewIsolated1798132091455'
        if ((Resolve-Path -LiteralPath $review).Path -ne $review -or (Resolve-Path -LiteralPath $profileDir).Path -ne $profileDir) { throw 'Unexpected path' }
        if (Get-ChildItem -LiteralPath $review,$profileDir -Recurse -Force -Attributes ReparsePoint) { throw 'Unexpected link' }
        Remove-Item -LiteralPath $profileDir -Force -Recurse
        [System.IO.Directory]::Delete('\\?\C:\Users\dbwfh\AppData\Local\Temp\BDReview_1798132091455',$true)
        Test-Path -LiteralPath $review,$profileDir
        git status --short
    False
    False
    ✓ • 758ms

## Assistant

# Independent technical review — BasementDwellers

**Overall assessment:** The project has a sound foundation for a small, single-player boss-fighting game. Its shared combat architecture is effective, and the complete story is playable. The most important issues involve damage detection, combat input, and save reliability.

I found no critical defects that prevented completing the game.

## 1. Review scope and verification

| Item | Details |
|---|---|
| Branch | `GPTRefactor` |
| Commit | `adb1cc5` |
| Engine | Godot 4.7.2 |
| Repository | 1,563 tracked files |
| Code | 93 GDScript files, 6 Python scripts |
| Scenes | 84 |
| Dialogue | 21 JSON files, 164 entries |
| Export targets | Windows Desktop and Web |

I performed static analysis, inspected scene configuration and resource dependencies, and ran temporary automated tests against an isolated project copy.

### Runtime verification

| Check | Result |
|---|---|
| Clean Godot import | Passed |
| Opening and menu navigation | Passed |
| All five boss encounters | Passed |
| All 15 combat stages | Passed |
| Multiple attack rounds per stage | Passed |
| Boss progression and unlocking | Passed under normal conditions |
| Death and restart | Passed |
| Held attack input | Failed |
| Hidden player movement | Failed |
| Persistent hazard damage | Failed |
| Failed-save recovery | Failed |
| Dialogue layout | One overflow |
| Windows export | Completed with warnings and resource error |
| Web export | Completed with resource error |

The complete progression test ran for approximately 47,000 simulated frames at 60 FPS. I increased player health in the temporary test driver to exercise every stage and its subsequent rounds.

**No repository source files were modified.** The temporary test project, exports, and isolated save data were removed. The Git working tree remains clean.

---

## 2. Architecture assessment

### Game flow

```text
Intro
  └── Main Menu
       ├── Options ────── Settings
       ├── Load ───────── Progress
       └── Start
            └── Mitch
                 └── Gabe
                      └── Mike
                           └── Rafi
                                └── Alex
                                     └── The End
```

Each encounter consists of an entrance cutscene, three combat stages, dialogue transitions, and a death sequence.

### Combat architecture

```text
Main.gd
├── Player
├── BattleSquare
├── HUD
├── Camera
├── AttackBar
├── DialogueBox
└── Boss
     └── BossStage
          ├── MitchStage
          └── ArenaStage
               ├── MikeStage
               ├── GabeStage
               └── AlexStage
                    └── Individual attack patterns
```

### Dependencies

- Godot 4.7 and its built-in physics, rendering, animation, and audio systems.
- Bundled GodotTIE plugin for the opening text crawl.
- JSON dialogue resources.
- `Settings` and `Progress` autoloads.
- Python standard-library utilities for offline asset generation.

There are no apparent external runtime services or package-management dependencies.

### Architectural strengths

- **Shared boss orchestration.** `Main.gd` successfully supports five different encounters without duplicating the entire fight controller.
- **Good stage ownership.** Stage-owned timers and projectiles simplify cleanup when changing stages or dying.
- **Readable attack sequences.** The coroutine-based attack patterns are straightforward to understand and tune.
- **Reusable projectile abstractions.** `Projectile`, `WarningZone`, and `Bouncer` provide useful behavior without excessive inheritance.
- **Resource-driven configuration.** Boss placement, music, dialogue, and appearance are largely configured through scenes.
- **Appropriate scope.** The project does not need an architectural rewrite, dependency injection framework, or ECS.

The primary architectural weakness is that combat state is distributed among visibility, timers, signals, and asynchronous functions. Several verified defects originate there.

---

## 3. Findings summary

| ID | Severity | Finding | Status | Confidence |
|---|---|---|---|---|
| F01 | High | Persistent hazards stop damaging the player | Reproduced | High |
| F02 | High | Failed progress saves are silently discarded | Reproduced | High |
| F03 | Medium | Held input consumes an attack for zero damage | Reproduced | High |
| F04 | Medium | Hidden player continues moving | Reproduced | High |
| F05 | Medium | Excessive unused assets in exported builds | Measured | High |
| F06 | Medium | Invalid dialogue can break progression | Reproduced with invalid data | High |
| F07 | Medium | No automated regression coverage | Verified | High |
| F08 | Low | Victory screen incorrectly offers Restart | Reproduced | High |
| F09 | Low | Invalid Malocchio animation key | Reproduced | High |
| F10 | Low | Gabe's final dialogue exceeds its container | Reproduced | High |
| F11 | Low | Missing export resources | Reproduced | High |
| F12 | Low | Boss preview ignores keyboard focus | Reproduced | High |
| F13 | Medium | Projectile movement depends on rendering frequency | Potential risk | Medium |
| F14 | Medium | Combat lifecycle lacks explicit state protection | Potential risk | Medium |
| F15 | Low | Persistent configuration lacks validation | Potential risk | High |
| F16 | Low | Boss configuration can become inconsistent | Potential risk | High |

---

# 4. Verified defects

## F01 — Persistent hazards stop damaging the player

**Severity:** High  
**Confidence:** High  
**Category:** Logical correctness, gameplay

**Locations**

- `Src/Actors/Player/Player.gd:33–43`
- `Src/Actors/Player/Player.gd:52–57`
- `Src/Actors/Player/Player.tscn:181–192`
- `Src/Actors/Gabe/Attacks/BeachBall.gd:46–60`

### Problem

Projectile damage is triggered exclusively by `area_entered`.

```gdscript
func _on_ProjectileDetector_area_entered(area: Area2D) -> void:
    take_hit(area.damage)
```

When invincibility expires, the player becomes vulnerable again.

```gdscript
func _on_InvTimer_timeout() -> void:
    invincible = false
```

However, a projectile that remains overlapping the player does not generate another entry event.

You confirmed that persistent hazards should continue damaging the player after invincibility expires.

### Supporting evidence

I placed the player at the center of Gabe's spinning beach ball and left the player stationary.

| Frame | Health | Invincible | Overlapping hazards |
|---:|---:|---|---:|
| 60 | 120 | Yes | 1 |
| 180 | 120 | No | 1 |
| 330 | 120 | No | 1 |
| 395 | 120 | No | 1 |

The player remained inside an active hazard for several seconds without receiving additional damage.

This also applies to hazards entered during invincibility that remain overlapping afterward.

### Recommended solution

Check existing overlaps during physics processing whenever the player is vulnerable and defending.

Keep `take_hit()` as the single authority for applying damage.

Ensure the implementation:

- Applies at most one hit per invincibility period.
- Respects death and combat state.
- Validates that detected areas are projectiles.
- Handles multiple simultaneous hazards consistently.

This is the highest-priority combat correction.

---

## F02 — Failed progress saves are silently discarded

**Severity:** High  
**Confidence:** High  
**Category:** Reliability, data integrity

**Locations**

- `Src/Progress.gd:12–25`
- `Src/Settings.gd:11–14,28–29`
- `Src/Interface/Main.gd:134–138`

### Problem

Progress is updated in memory before persistence succeeds.

```gdscript
func unlock(scene: String) -> void:
    if is_unlocked(scene):
        return
    _config.set_value(SECTION, _key(scene), true)
    _config.save(PATH)
```

The return value of `save()` is ignored.

If saving fails, the in-memory state still reports that the boss is unlocked. Future attempts to unlock that same boss immediately return.

### Supporting evidence

I temporarily prevented writes to the isolated progress file, attempted an unlock, released the restriction, and attempted the same unlock again.

| State | In memory | On disk |
|---|---|---|
| Before unlock | Locked | Locked |
| Failed save | Unlocked | Locked |
| Retry after write access restored | Unlocked | Locked |

A subsequent direct control write succeeded, confirming that write access had recovered.

The player could complete a difficult encounter and discover after restarting that progress was lost.

### Recommended solution

- Check every `ConfigFile.save()` result.
- Maintain a pending-save flag when persistence fails.
- Retry pending writes at appropriate lifecycle points.
- Communicate persistent failures to the player.
- Consider temporary-file replacement and a backup for progress data.

Apply equivalent error handling to settings persistence.

---

## F03 — Holding Accept consumes an attack for zero damage

**Severity:** Medium  
**Confidence:** High  
**Category:** Input correctness

**Locations**

- `Src/Interface/AttackBar.gd:54–79`
- `Src/Interface/Main.gd:60–73`

### Problem

The attack bar tests whether Accept is currently held.

```gdscript
if Input.is_action_pressed("ui_accept"):
    _strike()
    return
```

The indicator initially appears at the endpoint, where damage is zero.

You confirmed the player should need a new press.

### Supporting evidence

I held Accept throughout the opening round of Mike's fight.

The runtime test reported:

```text
bar frame 1  held true  struck false
bar frame 2  held true  struck true  rating WEAK 0
HP after bar 100
```

The player loses their attack opportunity and must survive another complete round.

### Recommended solution

Require a fresh input event after the bar becomes active.

`Input.is_action_just_pressed()` is a reasonable starting point. Explicitly waiting for release before arming the bar provides stronger protection against input carried across transitions.

Add regression tests for pressing, holding, releasing, and pressing again around the turn boundary.

---

## F04 — The hidden player continues moving

**Severity:** Medium  
**Confidence:** High  
**Category:** Combat state, logical correctness

**Locations**

- `Src/Actors/Player/Player.gd:25–28`
- `Src/Interface/Main.gd:60–63`
- `Src/Interface/Main.gd:86–115`

### Problem

The player continues processing movement whenever alive.

```gdscript
func _physics_process(_delta: float) -> void:
    if alive:
        velocity = Input.get_vector("left", "right", "up", "down") * speed
        move_and_slide()
```

Hiding the defense group does not suspend physics processing.

You confirmed that the heart should remain stationary until defense resumes.

### Supporting evidence

During an actual attack-bar transition, I held Right for ten simulated frames.

```text
hidden? true
moved (83.33325, 0.0)
```

The player moved approximately 83 pixels while invisible.

The same behavior can occur during dialogue.

### Recommended solution

Introduce an explicit movement permission controlled by the fight controller.

For example, expose a `set_defending()` method that controls movement and vulnerability together.

When defense ends:

- Disable movement.
- Clear velocity.
- Disable damage.
- Hide the player.

Restore those behaviors when defense resumes.

---

## F05 — Exported builds contain substantial unused assets

**Severity:** Medium  
**Confidence:** High  
**Category:** Performance, distribution

**Locations**

- `export_presets.cfg:12–14`
- `export_presets.cfg:89–92`
- `Src/Actors/Mike/Phases/MikeStage.gd:127–136`

### Problem

Both export presets use:

```ini
export_filter="all_resources"
```

The Windows export has no exclusion filter. The Web export maintains a manually populated exclusion list.

### Supporting evidence

I compared imported audio resources, scene references, script references, and export logs.

| Metric | Windows | Web |
|---|---:|---:|
| Exported audio resources | 400 | 213 |
| Audio resources without identified gameplay references | 345 | 158 |
| Estimated unreferenced audio payload | 56.4 MB | 9.5 MB |
| Total PCK size | 119.1 MB | 71.1 MB |

The estimates exclude audio resources referenced by the game's scenes and synchronized music resources.

There is also a substantial cost from some legitimately used WAV assets.

| Resource | Imported size |
|---|---:|
| `Assets/Sound/EndGameTheme.wav` | 17.6 MB |
| `Assets/Sound/SFX/Fire.wav` | 5.1 MB |

This affects download size, particularly for Web distribution.

### Recommended solution

Use dependency-based exports or a maintained inclusion strategy.

Preserve resources accessed dynamically, particularly:

- Dialogue JSON files.
- Mike's weapon directory.
- Scenes reached through string paths.
- Dynamically loaded materials and resources.

Investigate compression settings for large music and looping ambient assets.

Add an exported-build smoke test before changing filtering behavior.

---

## F06 — Invalid dialogue can break story progression

**Severity:** Medium  
**Confidence:** High  
**Category:** Reliability, error handling

**Locations**

- `Src/Interface/DialogueBox.gd:40–43`
- `Src/Interface/DialogueBox.gd:55–69`
- `Src/Interface/Main.gd:95–99`
- `Src/CutScenes/IntroMike.gd:38–42`
- `Src/CutScenes/IntroGabe.gd:47–52`

### Problem

The dialogue loader assumes the file exists and contains a valid array.

```gdscript
_lines = JSON.parse_string(
    FileAccess.get_file_as_string(dialogue_path)
)
_show_next_line()
```

It also assumes every entry has the expected structure and values.

An additional lifecycle problem occurs with empty dialogue arrays. The dialogue immediately emits `finished` during `_ready()`, while callers generally begin awaiting that signal after `add_child()` returns.

### Supporting evidence

I tested missing and empty dialogue resources in the isolated environment.

A missing resource produced:

```text
SCRIPT ERROR: Trying to assign value of type 'Nil'
to a variable of type 'Array'.
```

An empty dialogue array caused the dialogue node to queue itself for deletion during `add_child()`. It was freed on the next frame.

The caller can miss the completion signal and remain suspended.

All current dialogue files passed structural validation. This is a verified failure path involving invalid future or incorrectly packaged content.

### Recommended solution

- Check file access and JSON parsing errors.
- Validate the root array and required fields.
- Report the specific file and offending entry.
- Make dialogue completion asynchronous or connect completion before initialization.
- Provide a defined fallback that allows progression.

A content-validation test would prevent most occurrences before export.

---

## F07 — No automated regression coverage

**Severity:** Medium  
**Confidence:** High  
**Category:** Maintainability, reliability

**Locations**

- `CLAUDE.md:7`
- `CLAUDE.md:36–38`
- `Src/Interface/Main.gd:44–188`
- `Src/Actors/BossStage.gd:15–55`

### Problem

There is no committed automated test suite or CI configuration.

The repository documents manual headless testing, but those procedures are not executable regression tests.

The game now contains multiple interacting systems:

- Fifteen combat stages.
- Asynchronous dialogue.
- Timed damage immunity.
- Persistent progression.
- Scene inheritance.
- Dynamic resource discovery.
- Animation-driven callbacks.

These interactions make regressions increasingly difficult to catch manually.

### Supporting evidence

The temporary test harness detected multiple reproducible behavior defects while completing every encounter without modifying game source.

The existing `TestDialogue.json` is a content fixture and does not provide automated assertions.

### Recommended solution

Start with lightweight headless Godot integration tests. An external testing framework is optional.

The highest-value initial tests are:

| Test | Expected behavior |
|---|---|
| Persistent damage | Damage repeats after invincibility |
| Hidden player | Position stays unchanged |
| Held Accept | Attack waits for a new press |
| Attack accuracy | Correct endpoint and center damage |
| Stage completion | Exactly one subsequent stage begins |
| Death | Correct death menu appears |
| Restart | Previous fight is restored |
| Progress | Unlock persists across launches |
| Save failure | Failed writes are retried |
| Dialogue | Every conversation loads and finishes |
| Victory | Restart is unavailable |
| Export | Required resources load successfully |

Run these tests with a restricted save profile and deterministic timing.

---

## F08 — Victory screen incorrectly offers Restart

**Severity:** Low  
**Confidence:** High  
**Category:** Navigation

**Locations**

- `Src/Interface/Menus/TheEnd.tscn:3–8`
- `Src/Interface/Menus/DeathMenu.gd:6–11`
- `Src/Interface/Menus/DeathMenu.tscn:87–102,129`
- `Src/Interface/Main.gd:45`

### Problem

`TheEnd.tscn` inherits the entire death menu and overrides only the title.

The inherited Restart button remains active.

You confirmed that Restart should not be offered after completing the game.

### Supporting evidence

After defeating Alex, I activated Restart on The End screen.

```text
TheEnd.tscn
    → AlexFight.tscn
```

This happens because `DeathMenu.fight_scene` still references Alex's encounter.

### Recommended solution

Disable and hide the inherited Restart button in `TheEnd.tscn`.

If the victory screen eventually requires substantially different behavior, extract the common visual layout into a shared base scene.

---

## F09 — Malocchio's summon animation contains an invalid key

**Severity:** Low  
**Confidence:** High  
**Category:** Animation correctness

**Location**

- `Src/Actors/Mitch/Malocchio.tscn:138–163`

### Problem

The summon animation contains an animation track with a negative key time.

```text
"times": PackedFloat32Array( -0.1, 12.6 )
```

The animation also contains a method track controlling the same animation player.

### Supporting evidence

Godot reported the following error during the full campaign and again when I isolated the summon animation.

```text
ERROR: Found the key outside the animation range.
```

The encounter still completed.

### Recommended solution

Move the negative key into the animation's valid time range or remove the redundant track after verifying the intended shockwave timing.

Run the summon in isolation and confirm the engine error disappears.

---

## F10 — Gabe's final dialogue exceeds its display area

**Severity:** Low  
**Confidence:** High  
**Category:** UI correctness

**Locations**

- `Src/CutScenes/dialogues/Gabe/GabeDeathConvo.json:11`
- `Src/Interface/DialogueBox.tscn:104–112`
- `Src/Interface/DialogueBox.gd:67–88`

### Problem

Gabe's final death-dialogue entry exceeds the visible height of its `RichTextLabel`.

The dialogue system does not automatically scroll to follow the newly revealed text.

### Supporting evidence

I measured all 151 gameplay dialogue entries, excluding the test fixture.

One entry exceeded its container.

| Measurement | Value |
|---|---:|
| Text content height | 312 px |
| Available height | 232 px |
| Overflow | 80 px |
| Final scroll position | 0 |

I reproduced this using both instant reveal and the natural typewriter sequence.

### Recommended solution

Split the final line into two dialogue entries or implement automatic scrolling that follows the revealed characters.

Add dialogue layout validation to catch future overflow.

---

## F11 — Missing resources generate export errors

**Severity:** Low  
**Confidence:** High  
**Category:** Build reliability

**Locations**

- `project.godot:16`
- `Assets/PracAnim/ShaderTester.tscn:5`
- `export_presets.cfg:12–14`

### Problem

Two referenced assets are absent from the repository.

| Reference | Missing resource |
|---|---|
| Application icon | `res://icon.png` |
| Experimental shader scene | `res://Assets/Texture/boyz.png` |

### Supporting evidence

The Web export reported:

```text
ERROR: Error opening file 'res://icon.png'.
```

The Windows export reported:

```text
ERROR: Failed loading resource:
res://Assets/Texture/boyz.png.
```

The Windows exporter also warned that several native icon sizes were unavailable.

Both exports produced build artifacts.

### Recommended solution

- Supply a valid application icon at the configured path.
- Include appropriate resolutions in the Windows icon.
- Exclude the experimental `Assets/PracAnim` directory from Windows builds, as the Web preset already does, or repair its dependencies.

---

## F12 — Boss selection preview ignores keyboard focus

**Severity:** Low  
**Confidence:** High  
**Category:** Accessibility, UI correctness

**Locations**

- `Src/Interface/Menus/BossSelect.gd:56–75`
- `Src/Interface/Menus/MenuButton.gd:17–26`

### Problem

Boss previews are updated exclusively through mouse hover.

```gdscript
button.mouse_entered.connect(_show.bind(boss))
```

Keyboard focus does not update the displayed character or description.

### Supporting evidence

I assigned focus to Mike's button after loading all five unlocked bosses.

The displayed description remained Mitch's.

### Recommended solution

Connect `focus_entered` to the same preview behavior as `mouse_entered`.

Also provide initial focus when appropriate and ensure keyboard focus receives equivalent visual highlighting.

---

# 5. Potential risks and architectural concerns

The following concerns are supported by the implementation. I have not established that each produces an observable failure during ordinary gameplay.

## F13 — Projectile movement depends on rendering frequency

**Severity:** Medium  
**Confidence:** Medium  
**Category:** Physics, performance

**Locations**

- `Src/Actors/Mitch/PaintBrushBullets/BoomerangBullet.gd:11–13`
- `Src/Actors/Gabe/Attacks/Car.gd:48–58`
- `Src/Actors/Gabe/Attacks/Gerald.gd:172–255`
- `Src/Actors/Mike/Attacks/Weapon.gd:55–69`
- `Src/Actors/Alex/Attacks/NoteGem.gd:38–48`

### Concern

Most moving damaging objects update their positions in `_process()`, while player movement and collision detection operate on physics ticks.

Fast projectiles can travel considerable distances between rendering frames.

For example, a projectile traveling at 1,100 pixels per second moves:

| Rendering rate | Movement per frame |
|---|---:|
| 60 FPS | 18.3 px |
| 30 FPS | 36.7 px |
| 15 FPS | 73.3 px |

The player's detector has a scaled radius of approximately 18 pixels.

Small projectiles may skip collisions or produce inconsistent results during frame-rate drops.

Mike's `Slash.gd:68–76` already addresses a related problem using a swept collision shape.

### Recommended solution

Move collision-critical movement into `_physics_process()` and reserve `_process()` for visual updates.

Use swept collision detection for sufficiently fast or narrow attacks.

Verify behavior at multiple simulated frame rates before changing existing attack timing.

---

## F14 — Combat lifecycle lacks explicit state protection

**Severity:** Medium  
**Confidence:** Medium  
**Category:** Architecture, reliability

**Locations**

- `Src/Interface/Main.gd:44–120`
- `Src/Interface/Main.gd:182–188`
- `Src/Actors/Boss.gd:71–86`
- `Src/Actors/Mitch/MalocchioPath.gd:36–42`
- `Src/Actors/Mike/Phases/Stage3.gd:78–87`

### Concern

The fight controller relies on each stage emitting exactly one completion signal at the correct time.

There is no explicit protection against:

- Repeated `attacks_finished` emissions.
- Overlapping player turns.
- Delayed operations completing after a state change.
- Stage-specific attacks continuing during transitions.

The runtime walkthrough observed active laser animations and remaining projectiles when some attack bars appeared. The hidden-player damage check currently prevents those observations from automatically becoming damage defects.

### Recommended solution

Introduce a small state enumeration in `Main.gd`.

```text
INTRO
DEFENDING
ATTACKING
DIALOGUE
TRANSITIONING
DYING
VICTORY
```

Centralize the permissions associated with each state.

This would directly support the fixes for F03 and F04 and reduce dependence on node visibility as a gameplay-state indicator.

The existing coroutine architecture can remain intact.

---

## F15 — Persistent configuration lacks validation

**Severity:** Low  
**Confidence:** High  
**Category:** Reliability, defensive programming

**Locations**

- `Src/Settings.gd:11–35`
- `Src/Progress.gd:12–25`

### Concern

Configuration load results are ignored, and loaded values are assumed to match their expected types and ranges.

For example:

```gdscript
return _config.get_value("audio", bus, 1.0)
```

A malformed configuration can contain a string, negative volume, or unexpectedly large value.

Progress data has equivalent assumptions about boolean values.

### Recommended solution

- Distinguish a missing file from a corrupted or inaccessible file.
- Validate configuration value types.
- Clamp volume values to the supported range.
- Preserve safe defaults when validation fails.
- Avoid overwriting corrupted progress before recovery is considered.

---

## F16 — Parallel boss configuration arrays can become inconsistent

**Severity:** Low  
**Confidence:** High  
**Category:** Maintainability

**Locations**

- `Src/Actors/Boss.gd:17–24`
- `Src/Actors/Boss.gd:71–78`
- `Src/Interface/Main.gd:95–99`

### Concern

A boss's stage scene, dialogue, and music are maintained in separate arrays.

```gdscript
stages
stage_end_dialogues
stage_music
```

The implementation safely handles missing music entries. Stage and dialogue lookups assume matching array sizes.

Adding a stage without a corresponding dialogue can produce an out-of-bounds access during progression.

All five existing bosses currently have consistent stage configuration.

### Recommended solution

Add configuration validation when a boss is instantiated and as part of automated content tests.

If stage configuration grows more complex, consider a `StageDefinition` resource containing:

- Stage scene.
- Completion dialogue.
- Music.
- Stage-specific configuration.

Validation alone is sufficient for the current project size.

---

# 6. Security assessment

**Overall risk: Low for the current offline game.**

I found no verified high-impact security vulnerability in the inspected gameplay code.

| Area | Assessment |
|---|---|
| Network communication | No active networking identified |
| Authentication | No authentication system |
| External command execution | None identified in gameplay code |
| Save data | Local configuration files |
| Dialogue loading | Project-controlled JSON paths |
| Dynamic resource loading | Restricted to project resources |
| Credentials | No embedded operational credentials identified |
| Editor extension | Bundled GodotTIE source is inspectable |

The most relevant security-related improvement is validating persisted configuration values.

I would not introduce save-file encryption or anti-cheat infrastructure for the current single-player use case.

---

# 7. Performance assessment

The most significant measured performance opportunity is export size, described in F05.

There are also areas worth profiling before undertaking optimization.

| Location | Observation |
|---|---|
| `Src/objects/PixelArt.gd:19–29,59–70` | Individual drawing operations for pixel-art shapes |
| `Src/Actors/Mike/Attacks/RenderTile.gd:17–21` | Random generation and drawing during active frames |
| `Src/Actors/Mike/Attacks/WireCube.gd:41–55` | Array duplication and depth sorting during redraw |
| `Src/Actors/Gabe/Attacks/Gerald.gd:269–279` | Frequent particle updates and collision-size calculations |
| `Src/Interface/HitCamera.gd:23–27` | Noise calculations continue while the camera is inactive |

These are optimization candidates. I did not establish a frame-time bottleneck through GPU profiling.

I would avoid introducing projectile pooling, compiled extensions, or custom rendering systems until profiling demonstrates a need.

---

# 8. Maintainability and unnecessary complexity

### Keep the current attack-pattern architecture

The stage scripts are intentionally linear and readable. Their repeated waits and spawn calls express encounter design clearly.

Abstracting every attack sequence into a generic configuration language would add complexity without demonstrated benefit.

### Keep shared mechanics separate from boss-specific mechanics

The existing `ArenaStage`, `WarningZone`, and `Bouncer` abstractions are useful.

Rafi's current reuse of other bosses' behavior is explicitly documented as temporary. I have therefore excluded it from the defect list.

### Reduce repository-generated artifacts

**Location:** `.gitignore:1–3` and tracked `.import/` files.

Although `.import/` is ignored, Git still tracks 178 files within that legacy Godot 3 cache. Three historical log files are also tracked.

These increase repository noise and complicate distinguishing generated resources from intentional project content.

Remove obsolete tracked cache files and historical logs in a dedicated cleanup commit after confirming they are unnecessary for the Godot 4 project.

Retain the Godot 4 asset import configuration files alongside their source assets.

---

# 9. Design decision requiring listening evaluation

## Gabe's repeated music cue

**Locations**

- `Src/CutScenes/dialogues/Gabe/IntroGabe.json:13–14`
- `Src/CutScenes/IntroGabe.gd:66–68`

Two consecutive dialogue entries emit the same music event, and both invoke `_music.play()`.

You indicated that you would need to listen to both behaviors before choosing.

I have left this outside the defect list. The appropriate comparison is continuous playback from the first cue versus restarting playback on the second cue.

---

# 10. Recommended remediation order

| Priority | Work | Estimated effort |
|---|---|---|
| P0 | Correct persistent hazard damage | Small |
| P0 | Make progress persistence failure-aware | Small–Medium |
| P1 | Require fresh attack input | Small |
| P1 | Freeze player movement outside defense | Small |
| P1 | Add foundational combat regression tests | Medium |
| P1 | Harden dialogue loading and completion | Small–Medium |
| P2 | Remove Restart from victory screen | Small |
| P2 | Repair animation and export errors | Small |
| P2 | Correct dialogue overflow and menu focus | Small |
| P2 | Reduce exported asset payload | Medium |
| P3 | Introduce explicit combat states | Medium |
| P3 | Evaluate projectile physics consistency | Medium |
| P3 | Validate boss configuration and settings | Small |

---

## Final verdict

| Area | Assessment |
|---|---|
| Architecture | Good |
| Code organization | Good |
| Logical correctness | Needs improvement |
| Reliability | Needs improvement |
| Performance | Reasonable foundation, export optimization needed |
| Security | Low observed risk |
| Maintainability | Good, with growing lifecycle complexity |
| Automated test coverage | Poor |
| Release readiness | Suitable for continued private playtesting |

**My recommendation is to retain the existing architecture and prioritize combat correctness, reliable persistence, and regression testing.**

The project successfully handles a complete five-boss campaign. Its largest engineering risk is the absence of automated verification around interactions between otherwise functional systems.

The runtime review was headless. Graphical fidelity, actual browser execution, audio quality, encounter difficulty, and GPU performance remain unverified. Godot also emitted shutdown resource warnings during some headless tests, primarily involving audio playback objects. I did not establish an accumulating production memory leak.

No source changes were made.
