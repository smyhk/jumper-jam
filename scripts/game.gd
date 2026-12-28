extends Node2D

var camera = null
var camera_scene = preload("res://scenes/game_camera.tscn")

func _ready() -> void:
	camera = camera_scene.instantiate()
	camera.setup_camera($Player)
	add_child(camera)


func _process(_delta: float) -> void:
	pass
