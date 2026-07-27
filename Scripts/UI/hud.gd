extends CanvasLayer
class_name HUD

@export var goal_content: GoalContent
@export var color_config: ColorConfig
@export var score_panel: ScorePanel
@export var countdown: Label
@export var camera: Camera3D
@export var animation: AnimationPlayer



func update_countdown(countdown):
	goal_content.countdown_txt.text = "%.2f" % countdown

func set_goal(color: Color):
	goal_content.goal_color.color = Color(color)
	goal_content.values_goal_color_txt.text = ("Red: " + "%.2f" % color.r + " | ") + ("Green: " + "%.2f" % color.g + " | ") + ("Blue: " + "%.2f" % color.b)
