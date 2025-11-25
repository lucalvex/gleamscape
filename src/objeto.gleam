import jogador 

// O tipo objeto representa um objeto interagível dentro de um
// ambiente do jogo

// Cada objeto possui: 
// - nome: nome visível pelo jogador 
// - descricao: texto explicando o que é o objeto 
// - interacao: função que recebe um Jogador e devolve outro Jogador (efeito)
// - estado: texto simples representando se está "fechado", "aberto", "quebrado" ... etc

// Esse tipo segue o modelo funcional: objetos nãp têm mutação, tudo retorna valores novos.

pub type Objeto {
  Objeto(
    nome: String,
    descricao: String,
    interacao: fn(jogador.Jogador) -> jogador.Jogador,
    estado: String
  )
}

// Criar um novo objeto 
pub fn novo_objeto(
  nome: String,
  descricao: String,
  estado: String,
  interacao: fn(jogador.Jogador) -> jogador.Jogador,
) -> Objeto {
  Objeto(nome, descricao, interacao, estado)
}

// Executar a interação do objeto com o jogador 
pub fn interagir(obj: Objeto, jogador: jogador.Jogador) -> jogador.Jogador {
  obj.interacao(jogador)
}

// Alterar o estado do objeto, retornando um novo objeto
pub fn alterar_estado(obj: Objeto, novo_estado: String) -> Objeto {
  case obj {
    Objeto(nome, desc, inter, _) -> {
      Objeto(nome, desc, inter, novo_estado)
    }
  }
}
