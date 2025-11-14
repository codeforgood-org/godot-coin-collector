extends Node
## Global audio manager (Autoload Singleton).
##
## Manages all sound effects and music playback throughout the game.
## Provides centralized volume control and audio state management.

## Audio bus names
const MASTER_BUS = "Master"
const MUSIC_BUS = "Music"
const SFX_BUS = "SFX"

## Audio player for background music
var music_player: AudioStreamPlayer

## Audio players pool for sound effects
var sfx_players: Array[AudioStreamPlayer] = []
var sfx_pool_size: int = 8

## Current volumes (0.0 to 1.0)
var master_volume: float = 1.0
var music_volume: float = 0.7
var sfx_volume: float = 0.8

## Mute states
var master_muted: bool = false
var music_muted: bool = false
var sfx_muted: bool = false


func _ready() -> void:
	# Create music player
	music_player = AudioStreamPlayer.new()
	music_player.bus = MUSIC_BUS
	add_child(music_player)

	# Create SFX player pool
	for i in sfx_pool_size:
		var player = AudioStreamPlayer.new()
		player.bus = SFX_BUS
		add_child(player)
		sfx_players.append(player)

	# Apply initial volumes
	_update_volumes()


## Plays background music
## If loop is true, the music will repeat
func play_music(stream: AudioStream, loop: bool = true) -> void:
	if not stream:
		return

	music_player.stream = stream
	if music_player.stream:
		music_player.stream.loop = loop
	music_player.play()


## Stops the currently playing music
func stop_music() -> void:
	music_player.stop()


## Pauses the music
func pause_music() -> void:
	music_player.stream_paused = true


## Resumes the music
func resume_music() -> void:
	music_player.stream_paused = false


## Plays a sound effect
## Returns true if played successfully, false if all players are busy
func play_sfx(stream: AudioStream) -> bool:
	if not stream:
		return false

	# Find an available player
	for player in sfx_players:
		if not player.playing:
			player.stream = stream
			player.play()
			return true

	# All players busy, use the first one (will cut off previous sound)
	sfx_players[0].stream = stream
	sfx_players[0].play()
	return true


## Sets the master volume (0.0 to 1.0)
func set_master_volume(volume: float) -> void:
	master_volume = clamp(volume, 0.0, 1.0)
	_update_volumes()


## Sets the music volume (0.0 to 1.0)
func set_music_volume(volume: float) -> void:
	music_volume = clamp(volume, 0.0, 1.0)
	_update_volumes()


## Sets the SFX volume (0.0 to 1.0)
func set_sfx_volume(volume: float) -> void:
	sfx_volume = clamp(volume, 0.0, 1.0)
	_update_volumes()


## Toggles master mute
func toggle_master_mute() -> void:
	master_muted = not master_muted
	_update_volumes()


## Toggles music mute
func toggle_music_mute() -> void:
	music_muted = not music_muted
	_update_volumes()


## Toggles SFX mute
func toggle_sfx_mute() -> void:
	sfx_muted = not sfx_muted
	_update_volumes()


## Updates all audio bus volumes based on current settings
func _update_volumes() -> void:
	# Convert 0.0-1.0 to decibels
	# -80 dB is effectively silent, 0 dB is max
	var master_db = linear_to_db(master_volume) if not master_muted else -80
	var music_db = linear_to_db(music_volume) if not music_muted else -80
	var sfx_db = linear_to_db(sfx_volume) if not sfx_muted else -80

	# Apply to buses (if they exist)
	var master_bus_idx = AudioServer.get_bus_index(MASTER_BUS)
	if master_bus_idx >= 0:
		AudioServer.set_bus_volume_db(master_bus_idx, master_db)

	# Note: Music and SFX buses would need to be created in the project settings
	# For now, we're using the master bus for all audio
	# In a full implementation, you'd create these buses in Project > Audio


## Converts linear volume (0.0-1.0) to decibels
func linear_to_db(linear: float) -> float:
	if linear <= 0.0:
		return -80.0
	return 20.0 * log(linear) / log(10.0)
