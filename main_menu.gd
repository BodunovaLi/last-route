extends Control

func _ready() -> void:
	$VBoxContainer/Button.pressed.connect(_play)
	$VBoxContainer/Button2.pressed.connect(_quit)

func _play() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/present.tscn")

func _quit() -> void:
	get_tree().quit()
