extends Control

func _ready() -> void:
	pass

func mouse_enter(source: Button) -> void:
	var tw: Tween = get_tree().create_tween()
	tw.tween_property(source, "scale", Vector2(1.1, 1.1), 0.15)
	
	#source.text = "- " + source.text + " -" if not source.text.begins_with("- ") else source.text

func mouse_leave(source: Button) -> void:
	var tw: Tween = get_tree().create_tween()
	tw.tween_property(source, "scale", Vector2(1.0, 1.0), 0.15)
	
	#source.text = source.text.trim_prefix("- ").trim_suffix(" -") if source.text.begins_with("- ") else source.text

func mouse_pressed(source: Button) -> void:
	var tw: Tween = get_tree().create_tween()
	tw.tween_property(source, "scale", Vector2(0.9, 0.9), 0.08)
	tw.tween_property(source, "scale", Vector2(1.0, 1.0), 0.08)

func start_pressed() -> void:
	pass

func settings_pressed() -> void:
	pass

func exit_pressed() -> void:
	pass
