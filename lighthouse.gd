extends Area2D

const REQUIRED_CRYSTALS := 4
const MAIN_MENU := "res://scenes/ui/main_menu.tscn"

@export var next_level: PackedScene

@onready var player: CharacterBody2D = $"../Player"

var dialog: AcceptDialog
var menu_button: Button


func _ready() -> void:
	dialog = AcceptDialog.new()
	dialog.title = "Маяк"
	add_child(dialog)

	menu_button = dialog.add_button("В меню", true)
	menu_button.pressed.connect(_go_to_menu)
	dialog.confirmed.connect(_go_to_next_level)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	if dialog.visible or not overlaps_body(player):
		return

	get_viewport().set_input_as_handled()
	var ready_to_leave := GameState.crystals >= REQUIRED_CRYSTALS

	menu_button.visible = ready_to_leave
	dialog.get_ok_button().disabled = ready_to_leave and next_level == null

	if ready_to_leave:
		dialog.dialog_text = "Маяк активирован! Путь дальше открыт."
		dialog.ok_button_text = "Следующий уровень"
	else:
		dialog.dialog_text = "Для активации маяка нужны 4 кристалла.\nСобрано: %d/4." % GameState.crystals
		dialog.ok_button_text = "Понятно"

	dialog.popup_centered()


func _go_to_next_level() -> void:
	if GameState.crystals >= REQUIRED_CRYSTALS and next_level != null:
		get_tree().change_scene_to_packed(next_level)


func _go_to_menu() -> void:
	get_tree().change_scene_to_file(MAIN_MENU)
