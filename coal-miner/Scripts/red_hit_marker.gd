extends Clickable

@export var lifetime: Timer

func _process(delta: float) -> void:
	pass

func handle_click(mult: float) -> void:
	print(mult)
