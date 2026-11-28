extends Node2D

@export var richag: Node2D
@export var player: CharacterBody2D

@onready var lever_area: Area2D = richag.get_node("InteractArea")
@onready var fountain_area: Area2D = $InteractArea

@onready var lever_up: Sprite2D = richag.get_node("Sprite2D")
@onready var lever_down: Sprite2D = richag.get_node("Sprite2D2")

@onready var fountain_on: Node2D = $Fontan
@onready var fountain_with_key: Node2D = $FontanwithKey
@onready var fountain_without_key: Node2D = $FontanWithoutKey


func _ready() -> void:
	update_visuals()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return

	if not GameState.fountain_turned_off and lever_area.overlaps_body(player):
		GameState.fountain_turned_off = true
	elif GameState.fountain_turned_off and not GameState.has_fountain_key \
			and fountain_area.overlaps_body(player):
		GameState.has_fountain_key = true
		GameState.inventory.append("fountain_key")
	else:
		return

	update_visuals()
	get_viewport().set_input_as_handled()


func update_visuals() -> void:
	var is_off := GameState.fountain_turned_off
	var has_key := GameState.has_fountain_key

	lever_up.visible = not is_off
	lever_down.visible = is_off

	fountain_on.visible = not is_off
	fountain_with_key.visible = is_off and not has_key
	fountain_without_key.visible = is_off and has_key
