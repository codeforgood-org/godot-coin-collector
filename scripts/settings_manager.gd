extends Node
## Settings manager (Autoload Singleton).
##
## Handles loading and saving of game settings and player progress.
## Uses Godot's ConfigFile for simple key-value storage.

## Path to the settings file
const SETTINGS_FILE = "user://settings.cfg"

## Path to the save file
const SAVE_FILE = "user://save_data.cfg"

## ConfigFile for settings
var settings_config: ConfigFile = ConfigFile.new()

## ConfigFile for save data
var save_config: ConfigFile = ConfigFile.new()


func _ready() -> void:
	load_settings()
	load_save_data()


## Loads settings from file, or creates default settings if file doesn't exist
func load_settings() -> void:
	var err = settings_config.load(SETTINGS_FILE)

	if err != OK:
		# File doesn't exist, create default settings
		create_default_settings()
		save_settings()
	else:
		# Apply loaded settings
		apply_settings()


## Creates default settings
func create_default_settings() -> void:
	# Audio settings
	settings_config.set_value("audio", "master_volume", 1.0)
	settings_config.set_value("audio", "music_volume", 0.7)
	settings_config.set_value("audio", "sfx_volume", 0.8)
	settings_config.set_value("audio", "master_muted", false)
	settings_config.set_value("audio", "music_muted", false)
	settings_config.set_value("audio", "sfx_muted", false)

	# Video settings
	settings_config.set_value("video", "fullscreen", false)
	settings_config.set_value("video", "vsync", true)

	# Gameplay settings
	settings_config.set_value("gameplay", "difficulty", GameManager.Difficulty.EASY)


## Saves settings to file
func save_settings() -> void:
	var err = settings_config.save(SETTINGS_FILE)
	if err != OK:
		push_error("Failed to save settings: " + str(err))


## Applies settings to the game
func apply_settings() -> void:
	# Apply audio settings
	if AudioManager:
		AudioManager.master_volume = settings_config.get_value("audio", "master_volume", 1.0)
		AudioManager.music_volume = settings_config.get_value("audio", "music_volume", 0.7)
		AudioManager.sfx_volume = settings_config.get_value("audio", "sfx_volume", 0.8)
		AudioManager.master_muted = settings_config.get_value("audio", "master_muted", false)
		AudioManager.music_muted = settings_config.get_value("audio", "music_muted", false)
		AudioManager.sfx_muted = settings_config.get_value("audio", "sfx_muted", false)
		AudioManager._update_volumes()

	# Apply video settings
	var fullscreen = settings_config.get_value("video", "fullscreen", false)
	if fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

	var vsync = settings_config.get_value("video", "vsync", true)
	if vsync:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	else:
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)

	# Apply gameplay settings
	if GameManager:
		var difficulty = settings_config.get_value("gameplay", "difficulty", GameManager.Difficulty.EASY)
		GameManager.current_difficulty = difficulty


## Updates a setting value
func set_setting(section: String, key: String, value) -> void:
	settings_config.set_value(section, key, value)
	save_settings()


## Gets a setting value
func get_setting(section: String, key: String, default = null):
	return settings_config.get_value(section, key, default)


## Loads save data from file
func load_save_data() -> void:
	var err = save_config.load(SAVE_FILE)

	if err != OK:
		# File doesn't exist, create default save data
		create_default_save_data()
		save_game_data()
	else:
		# Apply loaded data to GameManager
		apply_save_data()


## Creates default save data
func create_default_save_data() -> void:
	# High scores for each difficulty
	save_config.set_value("scores", "easy_best_time", 0.0)
	save_config.set_value("scores", "medium_best_time", 0.0)
	save_config.set_value("scores", "hard_best_time", 0.0)

	# Statistics
	save_config.set_value("stats", "games_played", 0)
	save_config.set_value("stats", "coins_collected", 0)
	save_config.set_value("stats", "total_playtime", 0.0)


## Saves game data to file
func save_game_data() -> void:
	var err = save_config.save(SAVE_FILE)
	if err != OK:
		push_error("Failed to save game data: " + str(err))


## Applies save data to GameManager
func apply_save_data() -> void:
	if GameManager:
		GameManager.high_scores[GameManager.Difficulty.EASY] = save_config.get_value("scores", "easy_best_time", 0.0)
		GameManager.high_scores[GameManager.Difficulty.MEDIUM] = save_config.get_value("scores", "medium_best_time", 0.0)
		GameManager.high_scores[GameManager.Difficulty.HARD] = save_config.get_value("scores", "hard_best_time", 0.0)


## Saves the current high scores
func save_high_scores() -> void:
	if GameManager:
		save_config.set_value("scores", "easy_best_time", GameManager.high_scores[GameManager.Difficulty.EASY])
		save_config.set_value("scores", "medium_best_time", GameManager.high_scores[GameManager.Difficulty.MEDIUM])
		save_config.set_value("scores", "hard_best_time", GameManager.high_scores[GameManager.Difficulty.HARD])
		save_game_data()


## Increments a statistic
func increment_stat(stat_name: String, amount: float = 1.0) -> void:
	var current = save_config.get_value("stats", stat_name, 0.0)
	save_config.set_value("stats", stat_name, current + amount)
	save_game_data()


## Gets a statistic value
func get_stat(stat_name: String, default: float = 0.0) -> float:
	return save_config.get_value("stats", stat_name, default)


## Resets all save data (use with caution!)
func reset_save_data() -> void:
	create_default_save_data()
	save_game_data()
	if GameManager:
		GameManager.high_scores[GameManager.Difficulty.EASY] = 0.0
		GameManager.high_scores[GameManager.Difficulty.MEDIUM] = 0.0
		GameManager.high_scores[GameManager.Difficulty.HARD] = 0.0
