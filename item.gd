extends Area2D

@export var pontos: int = 1
@export var textura: Texture2D
@export var ovo_final: bool = false

var tempo: float = 0.0
var y_inicial: float

func _ready() -> void:
	if textura:
		$Sprite2D.texture = textura
	y_inicial = position.y
	body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	tempo += delta * 4.0
	position.y = y_inicial + sin(tempo) * 4.0

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Jogador":
		if ovo_final:
			get_tree().call_deferred("change_scene_to_file", "res://vitoria.tscn")
		else:
			if body.has_method("ganhar_pontos"):
				body.ganhar_pontos(pontos)
			queue_free()
