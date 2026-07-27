extends Control
class_name MainMenu

@export var high_score: HighScore
@export var main_menu: VBoxContainer
@export var settings: SettingsMenu
@export var quit_btn: Button

func _ready():
	if OS.get_name() == "Web":
		quit_btn.queue_free()

func _process(_delta: float) -> void:
	if settings.visible == false:
		main_menu.visible = true
		high_score.visible = true
		
	

func _on_play_button_down() -> void:
	if PlayerData.configDict["tutorialmade"] == false:
		get_tree().change_scene_to_file("res://Scenes/Components/UI/tutorial.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/world.tscn")

func _on_settings_button_down() -> void:
	high_score.visible = false
	settings.visible = true
	main_menu.visible = false

func _on_quit_button_down() -> void:
	get_tree().quit()
