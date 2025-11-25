import ambiente
import objeto
import enigma
import gleam/list
import gleam/string
import gleeunit/should

// TESTE: criação básica do ambiente 
pub fn novo_ambiente_examples() {
  let amb = ambiente.novo_ambiente(
    "Sala Inicial",
    "Uma sala simples.",
    [],
    ["Corredor"],
    [],
  )

  amb.nome |> should.equal("Sala Inicial")
  amb.descricao |> should.equal("Uma sala simples.")
  amb.saidas |> should.equal(["Corredor"])
  amb.objetos |> should.equal([])
  amb.enigmas |> should.equal([])
}

// TESTE: adicionar objeto
pub fn adicionar_objeto_examples() {
  let amb = ambiente.novo_ambiente("A", "Desc", [], [], [])

  let obj = objeto.Objeto(
    "Chave",
    "Uma chave velha.",
    fn(j) { j },
    "normal",
  )

  let amb2 = ambiente.adicionar_objeto(amb, obj)

  list.length(amb2.objetos) |> should.equal(1)

  case amb2.objetos {
    [p, ..] -> {
      p.nome |> should.equal("Chave")
      p.descricao |> should.equal("Uma chave velha.")
    }
    _ -> {
      // fallback impossível, mas mantido
      [] |> should.equal([])
    }
  }
}

// TESTE: adicionar saída 
pub fn adicionar_saida_examples() {
  let amb = ambiente.novo_ambiente("A", "Desc", [], [], [])
  let amb2 = ambiente.adicionar_saida(amb, "Corredor")

  amb2.saidas |> should.equal(["Corredor"])
}

// TESTE: adicionar enigma 
pub fn adicionar_enigma_examples() {
  let amb = ambiente.novo_ambiente("A", "Desc", [], [], [])

  let eng = enigma.Enigma(
    "Qual a resposta?",
    "42",
    ["É famosa..."],
    fn(j) { j },
  )

  let amb2 = ambiente.adicionar_enigma(amb, eng)

  list.length(amb2.enigmas) |> should.equal(1)

  case amb2.enigmas {
    [p, ..] -> {
      p.solucao |> should.equal("42")
      p.descricao |> should.equal("Qual a resposta?")
    }
    _ -> {
      [] |> should.equal([])
    }
  }
}

// TESTE: testar explorar 
pub fn explorar_examples() {
  let amb = ambiente.novo_ambiente(
    "Sala Inicial",
    "Uma sala vazia.",
    [],
    ["Porta"],
    [],
  )

  let texto = ambiente.explorar(amb)

  string.contains(texto, "Uma sala vazia.") |> should.be_true
  string.contains(texto, "Saídas") |> should.be_true
}

pub fn main() {
  novo_ambiente_examples()
  adicionar_objeto_examples()
  adicionar_saida_examples()
  adicionar_enigma_examples()
  explorar_examples()
}
