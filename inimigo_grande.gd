extends CharacterBody2D

const CENA_LASER = preload("res://laser.tscn")
const VELOCIDADE = 20
const GRAVIDADE = 980.0

var direcao: int = 1
var vida: int = 80
var levando_dano: bool = false
var knockback_timer: float = 0.0
var atirando: bool = false
var contra_atacar: bool = false

@export var fator_escala_ataque: float = 0.75 
@onready var detector_jogador: RayCast2D = $DetectorJogador
@onready var ponto_tiro: Marker2D = $PontoTiro
@onready var timer_tiro: Timer = $TimerTiro
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var detector_chao: RayCast2D = $DetectorChao
@onready var hitbox: Area2D = $Hitbox
@export var forca_knockback: float = 250.0
@export var tempo_knockback: float = 0.15

var escala_padrao: Vector2

func _ready() -> void:
	escala_padrao = $AnimatedSprite2D.scale
	hitbox.area_entered.connect(_on_hitbox_area_entered)
	anim.animation_finished.connect(_on_animation_finished)
	anim.play("walk")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVIDADE * delta

	if knockback_timer > 0:
		knockback_timer -= delta
		velocity.x = move_toward(velocity.x, 0, forca_knockback * delta * 6)
		move_and_slide()
		return
		
	if levando_dano:
		velocity.x = 0
		move_and_slide()
		return
		
	if contra_atacar and not atirando:
		contra_atacar = false
		atirar()
		return
		
	if atirando:
		velocity.x = 0
		move_and_slide()
		return

	if detector_jogador.is_colliding():
		var alvo = detector_jogador.get_collider()
		if alvo and alvo.name == "Jogador":
			velocity.x = 0
			move_and_slide()
			if timer_tiro.is_stopped():
				atirar()
			return

	if is_on_wall() or (is_on_floor() and not detector_chao.is_colliding()):
		virar()

	velocity.x = direcao * VELOCIDADE
	move_and_slide()

func virar() -> void:
	direcao *= -1
	anim.flip_h = direcao < 0
	detector_chao.position.x = abs(detector_chao.position.x) * direcao
	detector_jogador.target_position.x = abs(detector_jogador.target_position.x) * direcao
	ponto_tiro.position.x = abs(ponto_tiro.position.x) * direcao

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.name == "Hurtbox" and area.get_parent().name == "Jogador":
		var alvo = area.get_parent()
		if alvo.has_method("levar_dano"):
			alvo.levar_dano(1)

func levar_dano(quantidade: int = 1, direcao_empurrao: float = 0.0) -> void:
	vida -= quantidade
	velocity.x = direcao_empurrao * forca_knockback
	knockback_timer = tempo_knockback
	levando_dano = true
	anim.play("hurt")
	if vida <= 0:
		queue_free()
		return
		
	$AnimatedSprite2D.scale = escala_padrao

	if direcao_empurrao != 0 and direcao == direcao_empurrao:
		virar()

	if vida > 0:
		contra_atacar = true

func _on_animation_finished() -> void:
	if anim.animation == "hurt":
		levando_dano = false
		anim.play("walk")
		
func atirar() -> void:
	atirando = true
	timer_tiro.start()
	$AnimatedSprite2D.scale = escala_padrao * fator_escala_ataque
	$AnimatedSprite2D.play("attack")
	
	
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.scale = escala_padrao
	
	if not levando_dano:
		var laser: Laser = CENA_LASER.instantiate()
		laser.global_position = ponto_tiro.global_position
		laser.direcao = direcao
		get_parent().add_child(laser)
	
	atirando = false
	$AnimatedSprite2D.play("walk")
