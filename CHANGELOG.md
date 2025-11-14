# Changelog

All notable changes to the Coin Collector project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Main menu scene with Play, Settings, and Quit buttons
- Pause menu with Resume, Restart, and Main Menu options
- Timer system to track game completion time
- Difficulty system with Easy, Medium, and Hard modes
- GameManager singleton for global game state management
- High score tracking for each difficulty level
- Comprehensive documentation (ARCHITECTURE.md, CONTRIBUTING.md)
- GitHub issue templates (bug report, feature request)
- Pull request template
- Asset directory structure with README files
- .editorconfig for consistent code formatting
- Development roadmap document

### Changed
- Reorganized project structure with proper directories (scenes/, scripts/, assets/, docs/)
- Split monolithic code into modular, focused scripts
- Enhanced HUD to show score progress and elapsed time
- Updated main scene to start from main menu instead of directly into game
- Improved code documentation with comprehensive docstrings

### Fixed
- N/A

## [0.1.0] - Initial Release

### Added
- Basic player movement with arrow keys and WASD
- Coin collection mechanics
- Score tracking
- Simple ColorRect-based visuals
- Basic collision detection
- Win condition when all coins are collected
- Restart functionality
- MIT License
- .gitignore for Godot projects

### Core Features
- Player character (green square)
- 10 collectible coins (yellow squares)
- Viewport boundary clamping
- Real-time score display

---

## Version History

### Unreleased
- Current development version with extensive enhancements

### 0.1.0 - Initial Release
- Basic playable prototype with core coin collection mechanics

---

## How to Update This Changelog

When making changes:
1. Add entries under the **[Unreleased]** section
2. Categorize changes under:
   - **Added** for new features
   - **Changed** for changes in existing functionality
   - **Deprecated** for soon-to-be removed features
   - **Removed** for removed features
   - **Fixed** for bug fixes
   - **Security** for vulnerability fixes
3. When releasing a new version:
   - Change **[Unreleased]** to **[Version Number] - YYYY-MM-DD**
   - Create a new **[Unreleased]** section at the top
   - Update version links at the bottom

## Semantic Versioning Guide

Given a version number MAJOR.MINOR.PATCH:
- **MAJOR**: Incompatible API changes
- **MINOR**: Add functionality in a backward compatible manner
- **PATCH**: Backward compatible bug fixes

For pre-release versions, append a hyphen and identifier (e.g., 1.0.0-alpha, 1.0.0-beta.1)
