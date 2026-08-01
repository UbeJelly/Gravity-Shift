extends Node


signal fade_in_played
signal portal_entered

@export var hotspot := Vector2(15, 15)
@export var dust_particles: PackedScene = preload("res://Scenes/Dust.tscn")

@onready var bgm: AudioStreamPlayer = $BGM
@onready var donesfx: AudioStreamPlayer = $DoneSFX
@onready var arrow = preload("res://Assets/Images/UI/pointer_b.png")
@onready var pointer = preload("res://Assets/Images/UI/hand_small_point.png")


var level_loaded := false
var player: CharacterBody2D
var portal: AnimatedSprite2D
var door: Node2D
var particles: CanvasLayer
var transition: CanvasLayer
var shift_enabled: bool


func _ready() -> void:
	_set_cursors()
	_connect_signals()
	


func start_level() -> void:
	level_loaded = true
	if transition:
		transition.fade_in()
	if player:
		player.process_mode = Node.PROCESS_MODE_INHERIT


func start_player() -> void:
	if player:
		player.can_move = true
		start_objects()
		start_enemies()


func start_enemies() -> void:
	for exosaur in get_tree().get_nodes_in_group("Enemies"):
		exosaur.can_move = true
		exosaur.process_mode = Node.PROCESS_MODE_INHERIT


func start_objects() -> void:
	for object in get_tree().get_nodes_in_group("Pushables"):
		object.process_mode = Node.PROCESS_MODE_INHERIT


func add_dust(area_position: Vector2) -> void:
	if particles:
		var new_dust: GPUParticles2D = dust_particles.instantiate()
		new_dust.global_position = area_position
		particles.add_child(new_dust)


func fade_out_transition() -> void:
	if transition:
		donesfx.play()
		transition.process_mode = Node.PROCESS_MODE_INHERIT
		transition.fade_out()


func player_dies() -> void:
	stop_world()
	if transition:
		transition.process_mode = Node.PROCESS_MODE_INHERIT
		transition.die_focus()


func stop_world() -> void:
	if player: player.can_move = false
	for exosaur in get_tree().get_nodes_in_group("Enemies"):
		exosaur.can_move = false
		exosaur.process_mode = Node.PROCESS_MODE_DISABLED
	for object in get_tree().get_nodes_in_group("Pushables"):
		object.process_mode = Node.PROCESS_MODE_DISABLED


func player_enters_portal() -> void:
	if player: player.enter_portal()


func _on_fade_in_played() -> void:
	start_player()


func _on_portal_entered() -> void:
	if door.next_level: door.change_level()


func _set_cursors() -> void:
	Input.set_custom_mouse_cursor(arrow, Input.CURSOR_ARROW, hotspot)
	Input.set_custom_mouse_cursor(pointer, Input.CURSOR_POINTING_HAND, hotspot)


func _connect_signals() -> void:
	connect("fade_in_played", _on_fade_in_played)
	connect("portal_entered", _on_portal_entered)
