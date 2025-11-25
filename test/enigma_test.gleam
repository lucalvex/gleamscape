import enigma
import jogador
import gleeunit/should

// TESTE: criar um novo enigma 
pub fn novo_enigma_examples() {
  let eng = enigma.novo_enigma(
    "Qual a senha?",
    "1234",
    ["Primeiro número é 1", "Tem quatro dígitos"],
    fn(j) { j }, // efeito neutro
  )

  eng.descricao |> should.equal("Qual a senha?")
  eng.solucao |> should.equal("1234")
  eng.pistas |> should.equal(["Primeiro número é 1", "Tem quatro dígitos"])
}

// TESTE: obter pistas 
pub fn pistas_examples() {
  let eng = enigma.novo_enigma(
    "Qual a senha?",
    "1234",
    ["dica A", "dica B"],
    fn(j) { j },
  )

  enigma.obter_pistas(eng) |> should.equal(["dica A", "dica B"])
}

// TESTE: resolver enigma com resposta correta 
pub fn resolver_correto_examples() {
  let j = jogador.novo_jogador("Lucas", "Entrada")

  // Enigma que cura 20 de vida quando resolvido 
  let eng = enigma.novo_enigma(
    "Quanto que é 2 + 2?",
    "4",
    ["É uma conta simples."],
    fn(j) { jogador.aplicar_efeito_pv(j, 20) },
  )

  let j2 = enigma.resolver(eng, "4", j)

  j2.ponto_de_vida |> should.equal(120)
}

// TESTE: resolver enigma com resposta errada 
pub fn resolver_errado_examples() {
  let j = jogador.novo_jogador("Lucas", "Entrada")

  let eng = enigma.novo_enigma(
    "Quanto que é 5 + 5?",
    "10",
    ["É maior que 9."],
    fn(j) { jogador.aplicar_efeito_pv(j, 50) },
  )

  let j2 = enigma.resolver(eng, "8", j)

  j2.ponto_de_vida |> should.equal(100)
}

pub fn main() {
  novo_enigma_examples()
  pistas_examples()
  resolver_correto_examples()
  resolver_errado_examples()
}
