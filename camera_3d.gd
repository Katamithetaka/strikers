extends Camera3D

var current_mouse_position;
var ray: RayCast3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ray = $"../Ray"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var mousePos=get_viewport().get_mouse_position()
	var from=project_ray_origin(mousePos)
	var to =  project_ray_normal(mousePos) * 1000;
	ray.position = from;
	ray.target_position = Vector3(to.x, to.y, to.z);
	if ray.is_colliding():
		current_mouse_position = ray.get_collision_point()
		current_mouse_position.y = 0;
		
