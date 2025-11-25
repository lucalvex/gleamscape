import gleam/list
import gleam/string
import objeto 
import enigma 

// Representa uma sala/ambiente do Escape Room.

// Cada ambiente possui:
// - nome: nome único
// - descricao: texto exibido ao jogador
// - objetos: lista de objetos interagíveis
// - saidas: lista de nomes de ambientes possíveis para onde o jogador pode ir
// - enigmas: lista de enigmas que pertencem ao ambiente

pub type Ambiente {
  Ambiente(
    nome: String,
    descricao: String,
    objetos: List(objeto.Objeto),
    saidas: List(String),
    enigmas: List(enigma.Enigma)
  )
}

// Criar um novo ambiente
pub fn novo_ambiente(
  nome: String,
  descricao: String,
  objetos: List(objeto.Objeto),
  saidas: List(String),
  enigmas: List(enigma.Enigma),
) -> Ambiente {
  Ambiente(nome, descricao, objetos, saidas, enigmas)
}

// Adicionar um objeto ao ambiente 
// Retorna um novo ambiente com o objeto incluso (imutabilidade)
pub fn adicionar_objeto(amb: Ambiente, obj: objeto.Objeto) -> Ambiente {
  case amb {
    Ambiente(nome, descricao, objs, saidas, enigmas) -> {
      Ambiente(nome, descricao, list.append(objs, [obj]), saidas, enigmas)
    }
  }
}

// Adicionar uma saída ao ambiente 
pub fn adicionar_saida(amb: Ambiente, destino: String) -> Ambiente {
  case amb {
    Ambiente(nome, descricao, objs, saidas, enigmas) -> {
      Ambiente(nome, descricao, objs, list.append(saidas, [destino]), enigmas)
    }
  }
}

// Adicionar um enigma ao ambiente 
pub fn adicionar_enigma(amb: Ambiente, enigma: enigma.Enigma) -> Ambiente {
  case amb {
    Ambiente(nome, descricao, objs, saidas, enigmas) -> {
      Ambiente(nome, descricao, objs, saidas, list.append(enigmas, [enigma]))
    }
  }
}

// Explorar o ambiente: retorna o texto para exibição
pub fn explorar(amb: Ambiente) -> String {
  let nomes_objs = list.map(amb.objetos, fn(obj) { obj.nome })
  let texto_objs = string.join(nomes_objs, ", ")
  let text_saidas = string.join(amb.saidas, ", ")

  // Montar a descrição final 
  string.join([
    amb.descricao,
    "\nObjetos: " <> texto_objs,
    "\nSaídas: " <> text_saidas,
  ], "\n")
}