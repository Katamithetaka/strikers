extends Area3D


var strike_direction: Vector3 = Vector3(0,0,0);
var strike_duration_ms = 300;
var strike_cooldown_ms = 1000;
var last_strike_time: int = 0;
var strike_strength: int = 140;


func can_strike():
	return last_strike_time == 0 || last_strike_time + strike_cooldown_ms <= Time.get_ticks_msec(); 

func strike(direction: Vector3):
	if can_strike():
		$CollisionShape3D.disabled = false
		strike_direction = direction;
		last_strike_time = Time.get_ticks_msec();
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if last_strike_time && Time.get_ticks_msec() >= last_strike_time + strike_duration_ms:
		$CollisionShape3D.disabled = true
		
	pass


func _on_body_entered(body: Core) -> void:
	var old_velocity = body.linear_velocity;
	var final_strength = strike_strength;
	if body.linear_velocity.length_squared() != 0 && abs(strike_direction.angle_to(old_velocity)) < deg_to_rad(body.MAX_ANGLE_ADD):
		final_strength = strike_strength * body.VELOCITY_DAMPENING + body.linear_velocity.length()
	body.linear_velocity = 100000 * min(final_strength, body.CORE_MAX_VELOCITY) * strike_direction;
			
	body.play_sound();
	$CollisionShape3D.disabled = true;
	
	pass # Replace with function body.
