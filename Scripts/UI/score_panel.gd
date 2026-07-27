extends Panel
class_name ScorePanel

const LIFE_ICON = preload("res://Scenes/Components/UI/life.tscn")
const LIFE_FULL = preload("res://Assets/UI_icons/suit_hearts.png")
const LIFE_EMPTY = preload("res://Assets/UI_icons/suit_hearts_broken.png")

@onready var wrong_color: AudioStreamPlayer = $"../../Audio/ErrorOrFailed"
@onready var correct_color: AudioStreamPlayer = $"../../Audio/Sd0"

@export var life_container: HBoxContainer
@export var score_points: Label

@export var hud: HUD


var lives: int = 3
var points: int = 0

var life_icons: Array[TextureRect] = []

const LIFE_CHARGE = preload("res://Scenes/Components/UI/life_charger.tscn")
const CHARGE_EMPTY = preload("res://Assets/UI_icons/d3_outline.png")
const CHARGE_FULL = preload("res://Assets/UI_icons/d3.png")

@export var life_charge_container: VBoxContainer

var charge_icons: Array[TextureRect] = []

const MAX_CHARGE := 10


func _ready():
	setup_life_icons()
	setup_charge_icons()
	update_points()
	update_charge()

func setup_life_icons():
	for i in range(lives):
		var life = LIFE_ICON.instantiate()
		life_container.add_child(life)
		life_icons.append(life)
	

func setup_charge_icons():
	for i in range(MAX_CHARGE):
		var charge = LIFE_CHARGE.instantiate()
		life_charge_container.add_child(charge)
		charge_icons.append(charge)
	

func update_lives():
	for i in range(life_icons.size()):
		if i < lives:
			life_icons[i].texture = LIFE_FULL
		else:
			life_icons[i].texture = LIFE_EMPTY
	
	if lives == 0:
		PlayerData.set_highscore(points)
		await get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file("res://Scenes/Components/UI/game_over.tscn")

func update_charge():
	var charge = points % MAX_CHARGE

	for i in range(charge_icons.size()):
		charge_icons[i].texture = CHARGE_EMPTY

	for i in range(charge):
		var index = charge_icons.size() - 1 - i
		charge_icons[index].texture = CHARGE_FULL

func lose_life():
	if lives > 0:
		hud.camera.shake_pos(0.09, 0.8)
		hud.animation.play("hit")
		lives -= 1
		wrong_color.play()
		update_lives()
		
	

func gain_life():
	if lives < life_icons.size():
		lives += 1
		update_lives()

func update_points():
	score_points.text = "Score: " + str(points)
	

func add_point():
	points += 1
	correct_color.play()

	if points % MAX_CHARGE == 0:
		gain_life()

	update_points()
	update_charge()
