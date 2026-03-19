extends CharacterBody3D


const SPEED = 5
const JUMP_VELOCITY = 4.5
var direction;
var target = Vector3(0,0,0);

func _input(event):
	# Use is_action_pressed to only accept single taps as input instead of mouse drags.
	if event is InputEventMouseButton:
		print("Mouse Click/Unclick at: ", event.position)
		target = $"../Camera3D".current_mouse_position;
		
	




func _physics_process(delta: float) -> void:
	target.y = position.y;
	velocity = position.direction_to(target) * SPEED
	# look_at(target)
	if position.distance_to(target) > 10:
		move_and_slide()

	move_and_slide()
