extends Node3D

@export var hex_grid_2D : NodePath
@export var elevation_height : float = 1

var pathLocation : String = ""

func _ready():
	var map2d = get_node(hex_grid_2D) as TileMapLayer
	spawn_tiles(map2d)

#----------------------------------#
#          CORE FUNCTIONS          #
#----------------------------------#

func spawn_tiles(map2d: TileMapLayer):
	# Read 2D tiles loop
	var used_cells = map2d.get_used_cells()
	for cell in used_cells:
		var tile_id = map2d.get_cell(cell)
		if tile_id == -1:
			continue
		
		var tile_name = map2d.tile_set.tile_get_name(tile_id)
		var race_name = "Human"  # TEMP RACE LOGIC
		var tile_level = 1  # TEMP LEVEL LOGIC
		
		var scene = tileGetter(tile_name, race_name, tile_level) # Scene loader
		if not scene:
			push_warning("No scene found for “%s”" % tile_name)  # Push warning; Missing Scene
			continue
		
		var instance = scene.instantiate() # New instance
		var world2d = map2d.map_to_world(cell)
		world2d += map2d.cell_size * 0.5
		
		instance.translation = Vector3( # world2d.x = X, elevation_height = Y, world2d.z = Z
			world2d.x,
			elevation_height,
			world2d.y
		)
		
		add_child(instance) # Add instance under this node

#-------------------------------------#
#           OTHER FUNCTIONS           #
#-------------------------------------#

func tileGetter(tile, race, level): # Gets the tiles using functions; More modular
	if tile == "Castle":
		pathLocation = "res://Scenes/Tiles3D/Castle/"+str(tileGetter_race(race, level))
	return load(str(pathLocation))

func tileGetter_race(race, level):
	if race == "misc":
		return "misc/"+tileGetter_level(level)
	elif race == "Human":
		return "Human/"+tileGetter_level(level)
	elif race == "Dwarven":
		return "Dwarven/"+tileGetter_level(level)
	elif race == "Elven":
		return "Elven/"+tileGetter_level(level)

func tileGetter_level(level):
	if level == 1:
		return "1.tscn"
	elif level == 2:
		return "2.tscn"
	elif level == 3:
		return "3.tscn"
