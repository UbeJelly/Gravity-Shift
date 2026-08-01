extends Node


func _ready() -> void:
	Globals.start_level()
	if not self.name == "Level": Globals.shift_enabled = true
	else: Globals.shift_enabled = false


func _input(event: InputEvent) -> void:
	if OS.is_debug_build():
		if event is InputEventKey and event.pressed and event.keycode == KEY_R:
			get_tree().reload_current_scene()
