# Coin Collector - Architecture Documentation

## Overview

Coin Collector follows a modular, component-based architecture leveraging Godot's scene-script system. The design emphasizes separation of concerns, maintainability, and extensibility.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────┐
│                    Main Scene                       │
│                   (Node2D Root)                     │
│  ┌──────────────────────────────────────────────┐  │
│  │              Game Manager                    │  │
│  │              (main.gd)                       │  │
│  │  • Spawns coins                             │  │
│  │  • Tracks game state                        │  │
│  │  • Handles collision detection              │  │
│  │  • Manages win condition                    │  │
│  └──────────────────────────────────────────────┘  │
│           │                      │                  │
│           ▼                      ▼                  │
│  ┌────────────────┐     ┌────────────────┐        │
│  │     Player     │     │  Coin (x10)    │        │
│  │  (ColorRect)   │     │  (ColorRect)   │        │
│  │  player.gd     │     │    coin.gd     │        │
│  │                │     │                │        │
│  │ • Movement     │     │ • Position     │        │
│  │ • Input        │     │ • Collection   │        │
│  │ • Boundaries   │     │ • Signal emit  │        │
│  └────────────────┘     └────────────────┘        │
│           │                      │                  │
│           └──────────┬───────────┘                  │
│                      ▼                              │
│           ┌────────────────────┐                    │
│           │        HUD         │                    │
│           │   (CanvasLayer)    │                    │
│           │      hud.gd        │                    │
│           │                    │                    │
│           │  • Score display   │                    │
│           │  • Win message     │                    │
│           │  • Restart button  │                    │
│           └────────────────────┘                    │
└─────────────────────────────────────────────────────┘
```

## Core Components

### 1. Main Game Controller (`scripts/main.gd`)

**Responsibility**: Central game orchestration and state management

**Key Functions**:
- `_spawn_coins()`: Creates and positions coin instances
- `_check_collisions()`: Detects player-coin intersections
- `_on_coin_collected()`: Handles collection events
- `_on_game_won()`: Triggers win state
- `reset_game()`: Resets game state for replay

**State Variables**:
- `coins: Array`: Active coin references
- `score: int`: Current player score
- `game_won: bool`: Win state flag

**Design Patterns**:
- **Observer Pattern**: Listens to coin collection signals
- **Factory Pattern**: Instantiates coin scenes dynamically

### 2. Player Controller (`scripts/player.gd`)

**Responsibility**: Player character behavior and input handling

**Key Functions**:
- `_ready()`: Initializes player appearance and position
- `_process(delta)`: Frame-by-frame updates
- `_handle_movement(delta)`: Processes input and updates position
- `_clamp_to_viewport()`: Enforces boundary constraints
- `get_collision_rect()`: Returns collision bounds

**Exported Properties**:
- `speed: float`: Movement speed (default: 200)
- `player_size: Vector2`: Player dimensions
- `player_color: Color`: Visual appearance

**Input Mapping**:
- Arrow keys / WASD for 8-directional movement
- Diagonal movement is normalized for consistent speed

### 3. Coin Component (`scripts/coin.gd`)

**Responsibility**: Collectible item behavior

**Key Functions**:
- `_ready()`: Sets up appearance
- `set_random_position()`: Positions randomly in viewport
- `get_collision_rect()`: Returns collision bounds
- `collect()`: Emits signal and removes self

**Signals**:
- `collected`: Emitted when player collects this coin

**Design Pattern**:
- **Signal-Based Communication**: Decouples coin from game logic

### 4. HUD Manager (`scripts/hud.gd`)

**Responsibility**: User interface display and interaction

**Key Functions**:
- `_ready()`: Initializes UI state
- `update_score(score, total)`: Updates score display
- `show_win_message()`: Displays victory screen
- `hide_win_message()`: Hides victory screen
- `_on_restart_button_pressed()`: Reloads scene

**UI Elements**:
- Score label: Shows "Score: X / Y"
- Win label: "You Win! All Coins Collected!"
- Restart button: Triggers scene reload

## Data Flow

### Game Start Sequence

```
1. Main._ready()
   └─> _spawn_coins()
       ├─> Create 10 coin instances
       ├─> Set random positions
       ├─> Connect to collected signals
       └─> Add to scene tree
   └─> HUD.update_score(0, 10)

2. Player._ready()
   └─> Center on screen
   └─> Set appearance

3. Game loop starts
   └─> Player._process(delta)
       └─> _handle_movement(delta)
   └─> Main._process(delta)
       └─> _check_collisions()
```

### Coin Collection Flow

```
1. Player moves into coin position
2. Main._check_collisions() detects intersection
3. coin.collect() called
4. Coin emits collected signal
5. Main._on_coin_collected() receives signal
   ├─> Increment score
   ├─> Update HUD
   └─> Check win condition
6. Coin removes itself (queue_free())
```

### Win Condition Flow

```
1. Score reaches coin_count
2. Main._on_game_won() called
   ├─> Set game_won = true
   └─> HUD.show_win_message()
