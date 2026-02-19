extends Node3D

#region variables
var current_camera_direction = camera_rotation_enum.forward
#region exports
@export var camera_height: float
@export var camera_shift: float
@export var camera_speed: float
@export var camera_angle_z: float
#endregion
#region enums
enum camera_rotation_enum {forward, backward, left, right}
#endregion
#region references
@onready var camera_node = $Camera3D
#endregion
#endregion

func _ready() -> void:
	camera_node.position.y += camera_height
	camera_node.position.x += camera_shift
	camera_node.rotate_x (camera_angle_z)

func _physics_process(delta):
	if Input.is_action_pressed ("camera_move_forwards"):
		move_in_reference_to_camera (camera_rotation_enum.right, camera_rotation_enum.left,\
		camera_rotation_enum.backward, camera_rotation_enum.forward, camera_speed, delta)
	if Input.is_action_pressed ("camera_move_backwards"):
		move_in_reference_to_camera (camera_rotation_enum.left, camera_rotation_enum.right,\
		camera_rotation_enum.forward, camera_rotation_enum.backward, camera_speed, delta)
	if Input.is_action_pressed ("camera_move_left"):
		move_in_reference_to_camera (camera_rotation_enum.backward, camera_rotation_enum.forward,\
		camera_rotation_enum.left, camera_rotation_enum.right, camera_speed, delta)
	if Input.is_action_pressed ("camera_move_right"):
		move_in_reference_to_camera (camera_rotation_enum.forward, camera_rotation_enum.backward,\
		camera_rotation_enum.right, camera_rotation_enum.left, camera_speed, delta)
	if Input.is_action_just_pressed ("camera_rotate_left"):
		rotate_camera (90)
	if Input.is_action_just_pressed ("camera_rotate_right"):
		rotate_camera (-90)

func move_in_reference_to_camera (plus_x: camera_rotation_enum, minus_x: camera_rotation_enum\
, plus_z: camera_rotation_enum, minus_z: camera_rotation_enum, camera_speed: float, delta: float):
	match current_camera_direction:
		plus_x:
			position.x += camera_speed * delta
		minus_x:
			position.x -= camera_speed * delta
		plus_z:
			position.z += camera_speed * delta
		minus_z:
			position.z -= camera_speed * delta

func rotate_camera (rotate_by_deg: float):
	rotate_y (deg_to_rad(rotate_by_deg))
	if rotate_by_deg > 0:
		match current_camera_direction:
			camera_rotation_enum.forward:
				current_camera_direction = camera_rotation_enum.left
			camera_rotation_enum.backward:
				current_camera_direction = camera_rotation_enum.right
			camera_rotation_enum.left:
				current_camera_direction = camera_rotation_enum.backward
			camera_rotation_enum.right:
				current_camera_direction = camera_rotation_enum.forward
	if rotate_by_deg < 0:
		match current_camera_direction:
			camera_rotation_enum.forward:
				current_camera_direction = camera_rotation_enum.right
			camera_rotation_enum.backward:
				current_camera_direction = camera_rotation_enum.left
			camera_rotation_enum.left:
				current_camera_direction = camera_rotation_enum.forward
			camera_rotation_enum.right:
				current_camera_direction = camera_rotation_enum.backward
