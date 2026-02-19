extends Node3D

#region variables
var chosen_tile
var dropPlane  = Plane(Vector3(0, 0, 1), 0)
var position3D
#region references
@onready var grid_array_node = $GridArrayNode
@onready var camera_movement_node = $CameraMovementNode3D
var grid_cell_collider = preload ("res://scenes/grid_cell_collider_node.tscn")
#endregion
#endregion

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position3D != null:
		if position3D.x >= 0 and position3D.x <= (grid_array_node.grid_cell_length *\
		grid_array_node.grid_cell_length) and position3D.y >= 0 and position3D.y <=\
		(grid_array_node.grid_cell_width * grid_array_node.grid_cell_width):
			print (position3D)

func _physics_process(delta: float) -> void:
	position3D = dropPlane.intersects_ray (camera_movement_node.camera_node.project_ray_origin\
	(camera_movement_node.camera_node.get_viewport().get_mouse_position()),\
	camera_movement_node.camera_node.project_ray_normal(camera_movement_node.camera_node.get_viewport()\
	.get_mouse_position()))
	#if position3D.x >= 0 and position3D.x <= (grid_array_node.grid_cell_length *\
	#grid_array_node.grid_cell_length) and position3D.y >= 0 and position3D.y <=\
	#(grid_array_node.grid_cell_width * grid_array_node.grid_cell_width):
		#if chosen_tile != null:
			#chosen_tile.position = Vector3 (floor (position3D.x), 0, floor(position3D.y))
