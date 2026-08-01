extends Node2D


@onready var door: AnimatedSprite2D = $Door
@onready var lever: AnimatedSprite2D = $Lever
@onready var detector: Area2D = $Lever/Detector
@onready var wall: StaticBody2D = $Door/Wall
@onready var doorsfx: AudioStreamPlayer = $DoorSFX
@onready var switchsfx: AudioStreamPlayer = $SwitchSFX


func Lever_switched(body: Node2D) -> void:
	if body.global_position.y < self.lever.global_position.y:
		if self.lever.animation == "close" or self.lever.animation == "default":
			self.wall.collision_layer = 0
			self.wall.collision_mask = 0
			self.lever.play("open")
			self.door.play("open")
			self.doorsfx.play()
			self.switchsfx.play()
	elif body.global_position.y > self.lever.global_position.y:
		if self.lever.animation == "open":
			self.wall.collision_layer = 8
			self.wall.collision_mask = 21
			self.lever.play("close")
			self.door.play("close")
			self.doorsfx.play()
			self.switchsfx.play()
