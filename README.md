# Eat Biscuit Up

A short score-based arcade game made for the **Brackeys Game Jam 2025.2**.
Built with **Godot 4.6** (GL Compatibility) in GDScript.

Pilot an eater moving upward through a scrolling biscuit terrain, carving the ground as you go, while dodging waves of enemies and their projectiles. Defeat the boss before the 180-second timer runs out to win — lose all your HP, and the run ends.

## About the Game

**Genre:** Arcade / avoidance, vertical-scrolling, with a terrain-carving ("eating") mechanic.

**Main idea:** The player constantly scrolls upward through a biscuit-themed level. As the player moves, a trail is left behind that carves into the terrain, clearing a path through a dynamically generated grid of terrain quadrants. The goal is to survive enemy waves, reach the boss, and defeat it before time runs out.

**Player goal:** Reduce the boss's HP to zero by hitting it with the player's trail before the 180-second timer expires or the player's HP reaches zero.

**Core mechanics:**
- Movement with three modes: normal, Focus (slower, precise), and Boost (faster).
- Hold the speed-up action to accelerate game time (`time_scale`).
- The player's trail is a dynamic `CollisionPolygon2D` built from position history; it damages enemies and carves terrain quadrants.
- Timed enemy waves spawn according to a timestamped timeline (tutorial, 9 waves, then a boss wave).
- Enemies fire projectiles with per-type movement patterns; projectiles bounce off level boundaries.
- HP system with invincibility frames after taking damage.
- Score zones award points while the player overlaps them, multiplied by a combo counter.
- Win condition: defeat the boss. Lose conditions: timer reaches zero or HP reaches zero.

**Screens:** Main menu, settings, gameplay, win screen, lose screen.

## Features

Implemented features (confirmed in the source code):
- Player movement (WASD / arrow keys) with three speed modes: normal, Focus, Boost
- Time speed-up while holding the speed-up input
- Dynamic procedural terrain: a grid of quadrants carved by the player's trail, with off-screen quadrant culling
- Player trail rendered as a dynamic `CollisionPolygon2D` extruded from position history
- Collision detection: player vs. enemies/projectiles, trail vs. enemies
- Wave-based enemy spawning driven by a timeline system
- Multiple enemy types: Flavor Enhancer, Streusel, Feeder, Dough Kneader, and the Ebychui Slychai boss
- Enemy projectiles (simple bullet) with type-specific movement patterns
- HP system with invincibility frames and heart HUD
- Score system with tiered score zones and a combo multiplier
- 180-second round timer
- Win / lose conditions and corresponding screens
- Main menu, settings screen, and UI (score label, HP hearts)
- Sound and music management via autoload (`SoundManager`)
- Singleton/autoload architecture for shared game state (`GameManager`, `Stats`, `Type`, `Utils`, `CoordsDataBase`)

## Technologies

- **Godot Engine 4.6** (GL Compatibility renderer)
- **GDScript** (typed)
- Nodes used: `CharacterBody2D`, `Area2D`, `Camera2D`, `CollisionPolygon2D`, `AnimatedSprite2D`, `AudioStreamPlayer2D`, `AnimationPlayer`
- Autoloads (singletons) for game state, audio, and shared data
- Godot Input Map for action bindings

## Controls

| Action | Keys |
|--------|------|
| Move Up / Down / Left / Right | W, A, S, D or Arrow keys |
| Focus (slow, precise movement) | X or L |
| Boost (fast movement) | Z or K |
| Speed up time (hold) | Speed-up input (`ui_accept`) |

Movement bindings are taken from the project's Input Map (`project.godot`, `[input]` section). Focus and Boost are mutually exclusive; when neither is held the player moves at normal speed.

## How to Run

1. **Clone the repository.**
   ```bash
   git clone https://github.com/oeueGHa/Brackeys-GameJam-2025.2.git
   cd brackeys-game-jam-2025.2-(eat-biscuit-up)
   ```
2. **Open the project in Godot Engine.**
   - Install Godot 4.6 (or later 4.x) with the GL Compatibility renderer.
   - Open the project folder (`project.godot` is in the root).
3. **Run the project.**
   - Press the Play button in the editor. The main scene is `res://scenes/menu.tscn`.

No additional build steps or dependencies are required. The `export/html` folder is present in the repository but contains no committed web build, so there is no playable browser demo included.

## Project Structure

```
res://
├── assets/              # Game art (enemies, environment, player) and sounds
├── globals/             # Autoload singletons: Game_Manager, Stats, SoundManager,
│                        # Type, Utils, CoordsDataBase
├── resources/           # Project resources
├── scenes/              # .tscn files: menu, gameplay, UI, enemies
│   ├── enemies/
│   ├── enemies/guns/
│   └── UI/
├── scripts/             # GDScript
│   ├── enemies_staff/   # Enemy, enemy_manager, enemy_script, lifecycle, projectile
│   ├── player/          # edok_controller, edok_trail
│   ├── score_system/    # Score_for_Biscuit, score_monitoring
│   └── UI/              # menu, hp_bar, settings, win/lose screens
├── export/html/         # Web export template (empty in this repository)
├── project.godot        # Project configuration (Godot 4.6)
└── icon.svg             # Project icon
```

Most important folders:
- `assets/` — sprites and audio used in the game.
- `globals/` — autoloaded singletons that hold shared game state (score, HP, time, boundaries, audio).
- `scenes/` — instantiated game screens and entities; `menu.tscn` is the entry point.
- `scripts/` — gameplay logic; `va_za.gd` drives the main gameplay level, `enemy_manager.gd` drives enemy waves.

## What I Learned / Technical Highlights

Technical aspects of the project that may be relevant when evaluating the code:

- **Procedural terrain carving** — a dynamic grid of `Quadrant` polygons is generated as the camera moves; the player's trail carves into these polygons, and old quadrants are culled (`AMOUNT_OF_QUADRANTS_TO_DELETE`) to keep memory and performance stable.
- **Dynamic trail** — the player's path is recorded and converted each frame into a `CollisionPolygon2D` that both damages enemies and erodes terrain.
- **Singleton architecture** — shared state lives in autoloads (`GameManager`, `Stats`, `SoundManager`, `Type`, `Utils`, `CoordsDataBase`) rather than being passed between nodes.
- **Timeline-based wave system** — enemy spawns and projectile fire events are scheduled by timestamp in `enemy_manager.gd` and `lifecycle.gd`.
- **Per-type projectile behavior** — bullets move differently depending on the enemy type that fired them and reflect off level boundaries.
- **Time manipulation** — the game's `time_scale` can be raised to speed up gameplay while holding an input.
- **Invincibility frames** — temporary immunity after taking damage, handled through the `Stats` autoload and an `AnimationPlayer` invincibility effect.

## Credits

- Game created for the **Brackeys Game Jam 2025.2** (theme: Eat Biscuit Up).
- Engine: Godot 4.6.
- Font included in the project: `Dualstrike-Regular.ttf` (located in `assets/`; no author or license information is documented in the repository).
- No third-party asset, music, or code attributions are documented in the repository. All game code and scenes are part of this project.

---

*This README describes only what is present in the repository. Planned or unimplemented features are not listed.*