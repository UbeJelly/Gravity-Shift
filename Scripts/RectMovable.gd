extends RigidBody2D


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shift"):
		sleeping = false
		gravity_scale *= -1


func when_collided(_body: Node2D) -> void:
	Globals.add_dust(global_position)
