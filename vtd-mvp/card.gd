extends Node2D

const DRAG_SPEED = 6

var busy = false
var flipped = false
var mouse_in = false
var draging = false
var dragging_point :Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	#flip()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#pass
	if draging:
		var vec = get_viewport().get_mouse_position() - self.position - dragging_point
		#if vec.length() < 20:
				#return
		#vec = vec/10 * delta * DRAG_SPEED # normalize it and multiply by time and speed
		#position += vec # move by that vector
		var mov : Vector2 = delta * vec * DRAG_SPEED
		##mov.clamped(vec.length())
		position += mov if mov.length_squared() < vec.length_squared() else vec
		#position += vec /2
		position = get_viewport().get_mouse_position() - dragging_point



func flip():
	flipped = not flipped
	play_flip_animation()

func play_flip_animation(): #TODO: adaptarlo al nuevo sistema de cordenadas ??
	if busy:
		return
	busy = true
	var flip_tween = create_tween()
	flip_tween.tween_property(self, "scale:x", 0, 0.42)
	flip_tween.parallel().tween_property(self, "skew", deg_to_rad(90/10), 0.42)
	#flip_tween.tween_property(self, "skew", deg_to_rad(-90/2*3), 0)
	flip_tween.tween_property($Adverso, "visible", flipped, 0)
	flip_tween.tween_property($Reverso, "visible", not flipped, 0)
	flip_tween.tween_property(self, "skew", 0, 0.42)
	
	flip_tween.parallel().tween_property(self, "scale:x", 1, 0.42)
	await flip_tween.finished
	busy = false
	


func _on_area_2d_mouse_entered() -> void:
	mouse_in = true


func _on_area_2d_mouse_exited() -> void:
	mouse_in = false



func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	#if Input.is_action_just_pressed("click"):
	pass
	#var mouse_click = event as InputEventMouseButton
	#if mouse_click and mouse_click.button_index == 1 and mouse_click.is_pressed():
		#print("clicked")
		#draging = true
		#dragging_point = to_local(event.position)
	#if mouse_click and mouse_click.button_index == 1 and mouse_click.is_released():
		#print("desclicked")
		#draging = false
	#if mouse_click and mouse_click.button_index == 1 and mouse_click.is_double_click():
		#print("dobleclick")
		#draging = false
		#flip()
		


func _on_control_gui_input(event: InputEvent) -> void:
	var mouse_click = event as InputEventMouseButton
	if mouse_click and mouse_click.button_index == 1 and mouse_click.is_pressed():
		#print("clicked")
		draging = true
		dragging_point = (event.position)
		var dad = get_parent()
		dad.move_child(self, dad.get_child_count() - 1)
	if mouse_click and mouse_click.button_index == 1 and mouse_click.is_released():
		#print("desclicked")
		draging = false
	if mouse_click and mouse_click.button_index == 1 and mouse_click.is_double_click():
		#print("dobleclick")
		draging = false
		flip()
