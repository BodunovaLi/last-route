extends Area2D

@export var merchant_id: String
@export var price: int = 0

@onready var player: CharacterBody2D = $"../../Player"

var dialog: AcceptDialog


func _ready() -> void:
	dialog = AcceptDialog.new()
	dialog.title = "Торговец"
	dialog.ok_button_text = "Понятно"
	add_child(dialog)

	if price > 0:
		var drop_zone: Control = $CoinDropZone
		drop_zone.set_drag_forwarding(Callable(), _can_drop_coins, _drop_coins)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	if dialog.visible or not overlaps_body(player):
		return

	get_viewport().set_input_as_handled()

	if GameState.claimed_merchant_crystals.has(merchant_id):
		_say("Мой кристалл уже у тебя. Удачи в пути!")
	elif price == 0:
		_give_crystal()
		_say("Возьми этот кристалл, путник. Он тебе пригодится!")
	else:
		_say("Цена — %d монет. Перетащи монеты из инвентаря на прилавок." % price)


func _can_drop_coins(_position: Vector2, data: Variant) -> bool:
	return (
		price > 0
		and data is String
		and data == "coins"
		and not dialog.visible
		and overlaps_body(player)
		and not GameState.claimed_merchant_crystals.has(merchant_id)
		and GameState.inventory.has("coins")
		and GameState.coins >= price
	)


func _drop_coins(position: Vector2, data: Variant) -> void:
	if not _can_drop_coins(position, data):
		return

	GameState.coins -= price
	if GameState.coins == 0:
		GameState.inventory.erase("coins")

	_give_crystal()
	_say("Спасибо за покупку! Вот твой кристалл.")


func _give_crystal() -> void:
	GameState.claimed_merchant_crystals.append(merchant_id)
	GameState.crystals += 1


func _say(message: String) -> void:
	dialog.dialog_text = message
	dialog.popup_centered()
