class_name GameOverScene
extends Node2D

@onready var over: Label = $CanvasLayer/Panel/CenterContainer/VBoxContainer/Label
@onready var score: Label = $CanvasLayer/Panel/CenterContainer/VBoxContainer/Label2
@onready var button: Button = $CanvasLayer/Panel/CenterContainer/VBoxContainer/Button

func _ready() -> void:
	over.text = "Game Over"
	button.text = "Restart"

func _process(delta: float) -> void:
	score.text = "Score : %d" % Globals.score
