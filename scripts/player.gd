extends ColorRect
## Player character controller for the Coin Collector game.
##
## Handles player movement using arrow keys or WASD controls.
## The player is represented as a colored rectangle that can move
## in all four directions with boundary clamping to the viewport.

## Speed at which the player moves in pixels per second
@export var speed: float = 200.0

## The size of the player rectangle
@export var player_size: Vector2 = Vector2(40, 40)

## The color of the player
@export var player_color: Color = Color.LIME


func _ready() -> void:
	# Set up player appearance
	color = player_color
	size = player_size

	# Center player on screen
	var viewport_size = get_viewport_rect().size
	position = (viewport_size - size) / 2


func _process(delta: float) -> void:
	_handle_movement(delta)


## Handles player input and movement
func _handle_movement(delta: float) -> void:
	var direction = Vector2.ZERO

	# Get input direction
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1

	# Normalize diagonal movement and apply speed
	if direction != Vector2.ZERO:
		direction = direction.normalized()
		position += direction * speed * delta

	# Clamp player position to viewport bounds
	_clamp_to_viewport()


## Clamps the player position to stay within the viewport boundaries
func _clamp_to_viewport() -> void:
	var viewport_size = get_viewport_rect().size
	position.x = clamp(position.x, 0, viewport_size.x - size.x)
	position.y = clamp(position.y, 0, viewport_size.y - size.y)


## Gets the collision rectangle for this player
func get_collision_rect() -> Rect2:
	return Rect2(position, size)