3. Collision checking stops
4. Player can still move
5. User clicks restart button
   └─> get_tree().reload_current_scene()
```

## Design Principles

### 1. Separation of Concerns
Each component has a single, well-defined responsibility:
- Player handles only movement and input
- Coin handles only its own lifecycle
- Main orchestrates without knowing implementation details
- HUD manages only presentation

### 2. Signal-Based Communication
Components communicate through Godot signals rather than direct references:
- Reduces coupling
- Enables easy component replacement
- Facilitates testing and debugging

### 3. Exported Properties
Game parameters are exposed via `@export` annotations:
- Enables tweaking in Godot editor
- No code changes needed for balancing
- Supports rapid iteration

### 4. Type Safety
All code uses explicit type hints:
- Catches errors at edit time
- Improves IDE autocomplete
- Self-documenting code

### 5. Scene Composition
Scenes are modular and reusable:
- Player scene can be dropped into any project
- Coin scene is a prefab instantiated dynamically
- HUD is a separate UI layer

## Extensibility Points

### Adding New Features

**Power-ups**:
```gdscript
# Create power_up.gd similar to coin.gd
signal collected(power_type: String)

# In main.gd
func _on_power_up_collected(power_type: String):
    match power_type:
        "speed":
            player.speed *= 2
        "invincibility":
            player.invincible = true
```

**Enemies**:
```gdscript
# Create enemy.gd
extends CharacterBody2D

func _physics_process(delta):
    # AI logic
    move_toward_player(delta)

# In main.gd
func _check_collisions():
    # Add enemy collision detection
    for enemy in enemies:
        if player_rect.intersects(enemy.get_collision_rect()):
            _on_player_hit()
```

**Multiple Levels**:
```gdscript
# Create level_manager.gd
var current_level: int = 1

func load_level(level_num: int):
    var level_scene = load("res://scenes/levels/level_%d.tscn" % level_num)
    get_tree().change_scene_to_packed(level_scene)
```

## Performance Considerations

### Current Optimizations

1. **Collision Detection**:
   - Only checks while game is active (`if not game_won`)
   - Breaks loop after first collision
   - Uses simple rectangle intersection (O(1))

2. **Signal Efficiency**:
   - Signals are connected once at spawn
   - Automatic disconnection on queue_free()

3. **Rendering**:
   - Simple ColorRect nodes (minimal overhead)
   - No complex shaders or effects

### Scalability

Current architecture scales well:
- **100 coins**: No performance impact
- **1000 coins**: Minor impact on collision checks
- **10000 coins**: Consider spatial partitioning (QuadTree)

### Suggested Improvements for Scaling

```gdscript
# Spatial partitioning for many objects
class_name QuadTree

func insert(object: Node2D):
    # Add to appropriate quadrant

func query(area: Rect2) -> Array:
    # Return only nearby objects
```

## Testing Strategy

### Manual Testing Checklist
- [ ] Player moves in all 8 directions
- [ ] Player cannot move outside viewport
- [ ] Coins spawn at valid positions
- [ ] Collision detection works reliably
- [ ] Score updates correctly
- [ ] Win condition triggers at correct score
- [ ] Restart button resets game properly

### Unit Testing (Future)
```gdscript
# test_player.gd
extends GutTest

func test_player_movement():
    var player = Player.new()
    var initial_pos = player.position
    player._handle_movement(0.1)
    assert_ne(player.position, initial_pos)
```

## Security Considerations

### Input Validation
- All input uses Godot's built-in action system
- No direct keyboard scanning or injection risks

### Save Data Integrity (Future)
```gdscript
# When implementing save system
func save_game():
    var save_data = {
        "score": score,
        "checksum": _calculate_checksum(score)
    }

func load_game(save_data: Dictionary):
    if save_data.checksum != _calculate_checksum(save_data.score):
        push_error("Save data corrupted!")
        return
```

## Future Architecture Considerations

### Service Locator Pattern
For managing global systems:
```gdscript
# services/game_services.gd
class_name GameServices

static var audio_manager: AudioManager
static var save_manager: SaveManager
static var settings_manager: SettingsManager
```

### State Machine Pattern
For complex game states:
```gdscript
# states/game_state.gd
class_name GameState

enum States { MENU, PLAYING, PAUSED, GAME_OVER }
var current_state: States

func change_state(new_state: States):
    _exit_state(current_state)
    current_state = new_state
    _enter_state(current_state)
```

### Event Bus Pattern
For global event distribution:
```gdscript
# autoload/event_bus.gd
extends Node

signal coin_collected(position: Vector2)
signal player_damaged(damage: int)
signal level_completed(level: int)
```

## Conclusion

The Coin Collector architecture prioritizes:
- **Simplicity**: Easy to understand and modify
- **Modularity**: Components are independent and reusable
- **Extensibility**: Clear patterns for adding features
- **Maintainability**: Well-documented and typed code

This foundation supports both learning and growth into a more complex game.
