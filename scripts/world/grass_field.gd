extends MultiMeshInstance3D
## Builds thousands of small, real 3D grass tufts using one instanced mesh.
## This is intentionally a quiet environment test: no buildings or characters yet.

@export_range(500, 16000, 100) var instance_count: int = 7200
@export_range(40.0, 300.0, 5.0) var field_size: float = 220.0
@export var random_seed: int = 20261128

func _ready() -> void:
	_build_grass()


func _build_grass() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = random_seed

	var tuft_mesh := _create_tuft_mesh()
	var multimesh_resource := MultiMesh.new()
	multimesh_resource.transform_format = MultiMesh.TRANSFORM_3D
	multimesh_resource.use_colors = true
	multimesh_resource.mesh = tuft_mesh
	multimesh_resource.instance_count = instance_count

	for index in range(instance_count):
		var x := rng.randf_range(-field_size * 0.5, field_size * 0.5)
		var z := rng.randf_range(-field_size * 0.5, field_size * 0.5)
		var height := rng.randf_range(0.72, 1.42)
		var width := rng.randf_range(0.75, 1.25)
		var spin := rng.randf_range(0.0, TAU)

		var basis := Basis(Vector3.UP, spin)
		basis = basis.scaled(Vector3(width, height, width))
		var grass_transform := Transform3D(basis, Vector3(x, 0.0, z))
		multimesh_resource.set_instance_transform(index, grass_transform)

		# Subtle natural variation between fresh and darker blades.
		var green := Color.from_hsv(
			rng.randf_range(0.245, 0.305),
			rng.randf_range(0.42, 0.66),
			rng.randf_range(0.62, 0.88)
		)
		multimesh_resource.set_instance_color(index, green)

	var grass_bounds := AABB(
		Vector3(-field_size * 0.5 - 2.0, -0.2, -field_size * 0.5 - 2.0),
		Vector3(field_size + 4.0, 3.0, field_size + 4.0)
	)
	multimesh_resource.custom_aabb = grass_bounds
	multimesh = multimesh_resource
	custom_aabb = grass_bounds

	var grass_material := StandardMaterial3D.new()
	grass_material.vertex_color_use_as_albedo = true
	grass_material.albedo_color = Color.WHITE
	grass_material.roughness = 1.0
	grass_material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material_override = grass_material


func _create_tuft_mesh() -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)

	# Four thin, curved blades form one recognizable grass tuft.
	for blade_index in range(4):
		var angle := TAU * float(blade_index) / 4.0 + 0.18
		var forward := Vector3(sin(angle), 0.0, cos(angle))
		var side := Vector3(forward.z, 0.0, -forward.x)

		var base_left := -side * 0.045
		var base_right := side * 0.045

		var middle_center := forward * 0.045 + Vector3.UP * 0.38
		var middle_left := middle_center - side * 0.026
		var middle_right := middle_center + side * 0.026

		var tip := forward * 0.15 + Vector3.UP * 0.92

		_add_triangle(surface, base_left, middle_left, base_right)
		_add_triangle(surface, base_right, middle_left, middle_right)
		_add_triangle(surface, middle_left, tip, middle_right)

	surface.generate_normals()
	return surface.commit()


func _add_triangle(surface: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	surface.set_color(Color.WHITE)
	surface.add_vertex(a)
	surface.set_color(Color.WHITE)
	surface.add_vertex(b)
	surface.set_color(Color.WHITE)
	surface.add_vertex(c)
