extends Area3D

@export var hitMarker : Clickable

func _on_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	# print("e")
	var eventMouse = event as InputEventMouseButton
	if (eventMouse != null and eventMouse.button_index == MOUSE_BUTTON_LEFT and eventMouse.pressed):
		var dist = global_position.distance_squared_to(event_position)
		var score = 1.0 if (dist <= 0.059) else 0.6
		hitMarker.handle_click(score)
