import ambiente
import enigma
import gleam/dict.{type Dict}
import gleam/list
import jogador
import objeto

// --- TIPOS ---

pub type StatusJogo {
  Jogando
  Vitoria
  Derrota
}

pub type EstadoJogo {
  EstadoJogo(
    jogador: jogador.Jogador,
    mundo: Dict(String, ambiente.Ambiente),
    status: StatusJogo,
    log: List(String),
  )
}

// --- INICIALIZAÇÃO (MÁQUINA DO TEMPO: GRÉCIA & FUTURO) ---

pub fn inicializar() -> EstadoJogo {
  // 1. Criar Jogador
  let player = jogador.novo_jogador("Viajante", "Laboratório")

  // 2. Objetos
  // Laboratório
  let obj_fusivel =
    objeto.novo_objeto(
      "FusivelQueimado",
      "Queimado. Precisa ser trocado.",
      "quebrado",
      fn(j) { j },
    )

  // Futuro (Simplificado)
  let obj_capacitor =
    objeto.novo_objeto(
      "CapacitorFluxo",
      "Uma caixa de energia pulsante.",
      "intacto",
      fn(j) { jogador.adicionar_item(j, "CapacitorFluxo") },
    )

  // Grécia Antiga (Substituindo Jurássico)
  let obj_caixa =
    objeto.novo_objeto(
      "CaixaDePandora",
      "Uma caixa ornamentada. Vozes saem dela.",
      "fechada",
      fn(j) {
        // Abrir a caixa dá dano (maldição)
        jogador.aplicar_efeito_pv(j, -30)
      },
    )

  // 3. Enigmas
  let enigma_conserto =
    enigma.novo_enigma(
      "A Máquina precisa de energia estável (CapacitorFluxo) para funcionar.",
      "CapacitorFluxo",
      [
        "O capacitor está em um tempo onde a tecnologia reina.",
        "Busque no Futuro.",
      ],
      fn(j) { j },
    )

  // 4. Ambientes
  let lab =
    ambiente.novo_ambiente(
      "Laboratório",
      "O laboratório central. A Máquina do Tempo fumega no centro.",
      [obj_fusivel],
      ["Grécia Antiga", "Futuro"],
      [enigma_conserto],
    )

  let grecia =
    ambiente.novo_ambiente(
      "Grécia Antiga",
      "Colunas de mármore branco sob um céu azul. Filósofos debatem ao longe.",
      [obj_caixa],
      ["Laboratório"],
      [],
    )

  let futuro =
    ambiente.novo_ambiente(
      "Futuro",
      "Carros voadores e hologramas gigantes. Tudo é cromado.",
      [obj_capacitor],
      ["Laboratório"],
      [],
    )

  // Montar o Mundo
  let mundo =
    dict.from_list([
      #("Laboratório", lab),
      #("Grécia Antiga", grecia),
      #("Futuro", futuro),
    ])

  EstadoJogo(player, mundo, Jogando, ["Simulação iniciada."])
}

// --- FUNÇÕES DO MOTOR (ENGINE) ---

pub fn mover(estado: EstadoJogo, destino: String) -> EstadoJogo {
  let player = estado.jogador

  case dict.get(estado.mundo, player.localizacao) {
    Ok(sala_atual) -> {
      case list.contains(sala_atual.saidas, destino) {
        True -> {
          let novo_player = jogador.alterar_localizacao(player, destino)
          EstadoJogo(..estado, jogador: novo_player, log: [
            "Viajou para: " <> destino,
          ])
        }
        False -> EstadoJogo(..estado, log: ["Destino inválido: " <> destino])
      }
    }
    Error(_) -> estado
  }
}

pub fn interagir(estado: EstadoJogo, nome_objeto: String) -> EstadoJogo {
  let player = estado.jogador

  case dict.get(estado.mundo, player.localizacao) {
    Ok(sala) -> {
      let objeto_encontrado =
        list.find(sala.objetos, fn(o) { o.nome == nome_objeto })
      case objeto_encontrado {
        Ok(obj) -> {
          let novo_player = objeto.interagir(obj, player)
          EstadoJogo(..estado, jogador: novo_player, log: [
            "Interagiu com: " <> nome_objeto,
          ])
        }
        Error(_) -> EstadoJogo(..estado, log: ["Objeto não existe aqui."])
      }
    }
    Error(_) -> estado
  }
}

pub fn usar_item(estado: EstadoJogo, item_nome: String) -> EstadoJogo {
  let player = estado.jogador

  // 1. VERIFICAÇÃO DE POSSE: O jogador tem o item?
  case list.contains(player.inventario, item_nome) {
    False -> {
      EstadoJogo(..estado, log: ["Você não possui o item: " <> item_nome])
    }

    True -> {
      // 2. Se tem o item, tenta usar na sala atual
      case dict.get(estado.mundo, player.localizacao) {
        Ok(sala) -> {
          case sala.enigmas {
            [primeiro, ..] -> {
              case item_nome == primeiro.solucao {
                True -> {
                  // Regra de Vitória: Tem que ser no Laboratório
                  case player.localizacao == "Laboratório" {
                    True ->
                      EstadoJogo(..estado, status: Vitoria, log: [
                        "Máquina consertada!",
                      ])
                    False ->
                      EstadoJogo(..estado, log: ["Item correto, lugar errado."])
                  }
                }
                False ->
                  EstadoJogo(..estado, log: ["Este item não funciona aqui."])
              }
            }
            [] -> EstadoJogo(..estado, log: ["Não há o que consertar aqui."])
          }
        }
        Error(_) -> estado
      }
    }
  }
}
