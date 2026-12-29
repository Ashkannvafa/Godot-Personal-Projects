extends Node2D

@onready var dice_sprite: Sprite2D = $Dice_Body/DiceSprite

func _ready() -> void:
	position.x = randf_range(50.0, get_viewport_rect().size.x - 50.0)

func _process(delta: float) -> void:
	dice_sprite.rotation_degrees += 180.0 * delta
