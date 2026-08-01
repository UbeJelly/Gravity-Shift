extends CharacterBody2D


@export_range(-1, 1, 1) var direction := 1

const SPEED := 300.0
const JUMP_VELOCITY := -400.0
const PUSH_FORCE := 150.0

var gravity_shift: int = 1
var can_move := false
var is_pushing := false
var thud_effects := [
	preload("res://Assets/Audio/SFX/foley_footstep_carpet_1.wav"),
	preload("res://Assets/Audio/SFX/foley_footstep_carpet_2.wav"),
	preload("res://Assets/Audio/SFX/foley_footstep_carpet_3.wav"),
	preload("res://Assets/Audio/SFX/foley_footstep_carpet_4.wav")
]
var die_effects := [
	preload("res://Assets/Audio/SFX/error_005.ogg"),
	preload("res://Assets/Audio/SFX/error_006.ogg")
]
var tween: Tween

@onready var skin: AnimatedSprite2D = $Skin
@onready var shiftsfx: AudioStreamPlayer = $ShiftSFX
@onready var thudsfx: AudioStreamPlayer = $ThudSFX
@onready var diesfx: AudioStreamPlayer = $DieSFX
@onready var animation: AnimationPlayer = $Animation


func _init() -> void:
	Globals.player = self


func _physics_process(_delta: float) -> void:
	if can_move:
		set_movements()
		set_animation()
		move_and_slide()
		set_pushables()


func set_movements() -> void:
	velocity.y += get_gravity().y * get_physics_process_delta_time() * gravity_shift
	if is_pushing == false: if is_on_wall(): direction *= -1
	if direction: velocity.x = direction * SPEED
	else: velocity.x = move_toward(velocity.x, 0, SPEED)


func set_animation() -> void:
	if is_on_floor() or is_on_ceiling():
		if velocity != Vector2.ZERO:
			if is_pushing == true: skin.play("push")
			else: skin.play("walk")
		else: skin.play("idle")
	else:
		skin.play("fall")

	if is_pushing == false:
		if is_on_wall(): skin.flip_h = !skin.flip_h

	skin.flip_v = is_on_ceiling()


func set_pushables() -> void:
	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		if c.get_collider() is RigidBody2D:
			is_pushing = true
			c.get_collider().linear_velocity.x = move_toward(c.get_collider().linear_velocity.x, PUSH_FORCE * direction, SPEED)
		else:
			is_pushing = false


func _input(event: InputEvent) -> void:
	if Globals.shift_enabled == true and self.can_move:
		if event.is_action_pressed("shift"):
			gravity_shift *= -1
			shiftsfx.pitch_scale = randf_range(0.95, 1.05)
			shiftsfx.play()


func enter_portal() -> void:
	can_move = false
	Globals.fade_out_transition()
	if Globals.portal:
		if tween: tween.kill()
		tween = get_tree().create_tween().set_parallel(true).bind_node(self)
		tween.tween_property(self, "global_position", Globals.portal.global_position, 1.0).set_ease(Tween.EASE_IN)
		await tween.finished
		tween = get_tree().create_tween().set_parallel(true).bind_node(self)
		tween.tween_property(skin, "self_modulate", Color.TRANSPARENT, 1.0)
		await tween.finished
		Globals.emit_signal("portal_entered")


func die() -> void:
	Globals.player_dies()
	diesfx.stream = die_effects[randi_range(0, 1)]
	diesfx.play()
	animation.play("die")
	await animation.animation_finished
	get_tree().call_deferred("reload_current_scene")


func when_collided(body: Node2D) -> void:
	if can_move:
		if body.is_in_group("Enemies"):
			die()
		else:
			Globals.add_dust(global_position)
			thudsfx.stream = thud_effects[randi_range(0, 3)]
			thudsfx.play()
