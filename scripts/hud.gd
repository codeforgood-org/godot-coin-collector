extends CanvasLayer
## Heads-Up Display (HUD) for the Coin Collector game.
##
## Displays the current score and game status messages.
## Also provides a restart button when the game is won.

## Reference to the score label
@onready var score_label: Label = $ScoreLabel

## Reference to the win message label
@onready var win_label: Label = $WinLabel

## Reference to the restart button
@onready var restart_button: Button = $RestartButton


func _ready() -> void:
	# Hide win message and restart button initially
	if win_label:
		win_label.hide()
	if restart_button:
		restart_button.hide()


## Updates the score display
func update_score(score: int, total: int) -> void:
	if score_label:
		score_label.text = "Score: %d / %d" % [score, total]


## Shows the win message and restart button
func show_win_message() -> void:
	if win_label:
		win_label.show()
	if restart_button:
		restart_button.show()


## Hides the win message and restart button
func hide_win_message() -> void:
	if win_label:
		win_label.hide()
	if restart_button:
		restart_button.hide()


## Called when the restart button is pressed
func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
