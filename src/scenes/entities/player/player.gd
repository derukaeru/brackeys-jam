extends CharacterBody2D

const speed: float = 200.0

func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("left", "right", "forward", "backward")
	
	if direction.length() != 0:
		direction = direction.normalized()
		velocity = direction * speed

	move_and_slide()
