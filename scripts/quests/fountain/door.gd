extends Area2D

@onready var player: CharacterBody2D = $"../Player"
@onready var blocker: CollisionShape2D = $"../PresentCollisions/CollisionShape2D13"
@onready var drop_zone: Control = $KeyDropZone
@onready var gate_open_sprite: Sprite2D = $GateOpen
@onready var crystal_pickup: Area2D = $CrystalPickup


func _ready() -> void:
	drop_zone.set_drag_forwarding(Callable(), _can_drop_key, _drop_key)
	_update_door()


func _can_drop_key(_position: Vector2, data: Variant) -> bool:
	return (
		not GameState.door_open
		and overlaps_body(player)
		and data == "fountain_key"
		and GameState.inventory.has("fountain_key")
	)


func _drop_key(position: Vector2, data: Variant) -> void:
	if not _can_drop_key(position, data):
		return

	GameState.door_open = true
	GameState.inventory.erase("fountain_key")
	_update_door()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	if not GameState.door_open or GameState.gate_crystal_taken:
		return
	if not crystal_pickup.overlaps_body(player):
		return

	GameState.gate_crystal_taken = true
	GameState.crystals += 1
	get_viewport().set_input_as_handled()
	_update_door()


func _update_door() -> void:
	gate_open_sprite.visible = GameState.door_open
	crystal_pickup.visible = GameState.door_open and not GameState.gate_crystal_taken
	blocker.set_deferred("disabled", GameState.door_open)
