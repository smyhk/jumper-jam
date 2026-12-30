extends Camera2D

@onready var destoyer: Area2D = $Destroyer
@onready var destoyer_shape: CollisionShape2D = $Destroyer/CollisionShape2D

var player: Player
var viewport_size

func _ready() -> void:
	viewport_size = get_viewport_rect().size
	
	# Center camera on X axis of viewport
	global_position.x = viewport_size.x / 2
	
	# Set camer view limits
	limit_bottom = viewport_size.y
	limit_left = 0
	limit_right = viewport_size.x
	
	destoyer.position.y = viewport_size.y
	
	var rect_shape = RectangleShape2D.new()
	var rect_shape_size: Vector2 = Vector2(viewport_size.x, 200)
	rect_shape.set_size(rect_shape_size)
	
	destoyer_shape.shape = rect_shape


func _process(_delta: float) -> void:
	if player:
		var limit_distance: float = 420.0
		if limit_bottom > player.global_position.y + limit_distance:
			limit_bottom = int(player.global_position.y + limit_distance)
	
	var overlapping_areas = destoyer.get_overlapping_areas()
	if overlapping_areas.size() > 0:
		for area in overlapping_areas:
			if area is Platform:
				area.queue_free()


func _physics_process(_delta: float) -> void:
	if player:
		global_position.y = player.global_position.y


func setup_camera(_player: Player) -> void:
	if _player:
		player = _player
