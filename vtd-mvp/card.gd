extends Node2D

@export var autoflip: bool = false
@export var card_size: Vector2 = Vector2(73,113)

var busy = false
var flipped = false
var dragging = false
var dragging_point :Vector2

func _ready() -> void:
	if autoflip:
		flip()
	$Control.size = card_size

	$Adverso.scale = Vector2(card_size[0] / $Adverso.texture.get_width(), card_size[1] / $Adverso.texture.get_height())
	
	$Reverso.scale = Vector2(card_size[0] / $Reverso.texture.get_width(), card_size[1] / $Reverso.texture.get_height())

func _process(_delta: float) -> void:
	if dragging:
		position = get_viewport().get_mouse_position() - dragging_point

func flip():
	if busy:
		return
	flipped = not flipped
	play_flip_animation()

func play_flip_animation():

	busy = true
	var flip_tween = create_tween()
	
	var old_ax = $Adverso.scale.x 
	var old_rx = $Reverso.scale.x 

	flip_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	flip_tween.tween_property($Adverso, "scale:x", 0, 0.28)
	flip_tween.parallel().tween_property($Reverso, "scale:x", 0, 0.28)
	flip_tween.parallel().tween_property($Adverso, "rotation", deg_to_rad(-10), 0.28)
	flip_tween.parallel().tween_property($Reverso, "rotation", deg_to_rad(-10), 0.28)

	flip_tween.tween_property($Adverso, "visible", flipped, 0)
	flip_tween.tween_property($Reverso, "visible", not flipped, 0)

	flip_tween.chain().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	flip_tween.tween_property($Adverso, "scale:x", old_ax, 0.42)
	flip_tween.parallel().tween_property($Reverso, "scale:x", old_rx, 0.42)
	flip_tween.parallel().tween_property($Adverso, "rotation", 0, 0.42)
	flip_tween.parallel().tween_property($Reverso, "rotation", 0, 0.42)

	await flip_tween.finished
	busy = false

var t = 0

func _on_control_gui_input(event: InputEvent) -> void:
	var mouse_click = event as InputEventMouseButton
	var double_clicked = false
	if mouse_click and mouse_click.button_index == 1 and mouse_click.is_pressed():
		dragging = true
		dragging_point = mouse_click.position
		var dad = get_parent()
		dad.move_child(self, dad.get_child_count() - 1)
		if Time.get_ticks_msec() - t <= 500:
			double_clicked = true
		t = Time.get_ticks_msec()
	if mouse_click and mouse_click.button_index == 1 and mouse_click.is_released():
		dragging = false
	if double_clicked or mouse_click and mouse_click.button_index == 1 and mouse_click.is_double_click():
		dragging = false
		flip()


func _on_adverso_texture_changed() -> void:
	$Adverso.scale = Vector2(card_size[0] / $Adverso.texture.get_width(), card_size[1] / $Adverso.texture.get_height())
