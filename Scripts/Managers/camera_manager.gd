extends Camera3D

var is_shaking: bool = false

func shake_pos(instensity: float = 0.02, duration: float = 0.25) -> void:
	if is_shaking: return
	is_shaking = true
	
	var time_left:= duration
	var start_position = position
	
	while time_left > 0:
		var offset := Vector3(randf_range(-instensity, instensity), randf_range(-instensity, instensity), 0.0)
		
		position = start_position + offset
		time_left -= get_process_delta_time()
		
		if !is_inside_tree():
			return
		await get_tree().process_frame
	
	position = start_position
	is_shaking = false
