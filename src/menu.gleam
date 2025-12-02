import ambiente
import gleam/dict
import gleam/io
import gleam/string
import jogo

// Exibir os status do jogador
fn exibir_log(estado: jogo.EstadoJogo) {
  io.println("\n----------------------------------------")
  io.println("LOG: " <> string.join(estado.log, " | "))
  io.println("LOCAL: " <> estado.jogador.localizacao)
  io.println("INV: " <> string.inspect(estado.jogador.inventario))
  io.println("VIDA: " <> string.inspect(estado.jogador.ponto_de_vida))
  io.println("----------------------------------------")
}

// --- MENUS FUNCIONAIS ---

/// m1: Menu de Análise (Explorar o ambiente atual)
/// Retorna o mesmo estado, apenas imprime informações.
pub fn m1(estado: jogo.EstadoJogo) -> jogo.EstadoJogo {
  exibir_log(estado)
  io.println("\n[m1] ANALISANDO AMBIENTE...")

  case dict.get(estado.mundo, estado.jogador.localizacao) {
    Ok(sala) -> io.println(ambiente.explorar(sala))
    Error(_) -> io.println("Erro de realidade: Local não encontrado.")
  }
  estado
}

/// m2: Menu de Navegação (Viajar no tempo)
/// Recebe o estado e o destino (String).
pub fn m2(estado: jogo.EstadoJogo, destino: String) -> jogo.EstadoJogo {
  io.println("\n[m2] TENTANDO VIAJAR PARA: " <> destino)
  let novo_estado = jogo.mover(estado, destino)
  exibir_log(novo_estado)
  novo_estado
}

/// m3: Menu de Interação (Interagir com objetos)
/// Recebe o estado e o nome do objeto.
pub fn m3(estado: jogo.EstadoJogo, objeto: String) -> jogo.EstadoJogo {
  io.println("\n[m3] INTERAGINDO COM: " <> objeto)
  let novo_estado = jogo.interagir(estado, objeto)
  exibir_log(novo_estado)
  novo_estado
}

/// m4: Menu de Engenharia (Usar item do inventário para resolver problema)
pub fn m4(estado: jogo.EstadoJogo, item: String) -> jogo.EstadoJogo {
  io.println("\n[m4] USANDO ITEM: " <> item)
  let novo_estado = jogo.usar_item(estado, item)

  case novo_estado.status {
    jogo.Vitoria -> {
      io.println("\nSUCESSO! A LINHA DO TEMPO ESTÁ SEGURA!")
    }
    _ -> Nil
  }

  exibir_log(novo_estado)
  novo_estado
}
