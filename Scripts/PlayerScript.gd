class_name Player
extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -300.0
@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var game_controller: GameController = %GameController
@onready var timer: Timer = $Timer

var elevador : ElevatorScript  = null
var noElevador : bool = false:
	set(value):
		noElevador = value
		set_physics_process(!noElevador)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("Pular") and is_on_floor():
		if Input.is_action_pressed("Baixo"):
			global_position.y += 2
		else:
			velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("Esquerda", "Direita")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	updateSprite()

func updateSprite():
	if velocity == Vector2.ZERO:
		sprite.play("Idle")
	else:
		sprite.play("Run")
	if velocity.x > 0:
		sprite.flip_h = false
	elif velocity.x < 0:
		sprite.flip_h = true

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Cima") and elevador:
		elevador.entrarElevador(self)
		noElevador = true
	if event.is_action_pressed("Baixo")  and noElevador and elevador.podeSair:
		elevador.sairElevador()
		noElevador = false
		elevador = null

func _on_hurtbox_area_entered(area: Area2D) -> void:
	game_controller.got_hurt()
	area.get_parent().queue_free()
	takeHitAnimation()

func takeHitAnimation():
	var shaderMaterial : ShaderMaterial = sprite.material
	for i in range(3):
		shaderMaterial.set_shader_parameter("branco", true)
		timer.start()
		await timer.timeout
		shaderMaterial.set_shader_parameter("branco", false)
		timer.start()
		await timer.timeout
