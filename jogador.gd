extends CharacterBody2D

const VELOCIDADE = 200.0
const FORCA_PULO = -420.0
const GRAVIDADE = 980.0
const CENA_PEDRA = preload("res://pedra.tscn")

var vida: int = 5
var pontos: int = 0
var atacando: bool = false
var defendendo: bool = false
var levando_dano: bool = false


@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var ponto_tiro: Marker2D = $PontoTiro
@onready var escala_padrao: Vector2 = anim.scale

func _ready() -> void:
	anim.animation_finished.connect(_on_animation_finished)

func _physics_process(delta: float) -> void:
	if global_position.y > 1000:
		get_tree().call_deferred("change_scene_to_file", "res://game_over.tscn")
	if not is_on_floor():
		velocity.y += GRAVIDADE * delta

	if levando_dano:
		move_and_slide()
		return

	defendendo = Input.is_action_pressed("defender") and is_on_floor() and not atacando

	if Input.is_action_just_pressed("atacar") and not atacando and not defendendo and not levando_dano:
		atacando = true
		anim.play("attack")
		atirar_pedra()

	if Input.is_action_just_pressed("ui_up") and is_on_floor() and not defendendo and not atacando:
		velocity.y = FORCA_PULO

	var direcao := Input.get_axis("ui_left", "ui_right")
	
	if defendendo or atacando:
		velocity.x = move_toward(velocity.x, 0, VELOCIDADE)
	elif direcao != 0:
		velocity.x = direcao * VELOCIDADE
		anim.flip_h = direcao < 0
		ponto_tiro.position.x = abs(ponto_tiro.position.x) * (-1 if anim.flip_h else 1)
	else:
		velocity.x = move_toward(velocity.x, 0, VELOCIDADE)

	move_and_slide()
	atualizar_animacao(direcao)

func atualizar_animacao(direcao: float) -> void:
	if anim.animation == "attack":
		anim.scale = escala_padrao * 0.46
	elif anim.animation == "hurt":
		anim.scale = escala_padrao * 0.9
	else:
		anim.scale = escala_padrao

	if levando_dano:
		if anim.animation != "hurt":
			anim.play("hurt")
		return

	if atacando:
		return

	if defendendo:
		anim.play("defend")
	elif not is_on_floor():
		anim.play("jump")
	elif direcao != 0:
		anim.play("walk")
	else:
		anim.play("idle")

func levar_dano(quantidade: int = 1) -> void:
	if defendendo or levando_dano:
		return
	vida -= quantidade
	get_tree().call_group("hud", "atualizar_vida", vida)
	levando_dano = true
	atacando = false
	anim.play("hurt")
	anim.scale = escala_padrao * 0.9
	
	if vida <= 0:
		get_tree().call_deferred("change_scene_to_file", "res://game_over.tscn")
		return
		
	await get_tree().create_timer(0.35).timeout
	levando_dano = false
	anim.scale = escala_padrao

func _on_animation_finished() -> void:
	if anim.animation == "attack":
		atacando = false
		
func atirar_pedra() -> void:
	var pedra: Pedra = CENA_PEDRA.instantiate()
	var dir = -1 if anim.flip_h else 1
	pedra.direcao = dir
	ponto_tiro.position.x = abs(ponto_tiro.position.x) * dir
	pedra.global_position = ponto_tiro.global_position
	get_tree().current_scene.add_child(pedra)
	
func ganhar_pontos(valor: int) -> void:
	pontos += valor
	get_tree().call_group("hud", "atualizar_pontos", pontos)
	print("Artefatos coletados: ", pontos , "/15")
