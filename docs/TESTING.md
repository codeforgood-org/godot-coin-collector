# Testing Guide

This document provides guidelines for testing Coin Collector to ensure quality and catch bugs before release.

## Table of Contents
- [Testing Philosophy](#testing-philosophy)
- [Manual Testing](#manual-testing)
- [Test Checklist](#test-checklist)
- [Bug Reporting](#bug-reporting)
- [Performance Testing](#performance-testing)
- [Future: Automated Testing](#future-automated-testing)

---

## Testing Philosophy

### Core Principles
1. **Test Early and Often**: Test as you develop, not just at the end
2. **Test All Platforms**: If targeting multiple platforms, test on all
3. **Test Edge Cases**: Don't just test the happy path
4. **Test Like a Player**: Play the game naturally, not just mechanically
5. **Document Everything**: Record bugs with clear steps to reproduce

### Types of Testing
- **Functional Testing**: Does it work as intended?
- **Usability Testing**: Is it easy to use?
- **Performance Testing**: Does it run smoothly?
- **Compatibility Testing**: Works on different systems?
- **Regression Testing**: Did new changes break old features?

---

## Manual Testing

### Prerequisites
- Godot 4.3 or later installed
- Project loaded and running
- Clean save data (delete `user://` folder for fresh test)

### Testing Sessions

#### Session 1: Core Gameplay (15 minutes)

**Objective**: Verify basic game loop works correctly

1. **Start Game**
   - [ ] Main menu loads correctly
   - [ ] Play button is focused by default
   - [ ] All buttons are clickable

2. **Player Movement**
   - [ ] Arrow keys move the player
   - [ ] WASD keys move the player
   - [ ] Diagonal movement is smooth
   - [ ] Player cannot move outside viewport
   - [ ] Player stops at boundaries

3. **Coin Collection**
   - [ ] Coins spawn in random positions
   - [ ] Coins are visible and distinct
   - [ ] Player can collect coins by touching them
   - [ ] Score updates immediately on collection
   - [ ] Collected coins disappear
   - [ ] Particle effects appear on collection

4. **Win Condition**
   - [ ] Message appears when all coins collected
   - [ ] Restart button appears
   - [ ] Timer stops
   - [ ] Player can still move after winning
   - [ ] Restart button resets the game correctly

#### Session 2: UI and Menus (10 minutes)

**Objective**: Test all UI interactions

1. **Main Menu**
   - [ ] Title is visible and centered
   - [ ] Play button starts the game
   - [ ] Settings button exists (may show TODO)
   - [ ] Quit button exits the game
   - [ ] Keyboard navigation works (Tab/Enter)

2. **Pause Menu**
   - [ ] Escape key pauses the game
   - [ ] P key pauses the game
   - [ ] Game freezes when paused
   - [ ] Resume button continues the game
   - [ ] Restart button resets the level
   - [ ] Main Menu button returns to main menu
   - [ ] Pause overlay darkens the screen

3. **HUD**
   - [ ] Score displays correctly (X / Total)
   - [ ] Timer updates every frame
   - [ ] Timer displays MM:SS.MS format
   - [ ] Win message is centered and readable
   - [ ] Restart button is clickable

#### Session 3: Game Systems (10 minutes)

**Objective**: Test managers and persistent data

1. **Timer System**
   - [ ] Timer starts at 00:00.00
   - [ ] Timer counts up accurately
   - [ ] Timer stops when game is won
   - [ ] Timer resets on restart

2. **Difficulty System** (when implemented)
   - [ ] Easy mode: 10 coins
   - [ ] Medium mode: 15 coins
   - [ ] Hard mode: 20 coins
   - [ ] Difficulty persists across sessions

3. **Save/Load System**
   - [ ] Settings save correctly
   - [ ] Settings load on game start
   - [ ] High scores save
   - [ ] High scores load correctly

#### Session 4: Edge Cases (15 minutes)

**Objective**: Test unusual situations

1. **Boundary Testing**
   - [ ] Collect coin at screen edge
   - [ ] Move to all four corners
   - [ ] Spawn with coin at 0,0 position
   - [ ] Test with viewport at minimum size
   - [ ] Test with viewport at maximum size

2. **Rapid Input**
   - [ ] Mash movement keys rapidly
   - [ ] Press pause repeatedly
   - [ ] Click restart multiple times
   - [ ] Collect multiple coins quickly

3. **State Transitions**
   - [ ] Pause while moving
   - [ ] Pause while collecting coin
   - [ ] Restart during win screen
   - [ ] Return to menu during gameplay

4. **Performance**
   - [ ] Game runs at 60 FPS
   - [ ] No stuttering or lag
   - [ ] Memory usage is stable
   - [ ] No console errors or warnings

---

## Test Checklist

### Pre-Release Checklist

Use this before any release:

#### Functionality
- [ ] All core features work
- [ ] No critical bugs
- [ ] All menus functional
- [ ] Save/load works
- [ ] Settings persist

#### Performance
- [ ] 60 FPS minimum
- [ ] No memory leaks
- [ ] Fast load times
- [ ] Smooth gameplay

#### Polish
- [ ] No placeholder text
- [ ] All UI aligned
- [ ] Consistent styling
- [ ] No debug prints
- [ ] Proper error handling

#### Documentation
- [ ] README up to date
- [ ] CHANGELOG updated
- [ ] Known issues listed
- [ ] Credits accurate

#### Platforms
- [ ] Windows build works
- [ ] Linux build works
- [ ] macOS build works
- [ ] Web build works

---

## Bug Reporting

### Bug Report Template

When you find a bug, use this format:

```markdown
**Title**: Brief description

**Severity**: Critical / High / Medium / Low

**Environment**:
- Godot Version: 4.3
- OS: Windows 11 / Ubuntu 22.04 / macOS 14
- Build: Editor / Export

**Steps to Reproduce**:
1. Start the game
2. Click on X
3. Do Y
4. Observe Z

**Expected Behavior**:
What should happen

**Actual Behavior**:
What actually happens

**Screenshots**:
[Attach if applicable]

**Console Output**:
```
[Paste any error messages]
```

**Additional Context**:
Any other relevant information
```

### Bug Severity Levels

- **Critical**: Game crashes, data loss, cannot proceed
- **High**: Major feature broken, significant gameplay impact
- **Medium**: Feature partially broken, workaround exists
- **Low**: Minor visual issue, typo, polish

---

## Performance Testing

### FPS Testing

1. Open Godot editor
2. Run the game (F5)
3. Enable FPS counter:
   - In editor: Debug → Display FPS
4. Play for 5 minutes
5. Record minimum, maximum, average FPS

**Acceptable Performance**:
- **Desktop**: 60 FPS minimum
- **Web**: 30 FPS minimum
- **Mobile**: 30 FPS minimum (future)

### Memory Testing

1. Run game
2. Monitor memory in Task Manager / Activity Monitor
3. Play for 15 minutes
4. Check for memory growth

**Red Flags**:
- Memory continuously increasing
- Memory exceeds 100 MB for this simple game
- FPS drops over time

### Profiling

Use Godot's built-in profiler:

1. Run game from editor (F5)
2. Open Debugger panel
3. Go to Profiler tab
4. Enable profiling
5. Play the game
6. Review results:
   - **Physics**: Collision detection
   - **Scripts**: Game logic
   - **Rendering**: Visual performance

---

## Future: Automated Testing

### Unit Testing (Planned)

When the project grows, consider using GUT (Godot Unit Test):

```gdscript
# Example test
extends GutTest

func test_player_movement():
    var player = Player.new()
    var initial_pos = player.position
    player._handle_movement(0.1)
    assert_ne(player.position, initial_pos, "Player should move")

func test_coin_collection():
    var coin = Coin.new()
    var collected = false
    coin.collected.connect(func(): collected = true)
    coin.collect()
    assert_true(collected, "Coin should emit collected signal")
```

### Integration Testing

Test how components work together:

```gdscript
func test_game_win_condition():
    var main = Main.new()
    main.coin_count = 1
    main._ready()

    # Simulate collecting the coin
    main.score = 1
    main._on_coin_collected()

    assert_true(main.game_won, "Game should be won")
```

### CI/CD Testing

Set up GitHub Actions to:
- Run automated tests on every commit
- Build exports for all platforms
- Check for errors and warnings
- Validate code style

---

## Test Log Template

Keep a log of testing sessions:

```markdown
## Test Session: [Date]

**Tester**: [Name]
**Version**: [Commit hash / version number]
**Duration**: [Time spent]
**Focus Area**: [What you tested]

### Issues Found:
1. [Issue #1 with severity]
2. [Issue #2 with severity]

### Passed Tests:
- [Feature X]
- [Feature Y]

### Notes:
[Any observations or suggestions]
```

---

## Testing Tips

### For Testers

1. **Clear Your Save Data**: Test with fresh state
2. **Try to Break It**: Be creative with inputs
3. **Test Incrementally**: Test as features are added
4. **Document Immediately**: Write bugs down right away
5. **Verify Fixes**: Retest after bugs are fixed

### For Developers

1. **Test Your Own Code**: Don't just write and commit
2. **Add Debug Helpers**: Create cheat codes for testing
3. **Log Important Events**: Use print statements during dev
4. **Handle Errors Gracefully**: Don't let game crash
5. **Write Testable Code**: Modular code is easier to test

---

## Debug Helpers

### Cheat Codes (for testing)

Add these to your game for easier testing:

```gdscript
# In main.gd, add to _input():
func _input(event: InputEvent) -> void:
    if OS.is_debug_build():
        if event.is_action_pressed("ui_page_up"):
            # Win instantly
            score = coin_count
            _on_game_won()

        if event.is_action_pressed("ui_page_down"):
            # Spawn extra coin
            var coin = COIN_SCENE.instantiate()
            add_child(coin)
            coin.set_random_position()
```

### Console Commands

Print useful debug info:

```gdscript
print("Player position: ", player.position)
print("Coins remaining: ", coins.size())
print("FPS: ", Engine.get_frames_per_second())
```

---

## Conclusion

Good testing ensures a quality game. Follow these guidelines, and Coin Collector will be stable and fun to play!

**Remember**: Every bug found in testing is one less bug players will encounter!
