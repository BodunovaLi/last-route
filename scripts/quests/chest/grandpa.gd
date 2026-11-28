extends Area2D

@onready var player: CharacterBody2D = $"../../Player"
@onready var chest: PushableChest = $"../../Chest"
@onready var target: Area2D = $"../../ChestTarget"
@onready var dialog: ConfirmationDialog = $QuestDialog

var can_reset := false


func _ready() -> void:
	dialog.confirmed.connect(_on_dialog_confirmed)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact") or not overlaps_body(player):
		return

	get_viewport().set_input_as_handled()
	can_reset = false

	if GameState.chest_reward_claimed:
		dialog.dialog_text = "Спасибо за помощь, путник!"
	elif not GameState.chest_quest_started:
		GameState.chest_quest_started = true
		dialog.dialog_text = "Кто пьёт без кружки и летом носит зелёный плащ?\nПоставь сундук перед ним, со стороны площади."
	elif target.overlaps_body(chest):
		if GameState.inventory.size() >= 5 and not GameState.inventory.has("coins"):
			dialog.dialog_text = "Освободи один слот и возвращайся за наградой."
		else:
			if not GameState.inventory.has("coins"):
				GameState.inventory.append("coins")
			GameState.coins += 5
			GameState.chest_reward_claimed = true
			dialog.dialog_text = "Вот теперь порядок. Держи пять монет!"
	else:
		can_reset = true
		dialog.dialog_text = "Вспомни про зелёный плащ.\nЕсли сундук застрял, я верну его на место."

	dialog.title = "Старик"
	dialog.ok_button_text = "Вернуть сундук" if can_reset else "Понятно"
	dialog.get_cancel_button().text = "Продолжить поиски"
	dialog.get_cancel_button().visible = can_reset
	dialog.popup_centered()


func _on_dialog_confirmed() -> void:
	if can_reset:
		chest.reset_position()
