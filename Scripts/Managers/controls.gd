extends Node

@export var pause_menu: PauseMenu
@export var hud: HUD

func _input(_event: InputEvent) -> void:
	if OS.get_name() == "Web":
		if Input.is_action_just_pressed("pause_web"):
			get_tree().paused = !get_tree().paused
			pause_menu.visible = get_tree().paused
	else:
		if Input.is_action_just_pressed("pause"):
			get_tree().paused = !get_tree().paused
			pause_menu.visible = get_tree().paused
	
	if Input.is_action_just_pressed("die"):
		hud.score_panel.lose_life()
