import gleeunit
import gleeunit/should
import jogo
import menu

pub fn main() {
  gleeunit.main()
}

// --- TESTE DE INTEGRAÇÃO (PLAYTHROUGH) ---

pub fn jogo_completo_vitoria_test() {
  // 1. Início
  let s0 = jogo.inicializar()

  // 2. Viajar para o Futuro
  let s1 = menu.m2(s0, "Futuro")

  // Verifica se chegou
  s1.jogador.localizacao
  |> should.equal("Futuro")

  // 3. Pegar o Capacitor de Fluxo
  let s2 = menu.m3(s1, "CapacitorFluxo")

  // 4. Voltar para o Laboratório
  let s3 = menu.m2(s2, "Laboratório")

  // Verifica se voltou
  s3.jogador.localizacao
  |> should.equal("Laboratório")

  // 5. Tentar consertar a máquina (Win Condition)
  let s_final = menu.m4(s3, "CapacitorFluxo")

  // Verifica se o status mudou para Vitoria
  s_final.status
  |> should.equal(jogo.Vitoria)
}

pub fn jogo_tentativa_falha_test() {
  // Tentar consertar a máquina sem ter ido buscar o item
  let s0 = jogo.inicializar()

  // Tenta usar um item que não tem ou que não existe
  let s_falha = menu.m4(s0, "CapacitorFluxo")

  // O status deve continuar Jogando (não venceu)
  s_falha.status
  |> should.equal(jogo.Jogando)
}
