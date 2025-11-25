
# GleamScape - Simulador de Escape Room em Gleam

## **_A Máquina do Tempo Bugada_**

### **Sobre o Projeto**

Este projeto é um simulador funcional do Escape Room escriot inteiramente em Gleam, criado como trabalho acadêmico para a disciplina de Programação Funcional.

O tema escolhido é:

> A Máquina do Tempo Bugado - Um experimento com uma máquina do tempo dá errado e os jogadores precisam consertar o código para voltar ao presente. O jogo explora lógica temporal, fluxo de funções e escolhas controladas por menus funcionais.

Diferente de um jogo interativo tradicional, não existe entrada dinâmica (read()), e todo o fluxo é controlado por **menus funcionais**, como m1(), m2(), etc.

O projeto demonstra: 

 - Uso de tipos algébricos
 - Pattern matching
 - Funções de ordem superior 
 - Recursão 
 - Modularização pura 
 - Separação total entre lógica e feitos colaterais 

###  Estrutura do Projeto 
O simulador é dividido em módulos:
```
ambiente.gleam
objeto.gleam
enigma.gleam
jogador.gleam
jogo.gleam
menus.gleam
```
Cada módulo encapsula comportamentos funcionais sem mutabilidade e sem efeitos colaterais.

### Executando o Projeto 
**Iniciar o projeto:**
```
gleam run
```
**Rodar os testes**
```
gleam test
```

### Estrutura de Compilação (JS)
Se estiver usando código externo com **@external(javascript)**, certifique-se de colocar arquivos **.mjs** no diretório:
```
build/dev/javascript/<nome_do_projeto>/
```

### Autor 
**Lucas Alves**

**Sophia Freire**

Projeto Acadêmico - Universidade Estadual de Maringá

Disciplina: Programação Funcional 
