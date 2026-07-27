extends CanvasLayer
class_name PauseMenu

@export var settings_menu: SettingsMenu
@export var pause_buttons: Panel

func _ready() -> void:
	visible = false

func _on_continue_button_down() -> void:
	visible = false
	get_tree().paused = false

func _on_settings_button_down() -> void:
	settings_menu.visible = true

func _on_main_menu_button_down() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Components/UI/main_menu.tscn")
