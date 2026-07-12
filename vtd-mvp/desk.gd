extends Node

@export var margin : int = 10

@onready var tarot_textures = [
	preload("res://tarot_free/monochrome/00.png"),
	preload("res://tarot_free/monochrome/01.png"),
	preload("res://tarot_free/monochrome/02.png"),
	preload("res://tarot_free/monochrome/03.png"),
	preload("res://tarot_free/monochrome/04.png"),
	preload("res://tarot_free/monochrome/05.png"),
	preload("res://tarot_free/monochrome/06.png"),
	preload("res://tarot_free/monochrome/07.png"),
	preload("res://tarot_free/monochrome/08.png"),
	preload("res://tarot_free/monochrome/09.png"),
	preload("res://tarot_free/monochrome/10.png"),
	preload("res://tarot_free/monochrome/11.png"),
	preload("res://tarot_free/monochrome/12.png"),
	preload("res://tarot_free/monochrome/13.png"),
	preload("res://tarot_free/monochrome/14.png"),
	preload("res://tarot_free/monochrome/15.png"),
	preload("res://tarot_free/monochrome/16.png"),
	preload("res://tarot_free/monochrome/17.png"),
	preload("res://tarot_free/monochrome/18.png"),
	preload("res://tarot_free/monochrome/19.png"),
	preload("res://tarot_free/monochrome/20.png"),
	preload("res://tarot_free/monochrome/21.png")
]

@onready var tarot_back_textures = preload("res://tarot_free/monochrome/back.png")

func _ready() -> void:
	init_tarot_cards()

var cards = []

func init_tarot_cards():
	tarot_textures.shuffle()
	var d : int = min((DisplayServer.window_get_size()[0] - tarot_back_textures.get_width() - margin) / (tarot_textures.size() - 1), tarot_back_textures.get_width() - margin)
	var x : int = margin
	for texture in tarot_textures:
		var scene = preload("res://card.tscn") # poía preloadear las cartas antes
		var instance = scene.instantiate()
		add_child(instance)
		instance.find_child("Adverso").texture = texture
		instance.position.x = x
		x += d
		instance.position.y = margin
		cards.append(scene)

func _process(delta: float) -> void:
	pass


func _on_reset_button_pressed() -> void:
		get_tree().reload_current_scene()

func _on_flip_button_pressed() -> void:
	for card in cards:
		card.flip()
