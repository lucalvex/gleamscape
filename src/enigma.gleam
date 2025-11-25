import jogador 

// Representa um enigma/interação lógica que o jogador deve resolver 

// Cada enigma possui:
// - descricao: texto descritivo do enigma
// - solucao: string que representa a solução correta 
// - pistas: lista de dicas que podem ser mostradas ao jogador 
// - efeito função que modifica o jogador quando ele acerta 

pub type Enigma {
  Enigma(
    descricao: String,
    solucao: String,
    pistas: List(String),
    efeito: fn(jogador.Jogador) -> jogador.Jogador
  )
}

// Criar um novo enigma
pub fn novo_enigma(
  descricao: String,
  solucao: String,
  pistas: List(String),
  efeito: fn(jogador.Jogador)  -> jogador.Jogador
) -> Enigma {
  Enigma(descricao, solucao, pistas, efeito)
}

// Devolve as pistas do enigma 
pub fn obter_pistas(enigma: Enigma) -> List(String) {
  enigma.pistas
}

// Testa resolver enigma
// Se a resposta for igual à solução -> aplica o efeito 
// Caso contrário -> devolve o jogador sem alterações 
pub fn resolver(enigma: Enigma, resposta: String, jogador: jogador.Jogador) -> jogador.Jogador{
  case resposta == enigma.solucao {
    True -> enigma.efeito(jogador)
    False -> jogador
  }
}