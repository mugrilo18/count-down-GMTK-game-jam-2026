extends Control
class_name SettingsMenu

@export var master_slider: HSlider
@export var master_percent: Label

@export var music_slider: HSlider
@export var music_percent: Label

@export var sfx_slider: HSlider
@export var sfx_percent: Label

@export var fullscreen_btn: CheckBox

signal apply_config

func _ready() -> void:
	load_player_config()
	visible = false

func load_player_config():
	fullscreen_btn.button_pressed = PlayerData.configDict["fullscreen"]
	master_slider.value = PlayerData.configDict["masterVolume"]
	music_slider.value = PlayerData.configDict["musicVolume"]
	sfx_slider.value = PlayerData.configDict["sfxVolume"]

func set_slider_percent():
	master_percent.text = str(int(master_slider.value*100)) + "%"
	music_percent.text = str(int(music_slider.value*100)) + "%"
	sfx_percent.text = str(int(sfx_slider.value*100)) + "%"


func _on_master_slider_value_changed(value: float) -> void:
	master_percent.text = str(int(value*100)) + "%"
	
	var audio = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(audio, linear_to_db(value))


func _on_music_slider_value_changed(value: float) -> void:
	music_percent.text = str(int(value*100)) + "%"
	
	var audio = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(audio, linear_to_db(value))
	

func _on_sfx_slider_value_changed(value: float) -> void:
	sfx_percent.text = str(int(value*100)) + "%"
	
	var audio = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(audio, linear_to_db(value))

func _on_apply_button_down() -> void:
	apply_settings()

func apply_settings():
	visible = false
	
	apply_config.emit()
	var newOptions = {
		"fullscreen" = fullscreen_btn.button_pressed,
		"masterVolume" = master_slider.value,
		"musicVolume" = music_slider.value,
		"sfxVolume" = sfx_slider.value,
		"highscore" = PlayerData.configDict["highscore"],
		"tutorialmade" = PlayerData.configDict["tutorialmade"]
	}
	
	PlayerData.setConfigData(newOptions)


func _on_full_screen_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
