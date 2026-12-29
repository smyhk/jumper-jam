extends Node2D

@onready var player: Player = $Player
@onready var level_generator: LevelGenerator = $LevelGenerator

var camera = null
var camera_scene = preload("res://scenes/game_camera.tscn")


func _ready() -> void:
	camera = camera_scene.instantiate()
	camera.setup_camera($Player)
	add_child(camera)
	
	# Generate ground and first level of platforms
	level_generator.init()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
	
	if player:
		level_generator.execute(player)
