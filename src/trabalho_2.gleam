import gleam/io
import jogo
import menu

pub fn main() {
  io.println("==========================================")
  io.println("INICIANDO SIMULAÇÃO: MÁQUINA DO TEMPO")
  io.println("==========================================")

  // 1. Início do Jogo
  let s0 = jogo.inicializar()

  // O jogador olha em volta (m1)
  let s0 = menu.m1(s0)

  // 2. Tenta ir para a Grécia (m2)
  let s1 = menu.m2(s0, "Grécia Antiga")

  // Olha em volta na Grécia (m1)
  let s1 = menu.m1(s1)

  // Tenta mexer na Caixa de Pandora (m3) - Isso vai dar dano
  let s2 = menu.m3(s1, "CaixaDePandora")

  // Foge de volta para o Laboratório (m2)
  let s3 = menu.m2(s2, "Laboratório")

  // 3. Vai para o Futuro buscar a peça (m2)
  let s4 = menu.m2(s3, "Futuro")
  menu.m1(s4)
  // Olha o futuro

  // Pega o Capacitor (m3)
  let s5 = menu.m3(s4, "CapacitorFluxo")

  // 4. Volta ao Laboratório (m2)
  let s6 = menu.m2(s5, "Laboratório")

  // 5. Conserta a máquina usando o item (m4)
  let _s_final = menu.m4(s6, "CapacitorFluxo")
}
