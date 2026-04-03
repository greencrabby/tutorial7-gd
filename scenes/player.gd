extends CharacterBody3D

@export var max_speed: float = 10.0
@export var walk_speed: float = 5.0
@export var crouch_speed: float = 3.0

@export var acceleration: float = 20.0
@export var air_acceleration: float = 8.0
@export var friction: float = 6.0

@export var gravity: float = 9.8
@export var jump_power: float = 5.0

@export var mouse_sensitivity: float = 0.3

@export var crouch_height: float = 1.0
@export var stand_height: float = 1.8
@export var crouch_lerp_speed: float = 10.0

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D
@onready var collision: CollisionShape3D = $CollisionShape3D

var camera_x_rotation: float = 0.0
var is_crouching: bool = false

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		head.rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))
		
		var x_delta = event.relative.y * mouse_sensitivity
		camera_x_rotation = clamp(camera_x_rotation + x_delta, -90.0, 90.0)
		camera.rotation_degrees.x = -camera_x_rotation

func _physics_process(delta):
	var acc_dir = Vector3.ZERO

	if Input.is_action_pressed("movement_forward"):
		acc_dir -= head.basis.z
	if Input.is_action_pressed("movement_backward"):
		acc_dir += head.basis.z
	if Input.is_action_pressed("movement_left"):
		acc_dir -= head.basis.x
	if Input.is_action_pressed("movement_right"):
		acc_dir += head.basis.x

	acc_dir = acc_dir.normalized()

	var speed = max_speed

	if Input.is_action_pressed("walk"):
		speed = walk_speed

	if Input.is_action_pressed("crouch"):
		is_crouching = true
		speed = crouch_speed
	else:
		is_crouching = false

	var target_height = crouch_height if is_crouching else stand_height
	var shape = collision.shape
	if shape is CapsuleShape3D:
		shape.height = lerp(shape.height, target_height, crouch_lerp_speed * delta)

	if is_on_floor():
		apply_friction(delta)
		accelerate(acc_dir, speed, acceleration, delta)

		if Input.is_action_pressed("jump"):
			velocity.y = jump_power
	else:
		accelerate(acc_dir, speed, air_acceleration, delta)
		velocity.y -= gravity * delta

	move_and_slide()

func apply_friction(delta):
	var speed = velocity.length()
	if speed < 0.1:
		return

	var drop = speed * friction * delta
	var new_speed = max(speed - drop, 0.0)
	velocity *= new_speed / speed

func accelerate(acc_dir, acc_speed, accel, delta):
	var current_speed = velocity.dot(acc_dir)
	var add_speed = acc_speed - current_speed

	if add_speed <= 0:
		return

	var accel_speed = accel * delta * acc_speed
	if accel_speed > add_speed:
		accel_speed = add_speed

	velocity += accel_speed * acc_dir
