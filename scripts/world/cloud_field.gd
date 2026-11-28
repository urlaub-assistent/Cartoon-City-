extends Node3D
## Creates a small number of rounded 3D cloud clusters and lets them drift slowly.

@export_range(1, 12, 1) var cloud_count: int = 5
@export var drift_speed: float = 0.65
@export var travel_width: float = 150.0

var _clouds: Array[Dictionary] = []


func _ready() -> void:
	_build_clouds()


func _process(delta: float) -> void:
	for cloud_data in _clouds:
		var cloud: Node3D = cloud_data["node"]
		cloud.position.x += drift_speed * float(cloud_data["direction"]) * delta

		if cloud.position.x > travel_width:
			cloud.position.x = -travel_width
		elif cloud.position.x < -travel_width:
			cloud.position.x = travel_width


func _build_clouds() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 481516

	var cloud_material := StandardMaterial3D.new()
	cloud_material.albedo_color = Color(0.98, 0.99, 1.0, 1.0)
	cloud_material.roughness = 1.0

	for index in range(cloud_count):
		var cloud := Node3D.new()
		cloud.name = "Cloud_%02d" % index
		cloud.position = Vector3(
			rng.randf_range(-travel_width, travel_width),
			rng.randf_range(28.0, 45.0),
			rng.randf_range(-170.0, -85.0)
		)
		add_child(cloud)

		var scale_factor := rng.randf_range(0.82, 1.22)
		cloud.scale = Vector3.ONE * scale_factor
		_add_cloud_puffs(cloud, cloud_material)

		_clouds.append({
			"node": cloud,
			"direction": 1 if index % 2 == 0 else -1
		})


func _add_cloud_puffs(parent: Node3D, material: Material) -> void:
	var puff_data: Array[Dictionary] = [
		{"position": Vector3(-2.2, 0.0, 0.0), "scale": Vector3(2.4, 1.0, 1.15)},
		{"position": Vector3(-0.7, 0.72, 0.0), "scale": Vector3(2.7, 1.45, 1.35)},
		{"position": Vector3(1.35, 0.38, 0.0), "scale": Vector3(2.6, 1.25, 1.25)},
		{"position": Vector3(2.9, 0.0, 0.05), "scale": Vector3(1.9, 0.85, 1.0)}
	]

	for puff in puff_data:
		var mesh_instance := MeshInstance3D.new()
		var sphere := SphereMesh.new()
		sphere.radius = 1.0
		sphere.height = 2.0
		sphere.radial_segments = 18
		sphere.rings = 12
		mesh_instance.mesh = sphere
		mesh_instance.material_override = material
		mesh_instance.position = puff["position"]
		mesh_instance.scale = puff["scale"]
		parent.add_child(mesh_instance)
