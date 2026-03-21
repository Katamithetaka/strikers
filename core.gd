class_name Core
extends RigidBody3D;

var CORE_MAX_VELOCITY = 400;
var MAX_ANGLE_ADD = 30;
var VELOCITY_DAMPENING = 0.5;

func play_sound():
	$"../AudioStreamPlayer".pitch_scale = clamp(linear_velocity.length_squared() / (CORE_MAX_VELOCITY * CORE_MAX_VELOCITY), 1, 5) * 8;
	$"../AudioStreamPlayer".play()

func _on_body_entered(body: Node) -> void:
	if body != $"../Ground":
		self.play_sound()	

	pass # Replace with function body.
