extends Control
class_name HighScore

@export var points: Label

func _ready() -> void:
	points.text = str(PlayerData.get_highscore())
