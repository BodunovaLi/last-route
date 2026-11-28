extends CanvasLayer

@export var item_icons: Dictionary[String, Texture2D] = {}

@onready var era: Label = $Screen/EraPanel/MarginContainer/Era
@onready var crystals: Label = $Screen/CountersPanel/MarginContainer/Counters/Crystalls
@onready var inventory: HBoxContainer = $Screen/Inventory


func _ready() -> void:
	hide()
	get_tree().scene_changed.connect(_update_scene)
	_update_scene.call_deferred()


func _update_scene() -> void:
	var scene := get_tree().current_scene
	visible = scene != null and scene.scene_file_path.begins_with("res://scenes/levels/")
	if visible:
		era.text = "ПРОШЛОЕ" if scene.scene_file_path.get_file() == "past.tscn" else "НАСТОЯЩЕЕ"


func _process(_delta: float) -> void:
	if not visible:
		return

	crystals.text = "Кристаллы %d" % GameState.crystals

	for i in range(inventory.get_child_count()):
		var icon := inventory.get_child(i).get_node("ItemIcon") as TextureRect
		var item_id: String = GameState.inventory[i] if i < GameState.inventory.size() else ""

		icon.texture = item_icons.get(item_id) as Texture2D
