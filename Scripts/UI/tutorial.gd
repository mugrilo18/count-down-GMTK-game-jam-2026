extends Control

@export var instructions01: Control

@export var animations: AnimationPlayer


enum ScreenState {
	RESET,
	INSTRUCTIONS01,
	INSTRUCTIONS02,
	INSTRUCTIONS03,
	INSTRUCTIONS04,
	INSTRUCTIONS05
}

var state = ScreenState.INSTRUCTIONS01


func _on_next_button_down() -> void:
	match state:
		ScreenState.INSTRUCTIONS01:
			animations.play("set_instructions_01")
			state = ScreenState.INSTRUCTIONS02
		
		ScreenState.INSTRUCTIONS02:
			animations.play("set_instructions_02")
			state = ScreenState.INSTRUCTIONS03
		
		ScreenState.INSTRUCTIONS03:
			animations.play("set_instructions_03")
			state = ScreenState.INSTRUCTIONS04
		
		ScreenState.INSTRUCTIONS04:
			animations.play("set_instructions_04")
			state = ScreenState.INSTRUCTIONS05
		
		ScreenState.INSTRUCTIONS05:
			animations.play("set_instructions_05")
			state = ScreenState.RESET
			
		ScreenState.RESET:
			PlayerData.set_tutorial_made(true)
			get_tree().change_scene_to_file("res://Scenes/world.tscn")
	
