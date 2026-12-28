class_name Player extends CharacterBody2D

var viewport_size
var speed: float = 300.0
var gravity: float = 15.0
var jump_velocity: float = -800.0
var max_fall_velocity: float = 1000.0
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	viewport_size = get_viewport_rect().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if velocity.y > 0:
		if animation_player.current_animation != "fall":
			animation_player.play("fall")
	elif velocity.y < 0:
		if animation_player.current_animation != "jump":
			animation_player.play("jump")


func _physics_process(_delta: float) -> void:
	# Apply gravity to player object
	velocity.y += gravity
	if velocity.y >= max_fall_velocity:
		velocity.y = max_fall_velocity
	
	var direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	move_and_slide()
	
	# Player has reached the right side of the screen
	var margin = 20
	if global_position.x > (viewport_size.x + margin):
		global_position.x = -margin
	
	# Player has reached the left side of the screen
	if global_position.x < (0 - margin):
		global_position.x = viewport_size.x + margin


func jump() -> void:
	velocity.y = jump_velocity
