extends CharacterBody2D


@export_range(-1, 1, 1) var direction := 1

const SPEED := 150.0
const JUMP_VELOCITY := -300.0
const PUSH_FORCE := 150.0

var gravity_shift: int = 1
var can_move := false
var is_pushing := false
var tween: Tween

@onready var skin: AnimatedSprite2D = $Skin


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


func when_collided(_body: Node2D) -> void:
	if can_move: Globals.add_dust(global_position)
