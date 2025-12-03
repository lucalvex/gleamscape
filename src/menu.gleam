import ambiente
import gleam/dict
import gleam/io
import gleam/string
import jogo

/// Apenas imprime o estado atual
pub fn exibir_estado(estado: jogo.EstadoJogo) {
  io.println("\n----------------------------------------")
  io.println("LOCAL: " <> estado.jogador.localizacao)
  io.println("VIDA: " <> string.inspect(estado.jogador.ponto_de_vida))
  io.println("INV: " <> string.inspect(estado.jogador.inventario))
  io.println("LOG: " <> string.join(estado.log, " | "))
  io.println("----------------------------------------")
}

/// m1: Olhar/Explorar
pub fn m1(estado: jogo.EstadoJogo) -> jogo.EstadoJogo {
  case dict.get(estado.mundo, estado.jogador.localizacao) {
    Ok(sala) -> io.println("\n[VISÃO] " <> ambiente.explorar(sala))
    Error(_) -> io.println("Erro crítico: Além da realidade.")
  }
  estado
}

/// m2: Mover 
pub fn m2(estado: jogo.EstadoJogo, destino: String) -> jogo.EstadoJogo {
  jogo.mover(estado, destino)
}

/// m3: Interagir
pub fn m3(estado: jogo.EstadoJogo, objeto: String) -> jogo.EstadoJogo {
  jogo.interagir(estado, objeto)
}

/// m4: Usar Item 
pub fn m4(estado: jogo.EstadoJogo, item: String) -> jogo.EstadoJogo {
  jogo.usar_item(estado, item)
}
