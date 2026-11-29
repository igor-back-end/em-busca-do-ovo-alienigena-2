extends CanvasLayer

@onready var label_vida: Label = $LabelVida
@onready var label_pontos: Label = $LabelPontos

func _ready() -> void:
	add_to_group("hud")

func atualizar_vida(valor: int) -> void:
	var vidas = max(valor, 0)
	label_vida.text = "❤️".repeat(vidas)

func atualizar_pontos(valor: int) -> void:
	label_pontos.text = "Artefatos coletados: " + str(valor) + "/15"
