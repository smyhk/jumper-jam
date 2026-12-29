extends Node2D

@onready var platform_parent: Node2D = $PlatformParent

var camera = null
var platform_scene = preload("res://scenes/platform.tscn")
var camera_scene = preload("res://scenes/game_camera.tscn")


func _ready() -> void:
	camera = camera_scene.instantiate()
	camera.setup_camera($Player)
	add_child(camera)
	
	# Generate ground layer platforms
	var ground_layer_y_offset = 62
	var platform_width: float = 136
	var viewport_size = get_viewport_rect().size
	var ground_platform_count = (viewport_size.x / platform_width) + 1
	
	for i in range(ground_platform_count):
		var ground_location = Vector2(i * platform_width, viewport_size.y - ground_layer_y_offset)
		create_platform(ground_location)


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()


func create_platform(location: Vector2) -> Platform:
	var platform = platform_scene.instantiate()
	platform.global_position = location
	platform_parent.add_child(platform)
	
	return platform
