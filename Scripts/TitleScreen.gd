extends Node


@export var first_level: PackedScene = preload("res://Scenes/Level.tscn")
@onready var play_button: Button = $Buttons/Play
@onready var button_sfx: AudioStreamPlayer = $ButtonSFX
var tween: Tween



func start_game() -> void:
	if first_level: get_tree().call_deferred("change_scene_to_packed", first_level)


func _on_Play_pressed() -> void:
	start_game()


func _on_Play_mouse_entered() -> void:
	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_property(play_button, "offset_transform_scale", Vector2(1.2, 1.2), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(play_button, "offset_transform_rotation", -0.05, 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(play_button, "self_modulate", Color(1.25, 1.25, 1.25, 1.0), 1.0).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	button_sfx.play()


func _on_Play_mouse_exited() -> void:
	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_property(play_button, "offset_transform_scale", Vector2.ONE, 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(play_button, "offset_transform_rotation", 0.0, 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(play_button, "self_modulate", Color(1, 1, 1, 1), 1.0).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
