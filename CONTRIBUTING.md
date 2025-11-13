# Contributing to Coin Collector

Thank you for your interest in contributing to Coin Collector! We welcome contributions from everyone.

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Workflow](#development-workflow)
- [Coding Standards](#coding-standards)
- [Commit Guidelines](#commit-guidelines)
- [Pull Request Process](#pull-request-process)

## 🤝 Code of Conduct

This project follows a Code of Conduct to ensure a welcoming environment for all contributors:

- Be respectful and inclusive
- Accept constructive criticism gracefully
- Focus on what's best for the community
- Show empathy towards other community members

## 🚀 Getting Started

### Setting Up Your Development Environment

1. **Fork the repository** on GitHub

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/godot-coin-collector.git
   cd godot-coin-collector
   ```

3. **Add upstream remote**
   ```bash
   git remote add upstream https://github.com/codeforgood-org/godot-coin-collector.git
   ```

4. **Install Godot Engine 4.3+**
   - Download from [godotengine.org](https://godotengine.org/download)
   - Ensure you have the correct version (4.3 or later)

## 🔄 Development Workflow

### Before Starting Work

1. **Check existing issues** to avoid duplicate work
2. **Create or comment on an issue** describing what you plan to work on
3. **Wait for approval** from maintainers before starting major changes

### Working on Changes

1. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Keep your branch updated**
   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

3. **Make your changes**
   - Follow the coding standards (see below)
   - Test your changes thoroughly
   - Add comments for complex logic

4. **Test your changes**
   - Run the game and verify functionality
   - Test edge cases
   - Ensure no errors in Godot's output console

## 📝 Coding Standards

### GDScript Style Guide

Follow the [official Godot GDScript style guide](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html):

#### Naming Conventions

```gdscript
# Constants: UPPER_SNAKE_CASE
const MAX_SPEED = 200

# Variables and functions: snake_case
var player_health = 100
func calculate_damage():
    pass

# Classes and nodes: PascalCase
class_name PlayerController
```

#### Indentation and Spacing

- Use **tabs** for indentation (Godot default)
- One blank line between functions
- Two blank lines between classes

#### Documentation

- Add docstrings for all public functions and classes
- Use double-hash (##) for documentation comments

```gdscript
## Calculates the distance between two points.
##
## Returns the Euclidean distance as a float.
func calculate_distance(point_a: Vector2, point_b: Vector2) -> float:
    return point_a.distance_to(point_b)
```

#### Type Hints

Always use type hints for better code clarity and error checking:

```gdscript
# Good
func move_player(direction: Vector2, speed: float) -> void:
    position += direction * speed

# Avoid
func move_player(direction, speed):
    position += direction * speed
```

### Project Structure

- **scenes/**: All .tscn scene files
- **scripts/**: All .gd script files
- **assets/**: Images, sounds, fonts
  - **assets/sprites/**: Sprite images
  - **assets/sounds/**: Audio files
  - **assets/fonts/**: Font files
- **docs/**: Additional documentation

### File Organization

- One script per file
- Script name should match the node type it controls
- Keep scripts focused on a single responsibility

## 📜 Commit Guidelines

### Commit Message Format

```
<type>: <subject>

<body>

<footer>
```

#### Types

- **feat**: New feature
- **fix**: Bug fix
- **docs**: Documentation changes
- **style**: Code style changes (formatting, missing semicolons, etc.)
- **refactor**: Code refactoring
- **test**: Adding or updating tests
- **chore**: Maintenance tasks

#### Examples

```
feat: add sound effects for coin collection

- Added coin pickup sound
- Added win sound
- Integrated AudioStreamPlayer nodes

Closes #42
```

```
fix: prevent player from moving outside viewport

The player could previously move off-screen when moving quickly
near the edges. Added proper boundary clamping.

Fixes #38
```

## 🔍 Pull Request Process

### Before Submitting

1. **Update documentation** if you changed functionality
2. **Test thoroughly** - run the game multiple times
3. **Check for errors** in Godot's console
4. **Rebase on main** to ensure clean history

### Submitting Your PR

1. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create a Pull Request** on GitHub

3. **Fill out the PR template** with:
   - Clear description of changes
   - Related issue numbers
   - Screenshots/GIFs (if applicable)
   - Testing performed

### PR Title Format

```
<type>: <description>
```

Examples:
- `feat: add enemy characters`
- `fix: correct collision detection bug`
- `docs: update installation instructions`

### Review Process

- Maintainers will review your PR
- Address any requested changes
- Once approved, your PR will be merged!

## 🐛 Reporting Bugs

### Before Reporting

1. Check if the bug has already been reported
2. Try to reproduce the bug consistently
3. Test on the latest version

### Bug Report Should Include

- **Description**: Clear description of the bug
- **Steps to Reproduce**: Numbered list of steps
- **Expected Behavior**: What should happen
- **Actual Behavior**: What actually happens
- **Screenshots**: If applicable
- **Environment**:
  - Godot version
  - Operating system
  - Hardware specs (if performance-related)

## 💡 Suggesting Features

### Feature Request Should Include

- **Problem Statement**: What problem does this solve?
- **Proposed Solution**: How would it work?
- **Alternatives**: Other solutions you've considered
- **Additional Context**: Screenshots, mockups, examples

## 📚 Resources

- [Godot Documentation](https://docs.godotengine.org/)
- [GDScript Reference](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/index.html)
- [Godot Community](https://godotengine.org/community)

## ❓ Questions?

If you have questions about contributing:

1. Check existing documentation
2. Search closed issues
3. Ask in an issue or discussion
4. Reach out to maintainers

---

Thank you for contributing to Coin Collector! 🎮✨
