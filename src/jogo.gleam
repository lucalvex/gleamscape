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

// --- INICIALIZAÇÃO ---

pub fn inicializar() -> EstadoJogo {
  let player = jogador.novo_jogador("Viajante", "Laboratório")

  // Objetos
  let obj_fusivel =
    objeto.novo_objeto(
      "FusivelQueimado",
      "Queimado. Inútil.",
      "quebrado",
      fn(j) { j },
    )

  let obj_capacitor =
    objeto.novo_objeto(
      "CapacitorFluxo",
      "Brilha com energia.",
      "intacto",
      fn(j) { jogador.adicionar_item(j, "CapacitorFluxo") },
    )

  let obj_caixa =
    objeto.novo_objeto(
      "CaixaDePandora",
      "Sussurros saem dela.",
      "fechada",
      fn(j) {
        jogador.aplicar_efeito_pv(j, -30)
        // Dano ao tocar
      },
    )

  // Enigmas
  let enigma_conserto =
    enigma.novo_enigma(
      "A máquina precisa de um CapacitorFluxo.",
      "CapacitorFluxo",
      ["Busque no futuro."],
      fn(j) { j },
    )

  // Ambientes
  let lab =
    ambiente.novo_ambiente(
      "Laboratório",
      "Máquina do Tempo (Quebrada).",
      [obj_fusivel],
      ["Grécia Antiga", "Futuro"],
      [enigma_conserto],
    )

  let grecia =
    ambiente.novo_ambiente(
      "Grécia Antiga",
      "Templo de Zeus.",
      [obj_caixa],
      ["Laboratório"],
      [],
    )

  let futuro =
    ambiente.novo_ambiente(
      "Futuro",
      "Cyberpunk 2077.",
      [obj_capacitor],
      ["Laboratório"],
      [],
    )

  let mundo =
    dict.from_list([
      #("Laboratório", lab),
      #("Grécia Antiga", grecia),
      #("Futuro", futuro),
    ])

  EstadoJogo(player, mundo, Jogando, ["Simulação iniciada."])
}

// --- API FUNCIONAL ---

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
        False ->
          EstadoJogo(..estado, log: ["Caminho bloqueado para: " <> destino])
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

  // Verifica se tem o item
  case list.contains(player.inventario, item_nome) {
    False -> EstadoJogo(..estado, log: ["Você não tem o item: " <> item_nome])
    True -> {
      case dict.get(estado.mundo, player.localizacao) {
        Ok(sala) -> {
          case sala.enigmas {
            [primeiro, ..] -> {
              case item_nome == primeiro.solucao {
                True -> {
                  case player.localizacao == "Laboratório" {
                    True ->
                      EstadoJogo(..estado, status: Vitoria, log: [
                        "VITÓRIA! Linha do tempo restaurada.",
                      ])
                    False -> EstadoJogo(..estado, log: ["Nada aconteceu."])
                  }
                }
                False -> EstadoJogo(..estado, log: ["Item errado."])
              }
            }
            [] -> EstadoJogo(..estado, log: ["Nada para consertar aqui."])
          }
        }
        Error(_) -> estado
      }
    }
  }
}
