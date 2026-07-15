extends Node

@export var margin : int = 10
@export var decks_paths: Array[String] = []
@export var card_size: Vector2i = Vector2i(73, 113)
@onready var tarot_textures: Array[Texture2D] = []
@onready var tarot_back_textures = preload("res://decks/jcanabal_monochrome_MA/Reverso.png")

func _ready() -> void:
	# Cargar texturas de todas las rutas definidas en decks_paths
	for dir_path in decks_paths:
		load_tarot_textures(dir_path)
	init_tarot_cards()

# Función para cargar y escalar texturas desde una ruta
func load_tarot_textures(dir_path: String) -> void:
	var dir = DirAccess.open(dir_path)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if file_name.ends_with(".png") or file_name.ends_with(".jpg"):
				# Cargar la textura original
				var texture = load(dir_path + file_name) as Texture2D
				if texture:
					# Crear una copia escalada de la textura
					#var scaled_texture = scale_texture(texture, card_size)
					#tarot_textures.append(scaled_texture)
					tarot_textures.append(texture)
			file_name = dir.get_next()
	else:
		print("No se pudo abrir la carpeta: ", dir_path)

# Función para escalar una textura a un tamaño específico
func scale_texture(texture: Texture2D, new_size: Vector2i) -> Texture2D:
	# Crear una imagen a partir de la textura
	var image = texture.get_image()

	# Redimensionar la imagen al nuevo tamaño
	image.resize(new_size.x, new_size.y, Image.INTERPOLATE_TRILINEAR)

	# Crear una nueva textura a partir de la imagen redimensionada
	var scaled_texture = ImageTexture.create_from_image(image)
	return scaled_texture


func init_tarot_cards():
	tarot_textures.shuffle()
	var d : int = min((DisplayServer.window_get_size()[0] - tarot_back_textures.get_width() - margin) / max(tarot_textures.size()-1, 1), tarot_back_textures.get_width() - margin)
	var x : int = margin
	for texture in tarot_textures:
		var scene = preload("res://card.tscn") # poía preloadear las cartas antes
		var instance = scene.instantiate()
		add_child(instance)
		instance.find_child("Adverso").texture = texture
		instance.position.x = x
		x += d
		instance.position.y = margin
		

func _process(delta: float) -> void:
	pass


func _on_reset_button_pressed() -> void:
		get_tree().reload_current_scene()
