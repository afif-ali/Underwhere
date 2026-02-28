extends CharacterBody3D


const SPEED = 400
const JUMP_VELOCITY = 800
const GRAVITY = 30
const SMOOTH = 1
const ROTATION_SPEED = TAU * 2

var theta


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
		$AnimationTree.set("parameters/falling?/blend_amount", lerp($AnimationTree.get("parameters/falling?/blend_amount"), 1.0, 0.2))
	else:
		$AnimationTree.set("parameters/falling?/blend_amount", lerp($AnimationTree.get("parameters/falling?/blend_amount"), 0.0, 0.2))
		

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY * delta

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction:
		# Move velocity
		velocity.x = move_toward(velocity.x, direction.x * SPEED * delta, SMOOTH)
		velocity.z = move_toward(velocity.z, direction.z * SPEED * delta, SMOOTH)

		var target_angle = atan2(direction.x, direction.z)
		var current_angle = $Rig_Medium_MovementBasic.rotation.y
		$Rig_Medium_MovementBasic.rotation.y = lerp_angle(current_angle, target_angle, 0.15)
		
		$AnimationTree.set("parameters/walking?/blend_amount", lerp($AnimationTree.get("parameters/walking?/blend_amount"), 1.0, 0.2))
	else:
		velocity.x = move_toward(velocity.x, 0.0, SMOOTH)
		velocity.z = move_toward(velocity.z, 0.0, SMOOTH)
		$AnimationTree.set("parameters/walking?/blend_amount", lerp($AnimationTree.get("parameters/walking?/blend_amount"), 0.0, 0.2))

	move_and_slide()
