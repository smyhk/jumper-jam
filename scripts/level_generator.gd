class_name LevelGenerator extends Node2D

#@onready var player: Player = $Player
@onready var platform_parent: Node2D = $PlatformParent

var platform_scene = preload("res://scenes/platform.tscn")

var player: Player = null

#region /// Level generation variables
var viewport_size
var start_platform_y
var level_size: int = 50
var y_distane_between_platforms: float = 100.0
var generated_platform_count: int = 0
#endregion


func _ready() -> void:
	# Generate ground and first level of platforms
	viewport_size = get_viewport_rect().size
	start_platform_y = viewport_size.y - (y_distane_between_platforms * 2)
	generate_level(start_platform_y, true)
	

func init(_player: Player) -> void:
	if _player:
		player = _player
	

func _process(_delta: float) -> void:
	if player:
		var player_y = player.global_position.y
		var end_of_level_pos = start_platform_y - (generated_platform_count * y_distane_between_platforms)
		var threshold = end_of_level_pos + (y_distane_between_platforms * 6)
		if player_y <= threshold:
			generate_level(end_of_level_pos, false)


func create_platform(location: Vector2) -> Platform:
	var platform = platform_scene.instantiate()
	platform.global_position = location
	platform_parent.add_child(platform)
	
	return platform


func generate_level(start_y: float, generate_ground: bool) -> void:
	var platform_width: float = 136
	
	# Generate ground layer platforms
	if generate_ground:
		var ground_layer_y_offset = 62
		var ground_platform_count = (viewport_size.x / platform_width) + 1
		
		for i in range(ground_platform_count):
			var ground_location = Vector2(i * platform_width, viewport_size.y - ground_layer_y_offset)
			create_platform(ground_location)
	
	# Generate the rest of the level platforms
	for i in range(level_size):
		var max_x_position: float = viewport_size.x - platform_width
		var random_x: float = randf_range(0.0, max_x_position)
		
		var location: Vector2
		location.x = random_x
		location.y = start_y - (y_distane_between_platforms * i)
		
		create_platform(location)
		generated_platform_count += 1
