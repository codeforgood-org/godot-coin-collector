extends CanvasLayer
## Pause menu for the Coin Collector game.
##
## Allows the player to pause the game, resume, restart, or return to main menu.
## Pauses the game tree when shown and resumes when hidden.

## Reference to the pause panel
@onready var pause_panel: Panel = $PausePanel

## Reference to the resume button
@onready var resume_button: Button = $PausePanel/VBoxContainer/ResumeButton

## Reference to the restart button
@onready var restart_button: Button = $PausePanel/VBoxContainer/RestartButton

## Reference to the main menu button
@onready var main_menu_button: Button = $PausePanel/VBoxContainer/MainMenuButton


func _ready() -> void:
	# Hide pause menu initially
	hide()

	# Connect button signals
	if resume_button:
		resume_button.pressed.connect(_on_resume_button_pressed)
	if restart_button:
		restart_button.pressed.connect(_on_restart_button_pressed)
	if main_menu_button:
		main_menu_button.pressed.connect(_on_main_menu_button_pressed)


func _input(event: InputEvent) -> void:
	# Toggle pause on Escape or P key
	if event.is_action_pressed("pause"):
		_toggle_pause()


## Toggles the pause state
func _toggle_pause() -> void:
	if visible:
		_resume_game()
	else:
		_pause_game()


## Pauses the game
func _pause_game() -> void:
	show()
	get_tree().paused = true
	if resume_button:
		resume_button.grab_focus()


## Resumes the game
func _resume_game() -> void:
	hide()
	get_tree().paused = false


## Called when the Resume button is pressed
func _on_resume_button_pressed() -> void:
	_resume_game()


## Called when the Restart button is pressed
func _on_restart_button_pressed() -> void:
	_resume_game()
	get_tree().reload_current_scene()


## Called when the Main Menu button is pressed
func _on_main_menu_button_pressed() -> void:
	_resume_game()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
