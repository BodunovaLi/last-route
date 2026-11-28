extends CharacterBody2D
class_name PushableChest

@export var push_speed := 65.0
@onready var start_position := global_position


func _ready() -> void:
	if GameState.chest_position != null:
		global_position = GameState.chest_position


func push(direction: Vector2, delta: float) -> void:
	move_and_collide(direction * push_speed * delta)
	GameState.chest_position = global_position


func reset_position() -> void:
	global_position = start_position
	GameState.chest_position = start_position
