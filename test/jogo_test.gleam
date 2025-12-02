import gleeunit
import gleeunit/should
import jogo
import menu

pub fn main() {
  gleeunit.main()
}

// Teste de cenário: Grécia Antiga existe
pub fn grecia_existe_test() {
  let s = jogo.inicializar()
  let s_grecia = jogo.mover(s, "Grécia Antiga")
  s_grecia.jogador.localizacao
  |> should.equal("Grécia Antiga")
}

// Teste de interação perigosa (Caixa de Pandora)
pub fn caixa_pandora_dano_test() {
  let s = jogo.inicializar()
  let s_grecia = jogo.mover(s, "Grécia Antiga")

  // Vida inicial é 100
  s_grecia.jogador.ponto_de_vida
  |> should.equal(100)

  // Tocar na caixa tira 30 de vida
  let s_dano = jogo.interagir(s_grecia, "CaixaDePandora")
  s_dano.jogador.ponto_de_vida
  |> should.equal(70)
}

// Teste funcional do menu m2 (Navegação)
pub fn menu_navegacao_test() {
  let s0 = jogo.inicializar()

  // m2 deve retornar um novo estado com local atualizado
  let s1 = menu.m2(s0, "Futuro")

  s1.jogador.localizacao
  |> should.equal("Futuro")
}
