extends RigidBody3D
class_name Ball

@export var ball_mesh: MeshInstance3D

func paint_ball(color: Color):
	ball_mesh.material_override.albedo_color = color
