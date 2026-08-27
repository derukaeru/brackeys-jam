class_name InteractableComponent extends Area2D
signal interacted

func _ready() -> void:
	input_event.connect(input)

func interact() -> void:
	interacted.emit()

func input(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			interact()
