# Em Busca do Ovo Alienígena

Jogo de plataforma 2D *side-scrolling* em *pixel art* ambientado no sertão nordestino à noite, desenvolvido na **Godot Engine 4** para a disciplina de **Desenvolvimento de Jogos Digitais** (UFC – Campus Itapajé).

## Sobre o Jogo
Um fazendeiro atravessa a caatinga noturna enfrentando invasores alienígenas com sua baladeira e manobras de defesa. O jogador conta com **5 corações de vida** (sem itens de cura), pode coletar **15 artefatos opcionais** para pontuação e precisa derrotar os guardiões até alcançar o **16º item (Ovo Alienígena)** para vencer.

## Principais Recursos
* **Movimentação e Combate:** Pulo (*parkour*), ataque à distância com pedras (`class_name Pedra`) e postura de defesa contra lasers (`class_name Laser`).
* **Progressão de Inimigos:** Alien Normal (3 HP), Chefe Médio (20 HP) e Boss Grande (80 HP).
* **Cenário e Câmera:** Terreno construído com `TileMapLayer` + `AutoTile` (*Terrain Sets*), fundo em `ParallaxBackground`, `Camera2D` com limites configurados e abismo.
* **Interface e Telas:** HUD com corações e pontuação, trilha sonora de fundo em loop e telas de **Vitória** e **Game Over** com reinício.

## Controles
* **Mover:** Setas direcionais
* **Pular:** Seta para cima
* **Atacar (Baladeira):** Z
* **Defender:** X

## Como Executar
1. **No navegador (Itch.io):** [Jogar no Itch.io](https://igormatos00.itch.io/em-busca-do-ovo-alienigena-2)
2. **Localmente na Godot 4:**
   - Clone este repositório:
     ```bash
     git clone [https://github.com/igor-back-end/em-busca-do-ovo-alienigena-2.git](https://github.com/igor-back-end/em-busca-do-ovo-alienigena-2.git)
     ```
   - Abra o projeto na **Godot Engine 4** importando o arquivo `project.godot` e pressione **F5**.
## Créditos
* **Desenvolvimento:** Francisco Igor Lima Matos da Silva
* **Engine:** Godot Engine 4 (GDScript)
* **Assets Visuais:** Produzidos de forma autoral com auxílio de ferramentas de geração de imagem por IA.