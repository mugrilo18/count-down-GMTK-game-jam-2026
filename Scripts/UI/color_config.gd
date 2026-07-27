extends Panel
class_name ColorConfig

signal color_changed(color: Color)

@export var red_value_txt: Label
@export var green_value_txt: Label
@export var blue_value_txt: Label
@export var color_visual: ColorRect

func _on_red_slider_value_changed(value: float) -> void:
	red_value_txt.text = "%.2f" % value
	color_visual.color.r = value
	color_changed.emit(color_visual.color)
	

func _on_green_slider_value_changed(value: float) -> void:
	green_value_txt.text = "%.2f" % value
	color_visual.color.g = value
	color_changed.emit(color_visual.color)
	

func _on_blue_slider_value_changed(value: float) -> void:
	blue_value_txt.text = "%.2f" % value
	color_visual.color.b = value
	color_changed.emit(color_visual.color)
	
