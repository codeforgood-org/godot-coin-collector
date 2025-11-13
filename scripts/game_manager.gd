extends Node
## Global game manager (Autoload Singleton).
##
## Manages game-wide settings like difficulty, high scores,
## and provides centralized access to game state.

## Game difficulty levels
enum Difficulty {
	EASY,     ## 10 coins, slower game
	MEDIUM,   ## 15 coins, normal speed
	HARD      ## 20 coins, faster game
}

## Current difficulty setting
var current_difficulty: Difficulty = Difficulty.EASY

## High score (best time) for each difficulty
var high_scores: Dictionary = {
	Difficulty.EASY: 0.0,
	Difficulty.MEDIUM: 0.0,
	Difficulty.HARD: 0.0
}

## Sound enabled flag
var sound_enabled: bool = true

## Music enabled flag
var music_enabled: bool = true


## Returns the number of coins for the current difficulty
func get_coin_count() -> int:
	match current_difficulty:
		Difficulty.EASY:
			return 10
		Difficulty.MEDIUM:
			return 15
		Difficulty.HARD:
			return 20
		_:
			return 10


## Returns the player speed multiplier for the current difficulty
func get_speed_multiplier() -> float:
	match current_difficulty:
		Difficulty.EASY:
			return 1.0
		Difficulty.MEDIUM:
			return 1.2
		Difficulty.HARD:
			return 1.5
		_:
			return 1.0


## Sets the difficulty level
func set_difficulty(difficulty: Difficulty) -> void:
	current_difficulty = difficulty


## Updates the high score for the current difficulty if the new time is better
func update_high_score(time: float) -> bool:
	if high_scores[current_difficulty] == 0.0 or time < high_scores[current_difficulty]:
		high_scores[current_difficulty] = time
		return true
	return false


## Gets the high score for the current difficulty
func get_high_score() -> float:
	return high_scores[current_difficulty]


## Gets the difficulty name as a string
func get_difficulty_name() -> String:
	match current_difficulty:
		Difficulty.EASY:
			return "Easy"
		Difficulty.MEDIUM:
			return "Medium"
		Difficulty.HARD:
			return "Hard"
		_:
			return "Unknown"
