extends Node2D
@onready var touchscreen = $touchscreen
@onready var fox = $Fox
@onready var bg_music = $Music
@onready var eat_sound = $Eat
@onready var game_over = $GameOver
@onready var _scoreboard: Label = $ScoreBoard
@onready var gameover_scene = $GameOverScene
@onready var background = $Background
var dice_scene = preload("res://scenes/dice.tscn") 

func _ready() -> void:
	position_buttons()
	fit_background()
	get_viewport().size_changed.connect(position_buttons)
	gameover_scene.get_node("CanvasLayer").hide()
	game_over.process_mode = Node.PROCESS_MODE_ALWAYS
	gameover_scene.process_mode = Node.PROCESS_MODE_ALWAYS
	gameover_scene.button.pressed.connect(_on_button_pressed)
	bg_music.play()
	
	
	var timer = Timer.new()
	timer.wait_time = 1.0
	timer.timeout.connect(dice_spawn)
	add_child(timer)
	timer.start()
	
	dice_spawn()

func fit_background():
	var viewport_size = get_viewport_rect().size
	var texture_size = background.texture.get_size()

	var scale_factor = max(
		viewport_size.x / texture_size.x,
		viewport_size.y / texture_size.y
	)

	background.scale = Vector2.ONE * scale_factor
	background.position = viewport_size / 2

func position_buttons():
	var screen = get_viewport_rect().size

	var button_size = touchscreen.left_button.texture_normal.get_size()

	var margin = 30.0
	var bottom = 40.0

	var y = screen.y - bottom - button_size.y

	touchscreen.left_button.position = Vector2(margin, y)

	touchscreen.right_button.position = Vector2(
		screen.x - margin - button_size.x,
		y
	)

func update_score(score) -> void:
	Globals.score += 1
	_scoreboard.text = "%d" % Globals.score

func dice_spawn() -> void:
	var new_dice = dice_scene.instantiate()
	add_child(new_dice)

	new_dice.get_node("Dice_Body/VisibleOnScreenNotifier").screen_exited.connect(_not_visible_on_screen)
	new_dice.get_node("Dice_Body").body_entered.connect(_on_body_entered.bind(new_dice))

func _not_visible_on_screen() -> void:
	game_over.play()
	get_tree().paused = true
	gameover_scene.get_node("CanvasLayer").show()

func _on_body_entered(body: Node2D, dice_instance):
	if body == fox.fox_body:
		eat_sound.play()
		dice_instance.queue_free()
		update_score(Globals.score)

func _on_button_pressed() -> void:
	get_tree().paused = false
	Globals.score = 0
	get_tree().reload_current_scene()
	gameover_scene.get_node("CanvasLayer").hide()
