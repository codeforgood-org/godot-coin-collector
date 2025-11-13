extends Node2D
## Main game controller for Coin Collector.
##
## Manages the game state, spawning coins, tracking score,
## and detecting collisions between the player and coins.

## Number of coins to spawn in the game
@export var coin_count: int = 10

## Preload the coin scene for efficient instantiation
const COIN_SCENE = preload("res://scenes/coin.tscn")

## Reference to the player node
@onready var player: ColorRect = $Player

## Reference to the HUD
@onready var hud: CanvasLayer = $HUD

## Array of active coins in the game
var coins: Array = []

## Current player score
var score: int = 0

## Whether the game has been won
var game_won: bool = false

## Elapsed game time in seconds
var elapsed_time: float = 0.0


func _ready() -> void:
	_spawn_coins()
	hud.update_score(score, coin_count)


func _process(delta: float) -> void:
	if not game_won:
		elapsed_time += delta
		hud.update_timer(elapsed_time)
		_check_collisions()


## Spawns coins at random positions in the viewport
func _spawn_coins() -> void:
	for i in coin_count:
		var coin = COIN_SCENE.instantiate()
		add_child(coin)
		coin.set_random_position()
		coin.collected.connect(_on_coin_collected)
		coins.append(coin)


## Checks for collisions between the player and coins
func _check_collisions() -> void:
	var player_rect = player.get_collision_rect()

	for coin in coins:
		if coin and is_instance_valid(coin):
			var coin_rect = coin.get_collision_rect()
			if player_rect.intersects(coin_rect):
				coin.collect()
				break  # Avoid modifying array during iteration


## Called when a coin is collected
func _on_coin_collected() -> void:
	score += 1
	hud.update_score(score, coin_count)

	# Check for win condition
	if score >= coin_count:
		_on_game_won()


## Called when all coins have been collected
func _on_game_won() -> void:
	game_won = true
	hud.show_win_message()


## Resets the game state
func reset_game() -> void:
	# Clear existing coins
	for coin in coins:
		if coin and is_instance_valid(coin):
			coin.queue_free()
	coins.clear()

	# Reset score and game state
	score = 0
	game_won = false
	elapsed_time = 0.0

	# Respawn coins
	_spawn_coins()

	# Update HUD
	hud.update_score(score, coin_count)
	hud.hide_win_message()
