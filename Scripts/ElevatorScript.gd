class_name ElevatorScript
extends Area2D

signal elevadorParou
@export var podeSair : bool = false:
	set(value):
		podeSair = value
		if podeSair:
			elevadorParou.emit()

var objetoNoElevador : Node2D = null
@onready var remote_transform: RemoteTransform2D = $RemoteTransform2D

func _ready() -> void:
	body_entered.connect(avisarQuePodeEntrar)
	body_exited.connect(avisarQueNaoPodeEntrar)

func avisarQuePodeEntrar(body : Node2D):
	if body is CharacterBody2D:
		body.elevador = self as ElevatorScript

func avisarQueNaoPodeEntrar(body : Node2D):
	if body is CharacterBody2D:
		body.elevador = null

func entrarElevador(objeto : Node2D):
	if objetoNoElevador:
		return
	objetoNoElevador = objeto
	remote_transform.remote_path = objeto.get_path()

func sairElevador():
	if !podeSair:
		return
	remote_transform.remote_path = ""
	objetoNoElevador = null
