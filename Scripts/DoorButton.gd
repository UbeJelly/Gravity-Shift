extends Node2D


@export var next_level: PackedScene
@onready var door: AnimatedSprite2D = $Door
@onready var portal: Area2D = $Door/Portal
@onready var button: AnimatedSprite2D = $Button
@onready var detector: Area2D = $Button/Detector
@onready var opensfx: AudioStreamPlayer = $OpenSFX
@onready var pressfx: AudioStreamPlayer = $PressFX
var portal_active := false	


func _init() -> void:
	Globals.door = self


func _ready() -> void:
	Globals.portal = self.door
	self.portal.monitoring = portal_active


func change_level() -> void:
	if next_level: get_tree().call_deferred("change_scene_to_packed", next_level)


func _Player_entered_Portal(_body: Node2D) -> void:
	Globals.player_enters_portal()


func Button_pressed(_body: Node2D) -> void:
	self.detector.set_deferred("monitoring", false)
	self.portal.monitoring = true
	self.button.play("pressed")
	self.door.play("open")
	self.opensfx.play()
	self.pressfx.play()
