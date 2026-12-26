[English version](#english-version)

## Eat Biscuit Up (RU)

Короткая аркада на Godot 4.6, созданная для **Brackeys Game Jam 2025.2**. Пилот движется вверх по скроллирующей бисквитной местности, оставляя след, который «съедает» terrain, и уворачивается от волн врагов. Цель — победить босса за 180 секунд, не потеряв все HP.
### Геймплей

![Gameplay GIF](assets/gameplay.gif)

*Замените на свою гифку (вертикальный формат).*



### Управление

| Действие | Клавиши |
|---|---|
| Движение | W, A, S, D / стрелки |
| Focus (точность) | X или L |
| Boost (скорость) | Z или K |
| Ускорение времени | `ui_accept` |

### Особенности

- Движение в 3 режима (normal / Focus / Boost)
- След игрока как динамический `CollisionPolygon2D` — наносит урон и рвет terrain
- Процедурный terrain с квадрантами и очисткой старых
- Волны врагов по таймлайну (обучение + 9 волн + босс)
- HP с фреймами неуязвимости, очки с комбо, таймер 180 сек
- Меню, настройки, экран победы/поражения

### Технологии

Godot 4.6 (GL Compatibility), GDScript (типизированный), автозагрузки (singletons).

### Запуск

Игра доступна на itch.io: https://queeflex.itch.io/eat-biscuit-up

Локально: клонируйте репозиторий, откройте `project.godot` в Godot 4.6 и нажмите Play (главная сцена: `res://scenes/menu.tscn`).

### Структура проекта

- `assets/` — спрайты и звук
- `globals/` — сингルトны состояния и аудио
- `scenes/` — меню, геймплей, UI, враги
- `scripts/` — GDScript логика

### Авторы

Игра сделана для Brackeys Game Jam 2025.2. Шрифт: `Dualstrike-Regular.ttf`. Сторонних атрибуций не документировано.

---

### Gameplay

![Gameplay GIF](assets/gameplay.gif)

*Replace with your GIF (vertical format).*


## English version

# Eat Biscuit Up

Short score-based arcade game made for the **Brackeys Game Jam 2025.2**. Built with **Godot 4.6** (GL Compatibility) in GDScript.

Pilot an eater moving upward through a scrolling biscuit terrain, carving the ground as you go, while dodging waves of enemies and projectiles. Defeat the boss before the 180-second timer runs out — lose all your HP, and the run ends.

**Genre:** Arcade / avoidance, vertical-scrolling, terrain-carving mechanic.

**Core mechanics:**

- Movement with three modes: normal, Focus (slow, precise), Boost (fast)
- Hold an input to speed up game time (`time_scale`)
- Player trail as a dynamic `CollisionPolygon2D` that damages enemies and carves terrain
- Timed enemy waves (tutorial, 9 waves, boss wave)
- HP with invincibility frames; score zones with combo multiplier
- Win: defeat the boss. Lose: timer hits zero or HP reaches zero

**Controls**

| Action | Keys |
|---|---|
| Move | W, A, S, D / Arrows |
| Focus | X or L |
| Boost | Z or K |
| Speed up time (hold) | `ui_accept` |

**Technologies:** Godot 4.6 (GL Compatibility), GDScript (typed), autoload singletons.

**How to Run / Play**

Play online on itch.io: https://queeflex.itch.io/eat-biscuit-up

To run locally, clone the repo, open `project.godot` in Godot 4.6, and press Play (main scene: `res://scenes/menu.tscn`).

**Project Structure**

- `assets/` — sprites and audio
- `globals/` — autoload singletons (`GameManager`, `Stats`, `SoundManager`, `Type`, `Utils`, `CoordsDataBase`)
- `scenes/` — menu, gameplay, UI, enemies
- `scripts/` — GDScript gameplay logic

**Credits**

Made for Brackeys Game Jam 2025.2. Font: `Dualstrike-Regular.ttf` (no documented author/license). No third-party asset attributions are documented.

This README describes only what is present in the repository.
