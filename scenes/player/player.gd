extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
var facing: String = "down"


func _ready() -> void:
	if GameState.time_switch_position != null:
		global_position = GameState.time_switch_position
		GameState.time_switch_position = null


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	if direction != Vector2.ZERO:
		if absf(direction.x) > absf(direction.y):
			facing = "right" if direction.x > 0.0 else "left"
		else:
			facing = "down" if direction.y > 0.0 else "up"

	velocity = direction * 150.0
	move_and_slide()

	for i in range(get_slide_collision_count()):
		var collision := get_slide_collision(i)
		var chest := collision.get_collider() as PushableChest
		if chest == null:
			continue

		var push_direction := -collision.get_normal()
		if direction.dot(push_direction) > 0.5:
			chest.push(push_direction, delta)
			break

	if get_real_velocity().length() > 1.0:
		sprite.play("walk_" + facing)
	else:
		sprite.play("idle_" + facing)
