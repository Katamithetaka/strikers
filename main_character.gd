extends CharacterBody3D


const SPEED = 60
const JUMP_VELOCITY = 4.5
var direction;
var target = Vector3(0,0,0);
var mouse_target = Vector3(0,0,0);



func _input(event):
	# Use is_action_pressed to only accept single taps as input instead of mouse drags.
	if event is InputEventMouseButton && event.pressed:
		if event.button_index == 2:
			# this part works fine
			print("right click");
			target = $"../Camera3D".current_mouse_position;
		if event.button_index == 1:
			var world_target = $"../Camera3D".current_mouse_position
			var dir = (world_target - position);
			dir.y = 0;
			$StrikeHitbox.strike(dir.normalized());

func _process(delta: float) -> void: 
	var world_target = $"../Camera3D".current_mouse_position
	$"DirectionToCursor".target_position = world_target - position
	

func _physics_process(delta: float) -> void:
	target.y = position.y;
	velocity = position.direction_to(target) * SPEED
	# look_at(target)
	if position.distance_to(target) > 30:
		move_and_slide()

	move_and_slide()
