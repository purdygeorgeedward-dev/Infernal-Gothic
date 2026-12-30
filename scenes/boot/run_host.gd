extends Node3D

@onready var player: CharacterBody3D = $Player
@onready var camera: Camera3D = $CameraRig/Camera3D
var ticks := 0

func _ready() -> void:
	# Temporary collision test grid. No production assets.
	var grid := GridMap.new()
	grid.mesh_library = MeshLibrary.new()
	grid.cell_size = Vector3(4,1,4)
	for i in 2:
		var tile := PlaneMesh.new()
		tile.size = Vector2(4,4)
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color("333840") if i else Color("292d33")
		tile.material = mat
		grid.mesh_library.create_item(i)
		grid.mesh_library.set_item_mesh(i,tile)
	grid.cell_center_y = false
	for x in range(-10,10):
		for z in range(-10,10):
			grid.set_cell_item(Vector3i(x,0,z), (x+z)&1)
	add_child(grid)
	get_viewport().size_changed.connect(frame)
	frame()

func frame() -> void:
	var size := get_viewport().get_visible_rect().size
	camera.keep_aspect = Camera3D.KEEP_WIDTH if size.x < size.y else Camera3D.KEEP_HEIGHT

func _physics_process(delta: float) -> void:
	var input: Vector2 = $InputRouter.intent
	var right := camera.global_basis.x
	var down := camera.global_basis.z.slide(Vector3.UP).normalized()
	var move := (right * input.x + down * input.y) * 6.0
	player.velocity = Vector3(move.x, player.velocity.y - 18.0 * delta, move.z)
	player.move_and_slide()
	player.position.x = clampf(player.position.x,-39,39)
	player.position.z = clampf(player.position.z,-39,39)
	$CameraRig.position = player.position
	ticks += 1
	var seconds := ticks / Engine.physics_ticks_per_second
	$HUD/Clock.text = "%02d:%02d" % [seconds / 60, seconds % 60]
