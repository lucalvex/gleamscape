import gleam/list

// Tipo que representa o jogador do jogo
// Carrega nome, inventário, pontos de vida e a localização atual
pub type Jogador {
  Jogador(
    nome: String,
    inventario: List(String),
    ponto_de_vida: Int,
    localizacao: String
  )
}

// Cria um novo jogador com:
// - inventário vazio 
// - 100 pontos de vida 
// - localização inicial fornecida 
pub fn novo_jogador(nome: String, inicio: String) -> Jogador {
  Jogador(nome, [], 100, inicio)
}

// Adiciona um item ao inventário do jogador 
// Retorna um NOVO jogador (imutabilidade)
pub fn adicionar_item(jogador: Jogador, item: String) -> Jogador {
  case jogador {
    Jogador(nome, inven, p_vida, loc) -> {
      Jogador(nome, list.append(inven, [item]), p_vida, loc)
    }    
  }
}

// Atualiza a localização do jogador
pub fn alterar_localizacao(jogador: Jogador, nova_loc: String) -> Jogador {
  case jogador {
    Jogador(nome, inven, p_vida, _) -> 
      Jogador(nome, inven, p_vida, nova_loc)
  }
}

// Aplica um efeito de pontos de vida (delta):
// delta > 0 -> cura | delta < 0 -> dano 
pub fn aplicar_efeito_pv(jogador: Jogador, delta: Int) -> Jogador {
  case jogador {
    Jogador(nome, inven, p_vida, loc) -> 
      Jogador(nome, inven, p_vida + delta, loc)
  }
}