extends Node

var configDict = {
	"fullscreen" = false,
	"masterVolume" = 1.0,
	"musicVolume" = 1.0,
	"sfxVolume" = 1.0,
	"highscore" = 0,
	"tutorialmade" = false,
}

func _ready() -> void:
	getConfigData()
	loadConfig()
	

#CONFIGURATION
func getConfigData():
	if !FileAccess.file_exists("user://config.json"):
		return
	
	var save_file = FileAccess.open("user://config.json", FileAccess.READ)
	var json_string = save_file.get_as_text()
	
	configDict = JSON.parse_string(json_string)
	
	if !configDict.has("highscore"):
		configDict["highscore"] = 0
	
	if !configDict.has("tutorialmade"):
		configDict["tutorialmade"] = false

func loadConfig(_configData = null):
	var windowType = DisplayServer.WINDOW_MODE_WINDOWED
	if configDict["fullscreen"]:
		windowType = DisplayServer.WINDOW_MODE_FULLSCREEN
	
	DisplayServer.window_set_mode(windowType)
	
	#SetAudio
	var masterAudioID = AudioServer.get_bus_index("Master")
	var musicAudioID = AudioServer.get_bus_index("Music")
	var sfxAudioID = AudioServer.get_bus_index("SFX")
	
	
	AudioServer.set_bus_volume_db(masterAudioID, linear_to_db(configDict["masterVolume"]))
	AudioServer.set_bus_volume_db(musicAudioID, linear_to_db(configDict["musicVolume"]))
	AudioServer.set_bus_volume_db(sfxAudioID, linear_to_db(configDict["sfxVolume"]))

func setConfigData(newConfig):
	configDict = newConfig
	var save_file = FileAccess.open("user://config.json", FileAccess.WRITE)
	var json_string = JSON.stringify(configDict)
	
	save_file.store_line(json_string)
	save_file.close()

func set_highscore(score: int):
	if score > configDict["highscore"]:
		configDict["highscore"] = score
		setConfigData(configDict)

func set_tutorial_made(made: bool):
	configDict["tutorialmade"] = made
	setConfigData(configDict)

func get_highscore() -> int:
	return configDict["highscore"]
