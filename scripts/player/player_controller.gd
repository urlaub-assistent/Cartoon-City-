extends CharacterBody3D
## Third-person movement controller, ready for the character scene in a later milestone.

@export var move_speed: float = 6.0
@export var acceleration: float = 22.0
@export var jump_velocity: float = 4.8
@export var rotation_speed: float = 10.0

@onready var visual_root: Node3D = get_node_or_null("VisualRoot") as Node3D
@onready var camera: Camera3D = get_node_or_null("CameraPivot/Camera3D") as Camera3D

var _gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= _gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	var input_vector := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)

	var move_direction := Vector3.ZERO
	if camera != null:
		var forward := -camera.global_transform.basis.z
		forward.y = 0.0
		forward = forward.normalized()

		var right := camera.global_transform.basis.x
		right.y = 0.0
		right = right.normalized()

		move_direction = (right * input_vector.x + forward * -input_vector.y).normalized()
	else:
		move_direction = Vector3(input_vector.x, 0.0, input_vector.y).normalized()

	velocity.x = move_toward(velocity.x, move_direction.x * move_speed, acceleration * delta)
	velocity.z = move_toward(velocity.z, move_direction.z * move_speed, acceleration * delta)

	if visual_root != null and move_direction.length_squared() > 0.001:
		var target_angle := atan2(move_direction.x, move_direction.z)
		visual_root.rotation.y = lerp_angle(
			visual_root.rotation.y,
			target_angle,
			1.0 - exp(-rotation_speed * delta)
		)

	move_and_slide()
