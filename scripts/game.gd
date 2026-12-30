extends Node2D

@onready var ground_sprite: Sprite2D = $GroundSprite
@onready var level_generator: LevelGenerator = $LevelGenerator
@onready var parallax_back: Parallax2D = $ParallaxBackground/ParallaxBack
@onready var parallax_front: Parallax2D = $ParallaxBackground/ParallaxFront
@onready var parallax_middle: Parallax2D = $ParallaxBackground/ParallaxMiddle

var viewport_size: Vector2
var parallax_children = [Parallax2D]

var player: Player = null
var player_spawn_pos: Vector2
var player_scene = preload("res://scenes/player.tscn")

var camera = null
var camera_scene = preload("res://scenes/game_camera.tscn")


func _ready() -> void:
	viewport_size = get_viewport_rect().size
	# Calculate player spawn position
	var player_spawn_pos_y_offset = 135
	player_spawn_pos.x = viewport_size.x / 2.0
	player_spawn_pos.y = viewport_size.y - player_spawn_pos_y_offset
	
	# Set ground sprite
	ground_sprite.global_position.x = viewport_size.x / 2
	ground_sprite.global_position.y = viewport_size.y
	
	parallax_children = $ParallaxBackground.get_children()
	for child in parallax_children:
		if child is Parallax2D:
			config_parallax_layer(child)
	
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


func get_parallax_sprite_scale(parallax_sprite: Sprite2D) -> Vector2:
	var parallax_texture = parallax_sprite.get_texture()
	var parallax_texture_width = parallax_texture.get_width()
	
	var para_scale = viewport_size.x / parallax_texture_width
	var result = Vector2(para_scale, para_scale)
	return result
	

func config_parallax_layer(parallax_layer: Parallax2D) -> void:
	var parallax_sprite = parallax_layer.find_child("Sprite2D")
	if parallax_sprite != null:
		parallax_sprite.scale = get_parallax_sprite_scale(parallax_sprite)
		
		var rs = parallax_sprite.scale.y * parallax_sprite.get_texture().get_height()
		parallax_layer.repeat_size.y = rs
