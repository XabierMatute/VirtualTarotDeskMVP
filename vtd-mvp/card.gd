extends Node2D

@export var autoflip: bool = false

var busy = false
var flipped = false
var draging = false
var dragging_point :Vector2

func _ready() -> void:
	if autoflip:
		flip()

func _process(_delta: float) -> void:
	if draging:
		position = get_viewport().get_mouse_position() - dragging_point

func flip():
	if busy:
		return
	flipped = not flipped
	play_flip_animation()

#func play_flip_animation(): #TODO: adaptarlo al nuevo sistema de cordenadas ??
	#if busy:
		#return
	#busy = true
	#var flip_tween = create_tween()
	#flip_tween.tween_property(self, "scale:x", 0, 0.42)
	##flip_tween.parallel().tween_property(self, "skew", deg_to_rad(90/10), 0.42)
	##flip_tween.tween_property(self, "skew", deg_to_rad(-90/2*3), 0)
	#flip_tween.tween_property($Adverso, "visible", flipped, 0)
	#flip_tween.tween_property($Reverso, "visible", not flipped, 0)
	##flip_tween.tween_property(self, "skew", 0, 0.42)
	#
	#flip_tween.parallel().tween_property(self, "scale:x", 1, 0.42)
	#await flip_tween.finished
	#busy = false
	
#func play_flip_animation():
	#if busy:
		#return
	#busy = true
	#var speed = 0.8
	#var flip_tween = create_tween()
	#flip_tween.tween_property($Adverso, "scale:x", 0, speed / 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	#flip_tween.parallel().tween_property($Reverso, "scale:x", 0, speed / 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	#flip_tween.tween_property($Adverso, "visible", flipped, 0)
	#flip_tween.tween_property($Reverso, "visible", not flipped, 0)
	#flip_tween.tween_property($Adverso, "scale:x", 1, speed / 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	#flip_tween.parallel().tween_property($Reverso, "scale:x", 1, speed / 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	#await flip_tween.finished
	#busy = false

func play_flip_animation():

	busy = true
	var flip_tween = create_tween()

	flip_tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	flip_tween.tween_property($Adverso, "scale:x", 0, 0.28)
	flip_tween.parallel().tween_property($Reverso, "scale:x", 0, 0.28)
	flip_tween.parallel().tween_property($Adverso, "rotation", deg_to_rad(-10), 0.28)
	flip_tween.parallel().tween_property($Reverso, "rotation", deg_to_rad(-10), 0.28)

	flip_tween.tween_property($Adverso, "visible", flipped, 0)
	flip_tween.tween_property($Reverso, "visible", not flipped, 0)

	flip_tween.chain().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	flip_tween.tween_property($Adverso, "scale:x", 1, 0.42)
	flip_tween.parallel().tween_property($Reverso, "scale:x", 1, 0.42)
	flip_tween.parallel().tween_property($Adverso, "rotation", 0, 0.42)
	flip_tween.parallel().tween_property($Reverso, "rotation", 0, 0.42)

	await flip_tween.finished
	busy = false

var t = 0

func _on_control_gui_input(event: InputEvent) -> void:
	var mouse_click = event as InputEventMouseButton
	var double_clicked = false
	if mouse_click and mouse_click.button_index == 1 and mouse_click.is_pressed():
		draging = true
		dragging_point = mouse_click.position
		var dad = get_parent()
		dad.move_child(self, dad.get_child_count() - 1)
		if Time.get_ticks_msec() - t <= 500:
			double_clicked = true
		t = Time.get_ticks_msec()
	if mouse_click and mouse_click.button_index == 1 and mouse_click.is_released():
		draging = false
	if double_clicked or mouse_click and mouse_click.button_index == 1 and mouse_click.is_double_click():
		draging = false
		flip()
