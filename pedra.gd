class_name Pedra
extends Area2D

const VELOCIDADE = 450.0
var direcao: int = 1

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	body_entered.connect(_on_body_entered)
	$VisibleOnScreenNotifier2D.screen_exited.connect(queue_free)
	await get_tree().create_timer(1.5).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	position.x += direcao * VELOCIDADE * delta

func _on_area_entered(area: Area2D) -> void:
	if area.name == "Hurtbox" and area.get_parent().name != "Jogador":
		var alvo = area.get_parent()
		if alvo.has_method("levar_dano"):
			var dir_empurrao = sign(alvo.global_position.x - global_position.x)
			alvo.levar_dano(1, dir_empurrao)
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body is TileMap or body is TileMapLayer or body is StaticBody2D:
		queue_free()
