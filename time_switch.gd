extends Node2D

@export_file("*.tscn") var target_scene: String
		
func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("switch_time"):
		return

	GameState.time_switch_position = $Player.global_position
	if get_tree().change_scene_to_file(target_scene) != OK:
		GameState.time_switch_position = null
