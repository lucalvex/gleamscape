import jogador
import gleeunit/should

// TESTE: criação de jogador 
pub fn novo_jogador_example() {
  let j1 = jogador.novo_jogador("Lucas", "Entrada")

  j1.nome |> should.equal("Lucas")
  j1.localizacao |> should.equal("Entrada")
  j1.ponto_de_vida |> should.equal(100)
  j1.inventario |> should.equal([])
}

// TESTE: adicionar item 
pub fn adicionar_item_examples() {
  let j1 = jogador.novo_jogador("Lucas", "Entrada")
  let j2 = jogador.adicionar_item(j1, "Chave")

  j2.inventario |> should.equal(["Chave"])
}

// TESTE: altera localização
pub fn alterar_localizacao_examples() {
  let j1 = jogador.novo_jogador("Lucas", "Entrada")
  let j2 = jogador.alterar_localizacao(j1, "Corredor")

  j2.localizacao |> should.equal("Corredor")
}

// TESTE: aplicar efeito no ponto de vida 
pub fn aplicar_efeito_pv_examples() {
  let j1 = jogador.novo_jogador("Lucas", "Entrada")
  let j2 = jogador.aplicar_efeito_pv(j1, -20)

  j2.ponto_de_vida |> should.equal(80)
}

pub fn main() {
  novo_jogador_example()
  adicionar_item_examples()
  alterar_localizacao_examples()
  aplicar_efeito_pv_examples()
}
