# Assets Directory

This directory contains all game assets for Coin Collector.

## Directory Structure

```
assets/
├── sprites/     # Sprite images and textures
├── sounds/      # Sound effects and audio clips
└── fonts/       # Font files for text rendering
```

## Asset Guidelines

### Sprites
- **Format**: PNG with transparency preferred
- **Resolution**: Power of 2 dimensions recommended (e.g., 32x32, 64x64, 128x128)
- **Naming**: Use descriptive lowercase names with underscores (e.g., `player_idle.png`)
- **Organization**: Group related sprites in subdirectories

### Sounds
- **Format**: OGG Vorbis for music, WAV for short sound effects
- **Sample Rate**: 44.1 kHz recommended
- **Bit Depth**: 16-bit minimum
- **Naming**: Use descriptive names indicating the sound (e.g., `coin_collect.wav`, `background_music.ogg`)

### Fonts
- **Format**: TTF or OTF
- **License**: Ensure fonts are licensed for game use
- **Naming**: Use the font family name

## Adding New Assets

1. Place the asset in the appropriate subdirectory
2. Import the asset in Godot (drag and drop into the FileSystem panel)
3. Configure import settings in the Import dock if needed
4. Reference the asset in your scenes or scripts using `res://assets/...`

## Current Assets

Currently, the project uses programmatically generated visuals (ColorRect nodes).
When you're ready to add visual assets:
- Add sprite images to `sprites/`
- Replace ColorRect nodes with Sprite2D nodes
- Update the corresponding scripts to work with sprites

## License

All assets should be compatible with the project's MIT license or be properly attributed
if using third-party assets under different licenses.

## Recommended Resources

Free asset sources:
- [OpenGameArt.org](https://opengameart.org/)
- [itch.io Game Assets](https://itch.io/game-assets/free)
- [Kenney.nl](https://kenney.nl/assets)
- [FreeSVG.org](https://freesvg.org/)

Audio sources:
- [Freesound.org](https://freesound.org/)
- [OpenGameArt.org - Sounds](https://opengameart.org/art-search-advanced?keys=&field_art_type_tid%5B%5D=13)
- [ZapSplat](https://www.zapsplat.com/)

Font sources:
- [Google Fonts](https://fonts.google.com/)
- [Font Squirrel](https://www.fontsquirrel.com/)
- [1001 Fonts](https://www.1001fonts.com/)
