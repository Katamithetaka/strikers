extends MeshInstance3D


func _input(event):
	# Use is_action_pressed to only accept single taps as input instead of mouse drags.
	if event is InputEventMouseButton:
		print("Mouse Click/Unclick at: ", event.position)
		position = Vector3(mouse_pos.x, 0, mouse_pos.y)
		print(position)
