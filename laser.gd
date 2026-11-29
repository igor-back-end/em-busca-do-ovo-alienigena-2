class_name Laser
extends Area2D

var velocidade: float = 400.0
var direcao: int = 1

func _ready() -> void:
	$Sprite2D.flip_h = direcao < 0
	await get_tree().create_timer(1.5).timeout
	queue_free()

func _physics_process(delta: float) -> void:
	position.x += velocidade * direcao * delta

func _on_body_entered(body: Node2D) -> void:
	if "Inimigo" in body.name:
		return
	if body.name == "Jogador" and body.has_method("levar_dano"):
		body.levar_dano(1)
	queue_free()

func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
