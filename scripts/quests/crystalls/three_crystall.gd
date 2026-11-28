extends Area2D

@onready var player: CharacterBody2D = $"../../Player"


func _ready() -> void:
	if GameState.past_tree_crystal_taken:
		queue_free()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	if GameState.past_tree_crystal_taken or not overlaps_body(player):
		return

	GameState.past_tree_crystal_taken = true
	GameState.crystals += 1
	get_viewport().set_input_as_handled()
	queue_free()
