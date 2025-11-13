extends Control
## Main menu screen for Coin Collector.
##
## Provides navigation to start the game, view settings,
## or quit the application.

## Reference to the title label
@onready var title_label: Label = $VBoxContainer/TitleLabel

## Reference to the play button
@onready var play_button: Button = $VBoxContainer/PlayButton

## Reference to the settings button
@onready var settings_button: Button = $VBoxContainer/SettingsButton

## Reference to the quit button
@onready var quit_button: Button = $VBoxContainer/QuitButton


func _ready() -> void:
	# Connect button signals
	if play_button:
		play_button.pressed.connect(_on_play_button_pressed)
	if settings_button:
		settings_button.pressed.connect(_on_settings_button_pressed)
	if quit_button:
		quit_button.pressed.connect(_on_quit_button_pressed)

	# Focus the play button by default
	if play_button:
		play_button.grab_focus()


## Called when the Play button is pressed
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


## Called when the Settings button is pressed
func _on_settings_button_pressed() -> void:
	# TODO: Implement settings screen
	print("Settings not yet implemented")


## Called when the Quit button is pressed
func _on_quit_button_pressed() -> void:
	get_tree().quit()
