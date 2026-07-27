extends Control

@onready var game_over_music: AudioStreamPlayer = $Audio/NoHope

func _ready() -> void:
	game_over_music.play()
	get_tree().paused = false

func _on_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/Components/UI/main_menu.tscn")


func _on_restart_button_down() -> void:
	get_tree().change_scene_to_file("res://Scenes/world.tscn")
