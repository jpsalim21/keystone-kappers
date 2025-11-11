class_name GameController
extends Node

@onready var player: Player = $"../Player"

var andarDoPlayer : int:
	get():
		if player.global_position.y < -62:
			return 3
		elif player.global_position.y < 18:
			return 2
		return 1

var alturaSpawnObjetos : float:
	get():
		var andar = andarDoPlayer
		if andar == 1:
			return 64
		elif andar == 2:
			return -16
		return -96

var minTime : float = 2.0
var maxTime : float = 4.0
@onready var timer: Timer = $Timer
const BULLETS = [
	preload("res://Cenas/bullet.tscn"),
	preload("res://Cenas/BulletNoSin.tscn")
]
@onready var camera: Camera2D = $"../Camera2D"

func setTimer():
	var newTime = randf_range(minTime, maxTime)
	timer.start(newTime)

func spawnBullet():
	if not rodando:
		return
	var altura = alturaSpawnObjetos
	var sinal = 1
	if andarDoPlayer % 2 == 0:
		sinal = -1
	var pos : Vector2 = Vector2(400 * sinal + camera.global_position.x, altura)
	var bulletScene : PackedScene = BULLETS.pick_random()
	var newBullet : Bullet = bulletScene.instantiate() as Bullet
	newBullet.speed *= sinal
	add_child(newBullet)
	newBullet.global_position = pos
	setTimer()

@export var gameTime : float = 80
@onready var label: Label = $"../CanvasLayer/Panel/Label"
var rodando : bool = true:
	set(value):
		if value == false:
			set_process(false)

func _ready() -> void:
	timer.timeout.connect(spawnBullet)
	setTimer()

func _process(delta: float) -> void:
	gameTime -= delta
	label.text = str(int(gameTime))
	if gameTime <= 0:
		fimDeJogo(false)

@onready var menu_final: MarginContainer = $"../CanvasLayer/MenuFinal"

func fimDeJogo(playerGanhou : bool):
	menu_final.aparecer(playerGanhou)
	rodando = false

func got_hurt():
	gameTime -= 10
