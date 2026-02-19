extends Node3D

#region variables
##stores grid tile parameter values tied to grid coordinates
var grid_array: Array
#region signals
##emits once after the grid_array has been fully initialized
signal  grid_initialized
#endregion
#region exports
##when grid_lines is true, red grid is displayed around each grid cell
@export var grid_lines: bool
##when grid_text is true, a text is displayed in each grid cell containing[br]
##the cells adres and each grid parameter value of that cell
@export var grid_text: bool
##determines the amount of grid cells in the x coordinate
@export var grid_length: int
##determines the amount of grid cells in the y coordinate
@export var grid_width: int
##determines the grid cell size in the x coordinate
##[br][br]
##in the future will get replaced with automatic grid tile size detection
@export var grid_cell_length: float
##determines the grid cell size in the y coordinate
##[br][br]
##in the future will get replaced with automatic grid tile size detection
@export var grid_cell_width: float
#endregion
#region enums
enum grid_parameter_enum {tile_type, height, can_be_building_origin}
##stores all possible permutations of each tile type [br][br]single letters in the tiles name corespond
## to specific world directions in which the walls on the tile are placed[br](n - North, s - South, e - East, 
##w - West)
enum tile_type_enum {empty, single_wall_w, single_wall_n, single_wall_e, single_wall_s, diagonal_wall_sw_ne,\
diagonal_wall_nw_se, double_wall_we, double_wall_ns, triple_wall_wne, triple_wall_nes, triple_wall_esw,\
triple_wall_swn}
enum tile_height_enum {up_full_floor, up_half_floor, base_floor, down_half_floor, down_full_floor}
#endregion
#endregion

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	initialize_array (grid_length, grid_width)
	get_grid_parameter (0, 0, grid_parameter_enum.tile_type, true)
	set_grid_parameter (0, 0, grid_parameter_enum.tile_type, tile_type_enum.single_wall_w)
	get_grid_parameter (0, 0, grid_parameter_enum.tile_type, true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	draw_debug_grid()

##initializes grid_array of size x (length) and y (width) with default values (0)
func initialize_array (grid_length: int, grid_width: int):
	for x in grid_length:
		grid_array.append([])
		for y in grid_width:
			grid_array[x].append([])
			for parameter in grid_parameter_enum:
				match grid_parameter_enum.get(parameter):
					grid_parameter_enum.tile_type:
						grid_array[x][y].append (tile_type_enum.empty)
					grid_parameter_enum.height:
						grid_array[x][y].append (tile_height_enum.base_floor)
	emit_signal ("grid_initialized")

##draws debug lines in order to visualize each grid cell and also text in the middle of each grid cell
##[br][br]this function should be called in _process or _physics_process
func draw_debug_grid ():
	if grid_lines == true:
		for y in (grid_width + 1):
			DebugDraw3D.draw_line (Vector3(0, 0, (y * grid_cell_width)), Vector3((grid_array.size()\
			* grid_cell_length), 0, (y * grid_cell_width)), Color(1, 0, 0, 1))
		for x in (grid_length + 1):
			DebugDraw3D.draw_line (Vector3((x * grid_cell_length), 0, 0), Vector3((x * grid_cell_length),\
			0, (grid_array[0].size() * grid_cell_width)), Color(1, 0, 0, 1))
	if grid_text == true:
		for x in grid_length:
			for y in grid_width:
				var grid_cell_parameters_text = ""
				for param in grid_parameter_enum:
					grid_cell_parameters_text += str(get_grid_parameter(x, y,\
					grid_parameter_enum.get (param))) + "\n"
				DebugDraw3D.draw_text (Vector3((x * grid_cell_length) + (0.5 * grid_cell_length),\
				0.1, (y * grid_cell_width) + (0.5 * grid_cell_width)), "x - "+str(x) + " y - "\
				+ str(y)+"\n"+grid_cell_parameters_text, 16, Color.WHITE)

##returns a Vector3 of a grid cell position based on grid_array x and y coordinates
func get_grid_coordinates (grid_x: int, grid_y: int):
	return Vector3 ((grid_x * grid_cell_length) + (0.5 * grid_cell_length),\
	(grid_y * grid_cell_width) + (0.5 * grid_cell_width), 0)

##return an enums value of the selected grid cells parameter
func get_grid_parameter (grid_x: int, grid_y: int, parameter: grid_parameter_enum, print: bool = false):
	match parameter:
		grid_parameter_enum.tile_type:
			if print == true:
				print (tile_type_enum.keys() [grid_array [grid_x] [grid_y] [parameter]])
			return tile_type_enum.keys() [grid_array [grid_x] [grid_y] [parameter]]
		grid_parameter_enum.height:
			if print == true:
				print (tile_height_enum.keys() [grid_array [grid_x] [grid_y] [parameter]])
			return tile_height_enum.keys() [grid_array [grid_x] [grid_y] [parameter]]

##sets the value of a specific grid cells parameter to the value (should only be an enums value)
func set_grid_parameter (grid_x: int, grid_y: int, parameter: grid_parameter_enum, value):
	grid_array [grid_x] [grid_y] [parameter] = value
