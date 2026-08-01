extends CanvasLayer


@onready var screen: TextureRect = $Screen
var tween: Tween
var follow_player := false
var player_death := false
var player_position: Vector2


func _init() -> void:
	Globals.transition = self


func _ready() -> void:
	if Globals.player:
		player_position = Globals.player.global_position
		self.set_transition_position(player_position)
		self.set_transition_progress(1.0)
	show()
	self.player_death = false


func _physics_process(_delta: float) -> void:
	if follow_player == true:
		if not player_death:
			player_position = Globals.player.global_position
		else:
			player_position = Globals.player.global_position + Globals.player.get_node("Skin").offset
		self.set_transition_position(player_position)


func fade_in() -> void:
	follow_player = true

	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_method(
		set_transition_progress, 1.0, 0.9, 0.75).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished

	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_method(set_transition_progress, 0.9, 0.0, 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_LINEAR)
	await tween.finished

	hide()
	process_mode = Node.PROCESS_MODE_DISABLED
	Globals.emit_signal("fade_in_played")


func fade_out() -> void:
	follow_player = true
	show()

	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_method(
		set_transition_progress, 0.99, 0.95, 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_EXPO)
	await tween.finished

	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_method(set_transition_progress, 0.95, 1.0, 1.0).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_EXPO)
	await tween.finished

	follow_player = false


func die_focus() -> void:
	follow_player = true
	show()

	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_method(
		set_transition_progress, 0.9, 0.87, 0.75).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
	await tween.finished

	if tween: tween.kill()
	tween = get_tree().create_tween().set_parallel(true).bind_node(self)
	tween.tween_method(set_transition_progress, 0.9, 1.0, 0.25).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BOUNCE)
	await tween.finished

	follow_player = false


func set_transition_progress(value: float) -> void:
	self.screen.get_material().set_shader_parameter("progress", value)


func set_transition_position(value: Vector2) -> void:
	self.screen.get_material().set_shader_parameter("circle_position", value / Vector2(owner.get_window().size))
