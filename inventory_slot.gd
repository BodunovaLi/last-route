extends PanelContainer

@onready var icon: TextureRect = $ItemIcon

func _ready() -> void:
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE

func _get_drag_data(_position: Vector2) -> Variant:
	var index := get_index()
	if index >= GameState.inventory.size() or icon.texture == null:
		return null

	var preview := TextureRect.new()
	preview.texture = icon.texture
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	preview.size = Vector2(40, 40)
	set_drag_preview(preview)

	return GameState.inventory[index]
