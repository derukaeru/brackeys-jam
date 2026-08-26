extends CharacterBody2D

const speed: float = 200.0

func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("left", "right", "forward", "backward")
	
	if direction.length() != 0:
		direction = direction.normalized()
		
		var potential_speed = direction * speed
		velocity = lerp(velocity, potential_speed, 0.22)
	else:
		velocity = lerp(velocity, Vector2.ZERO, 0.28)

	move_and_slide()
