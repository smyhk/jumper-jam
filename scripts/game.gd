extends Node2D

@onready var ground_sprite: Sprite2D = $GroundSprite
@onready var level_generator: LevelGenerator = $LevelGenerator

var player: Player = null
var player_spawn_pos: Vector2
var player_scene = preload("res://scenes/player.tscn")

var camera = null
var camera_scene = preload("res://scenes/game_camera.tscn")


func _ready() -> void:
	var viewport_size = get_viewport_rect().size
	
	# Calculate player spawn position
	var player_spawn_pos_y_offset = 135
	player_spawn_pos.x = viewport_size.x / 2.0
	player_spawn_pos.y = viewport_size.y - player_spawn_pos_y_offset
	
	# Set ground sprite
	ground_sprite.global_position.x = viewport_size.x / 2
	ground_sprite.global_position.y = viewport_size.y
	
	new_game()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()


func new_game() -> void:
	player = player_scene.instantiate()
	player.global_position = player_spawn_pos
	add_child(player)
	
	camera = camera_scene.instantiate()
	camera.setup_camera(player)
	add_child(camera)
	
	# Generate ground and first level of platforms
	if player:
		level_generator.init(player)
