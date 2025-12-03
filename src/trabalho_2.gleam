import gleam/io
import gleam/string
import jogo
import menu

// Conecta com o arquivo JavaScript
@external(javascript, "./readline_bridge.mjs", "question")
pub fn question(prompt: String) -> String

pub fn main() {
  io.println("==========================================")
  io.println("INICIANDO SIMULAÇÃO: MÁQUINA DO TEMPO")
  io.println("==========================================")

  // 1. Inicia o estado do jogo
  let estado_inicial = jogo.inicializar()

  // 2. Mostra o menu inicial
  menu.exibir_estado(estado_inicial)

  // 3. Entra no Loop infinito do jogo
  game_loop(estado_inicial)
}

// Função recursiva que mantem o jogo rodando
fn game_loop(estado: jogo.EstadoJogo) {
  // Verifica se o jogo acabou antes de pedir input
  case estado.status {
    jogo.Vitoria -> {
      io.println("\n JOGO ENCERRADO COM VITÓRIA! ")
      Nil
      // Para a recursão (fim do programa)
    }
    jogo.Derrota -> {
      io.println("\n JOGO ENCERRADO COM DERROTA. ")
      Nil
      // Para a recursão
    }
    jogo.Jogando -> {
      // 1. Lê o comando do usuário usando a ponte JS
      let comando_completo = question("\nComando (ex: m1, m2 Futuro) > ")

      // 2. Processa o input (separa comando de argumento)
      let novo_estado = processar_input(estado, comando_completo)

      // 3. Loop: Chama a si mesma com o novo estado
      game_loop(novo_estado)
    }
  }
}

fn processar_input(estado: jogo.EstadoJogo, input: String) -> jogo.EstadoJogo {
  // Quebra "m2 Futuro" em ["m2", "Futuro"]
  let partes = string.split(string.trim(input), " ")

  case partes {
    // Caso: m1 (Explorar)
    ["m1"] -> {
      menu.m1(estado)
    }

    // Caso: m2 Destino (Mover)
    ["m2", ..resto] -> {
      let destino = string.join(resto, " ")
      let novo = menu.m2(estado, destino)
      menu.exibir_estado(novo)
      novo
    }

    // Caso: m3 Objeto (Interagir)
    ["m3", ..resto] -> {
      let objeto = string.join(resto, " ")
      let novo = menu.m3(estado, objeto)
      menu.exibir_estado(novo)
      novo
    }

    // Caso: m4 Item (Usar)
    ["m4", ..resto] -> {
      let item = string.join(resto, " ")
      let novo = menu.m4(estado, item)
      menu.exibir_estado(novo)
      novo
    }

    // Caso: Sair
    ["exit"] -> {
      io.println("Encerrando simulação.")
      // Retorna estado atual mas o loop vai continuar a menos que mudemos algo.
      // Aqui, o game_loop vai pedir input de novo, mas como é um CLI, o usuário pode dar Ctrl+C
      // Ou podemos forçar um 'status: Derrota' só pra sair.
      estado
    }

    // Caso: Comando desconhecido
    _ -> {
      io.println("Comando inválido.")
      io.println("Use: m1, m2 [Lugar], m3 [Objeto], m4 [Item]")
      estado
    }
  }
}
