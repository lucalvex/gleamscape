import objeto
import jogador
import gleeunit/should

// TESTE: criar um novo objeto
pub fn novo_objeto_examples() {
  let obj = objeto.novo_objeto(
    "Baú",
    "Um baú antigo",
    "fechado",
    fn(j) { j }, // interação neutra
  )

  obj.nome |> should.equal("Baú")
  obj.descricao |> should.equal("Um baú antigo")
  obj.estado |> should.equal("fechado")
}

// TESTE: interação do objeto com o jogador 
pub fn interagir_examples() {
  let j = jogador.novo_jogador("Lucas", "Sala")

  let obj = objeto.novo_objeto(
    "Poção",
    "Uma poção brilhante",
    "cheia",
    fn(j) { jogador.aplicar_efeito_pv(j, 10) },
  )

  let j2 = objeto.interagir(obj, j)

  j2.ponto_de_vida |> should.equal(110)
}

// TESTE: alterar estado 
pub fn alterar_estado_example() {
  let obj = objeto.novo_objeto(
    "Baú",
    "Um baú antigo",
    "fechado",
    fn(j) { j }, // interação neutra
  )

  let obj2 = objeto.alterar_estado(obj, "aberto")

  obj2.estado |> should.equal("aberto")
}

pub fn main() {
  novo_objeto_examples()
  interagir_examples()
  alterar_estado_example()
}
