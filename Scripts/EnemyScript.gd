extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var game_controller: GameController = %GameController

var SPEED = -100.0
const JUMP_VELOCITY = -400.0

var esquerda = -153
var direita = 780

var elevador : ElevatorScript = null:
	set(value):
		elevador = value
		if elevador:
			pensaEntrarElevador()

func pensaEntrarElevador():
	var chance = randf()
	if chance >= 0.35:
		elevador.entrarElevador(self)
		elevador.elevadorParou.connect(sairElevador)
		set_physics_process(false)

func sairElevador():
	elevador.sairElevador()
	elevador.elevadorParou.disconnect(sairElevador)
	set_physics_process(true)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	velocity.x = SPEED
	
	if global_position.x > direita and SPEED > 0:
		changeDir()
	elif global_position.x < esquerda and SPEED < 0:
		changeDir()
	
	move_and_slide()

func changeDir():
	SPEED = -SPEED
	sprite.flip_h = !sprite.flip_h
	global_position.y += 2

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		game_controller.fimDeJogo(true)
