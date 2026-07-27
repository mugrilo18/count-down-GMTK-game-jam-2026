extends Node
class_name GameManager

@export var hud: HUD
@export var countdown: Timer
@export var countdown_start: Timer
@export var countdown_start_txt: Label

@onready var spawn_point: Marker3D = $"../SpawnPoint"
@onready var camera_rotation: Marker3D = $"../CameraRotation"
@onready var music: AudioStreamPlayer = $"../Audio/CyberpunkMoonlightSonata"


const BALL_SCENE = preload("res://Scenes/Components/Objects/ball.tscn")

var current_ball: Ball
var goal_color: Color

func _ready() -> void:
	hud.countdown.visible = false
	countdown_start.start()
	var tween = get_tree().create_tween()
	tween.tween_property(music, "volume_db", -20.0, countdown_start.wait_time)
	music.play()
	

func game_start():
	countdown_start_txt.visible = false
	hud.color_config.color_changed.connect(_on_color_changed)
	generate_goal()
	spawn_ball()
	hud.countdown.visible = true
	countdown.start()

func _process(delta: float) -> void:
	hud.update_countdown(countdown.time_left)
	camera_rotation.rotate_y(0.1 * delta)
	countdown_start_txt.text = "%.1f" % countdown_start.time_left

func spawn_ball():
	current_ball = BALL_SCENE.instantiate()
	add_child(current_ball)
	current_ball.global_position = spawn_point.global_position
	current_ball.paint_ball(hud.color_config.color_visual.color)

func _on_count_down_timeout() -> void:
	verify_color()
	
	if is_instance_valid(current_ball):
		current_ball.queue_free()
	
	generate_goal()
	spawn_ball()
	countdown.start()
	

func _on_color_changed(color: Color):
	if is_instance_valid(current_ball):
		current_ball.paint_ball(color)

func generate_goal():
	goal_color = Color(randf(),randf(),randf())
	hud.set_goal(goal_color)

func verify_color():
	var current = hud.color_config.color_visual.color
	
	var tolerance := 0.02
	
	if abs(current.r - goal_color.r) < tolerance and abs(current.g - goal_color.g) < tolerance and abs(current.b - goal_color.b) < tolerance:
		hud.score_panel.add_point()
		countdown.wait_time -= 0.2
	else:
		hud.score_panel.lose_life()
		

	


func _on_countdown_start_timeout() -> void:
	game_start()
	
