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

## Reference to the timer label
@onready var timer_label: Label = $TimerLabel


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


## Updates the timer display
func update_timer(elapsed_time: float) -> void:
	if timer_label:
		var minutes = int(elapsed_time) / 60
		var seconds = int(elapsed_time) % 60
		var milliseconds = int((elapsed_time - int(elapsed_time)) * 100)
		timer_label.text = "Time: %02d:%02d.%02d" % [minutes, seconds, milliseconds]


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
