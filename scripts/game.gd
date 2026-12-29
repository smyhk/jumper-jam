extends Node2D

@onready var platform_parent: Node2D = $PlatformParent

var camera = null
var platform_scene = preload("res://scenes/platform.tscn")
var camera_scene = preload("res://scenes/game_camera.tscn")

func _ready() -> void:
	camera = camera_scene.instantiate()
	camera.setup_camera($Player)
	add_child(camera)
	
	create_platform(Vector2(100, 300))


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
