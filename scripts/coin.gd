extends ColorRect
## Collectible coin for the Coin Collector game.
##
## Represents a coin that the player can collect.
## Emits a signal when collected and removes itself from the scene.

## Emitted when this coin is collected by the player
signal collected

## The size of the coin rectangle
@export var coin_size: Vector2 = Vector2(20, 20)

## The color of the coin
@export var coin_color: Color = Color.YELLOW


func _ready() -> void:
	# Set up coin appearance
	color = coin_color
	size = coin_size


## Sets the coin's position to a random location within the viewport
func set_random_position() -> void:
	var viewport_size = get_viewport_rect().size
	position = Vector2(
		randf_range(0, viewport_size.x - size.x),
		randf_range(0, viewport_size.y - size.y)
	)


## Gets the collision rectangle for this coin
func get_collision_rect() -> Rect2:
	return Rect2(position, size)


## Called when the coin is collected
func collect() -> void:
	collected.emit()
	queue_free()
