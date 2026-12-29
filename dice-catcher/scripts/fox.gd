class_name Fox
extends Node2D

@export var speed: float = 1200.0
@onready var fox_body = $Fox_Body

func _process(delta: float) -> void:
	var direction = Input.get_axis("ui_left", "ui_right")
	position.x += direction * speed * delta
