class_name Bullet
extends Node2D

@onready var area_2d: Area2D = $Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $Area2D/AnimatedSprite2D

@export var speed : float = -2.0
@export var sinAmp : float = 20
@export var sinFreq : float = 0.04
@export var offset : float = 0

func _ready() -> void:
	animated_sprite_2d.flip_h = speed > 0

func _physics_process(delta: float) -> void:
	area_2d.position.y = sin(global_position.x * sinFreq) * sinAmp + offset
	global_position.x += speed

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
