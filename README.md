<h1 align="center">
🚿 Shower Words 🔡
</h1>

<p align="center">
  <img src="assets/logoNotPNG.png" width="500">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.x-39FF14?style=for-the-badge&logo=python&logoColor=white&color=39FF14">
  <img src="https://img.shields.io/badge/Pygame-2.6-39FF14?style=for-the-badge&logo=pygame&logoColor=white&color=39FF14">
  <img src="https://img.shields.io/badge/Data%20Structure-Red--Black%20Tree-39FF14?style=for-the-badge&color=39FF14">
  <img src="https://img.shields.io/badge/Search-O(log%20n)-39FF14?style=for-the-badge&color=39FF14">
</p>

Um jogo de digitação imersivo com estética retro de terminal UNIX, desenvolvido como projeto prático para o seminário de Estruturas de Dados 2 (ED2) do curso de Engenharia de Computação no IFMS Campus Três Lagoas.

O projeto combina algoritmos clássicos de árvores balanceadas, Game Design, arquitetura orientada a objetos, efeitos de partículas e renderização em tempo real para criar uma experiência dinâmica de digitação.

<p align="center">
  <img src="assets/gameplay_preview.gif" width="800">
</p>

---

# Como Executar?

A aplicação foi projetada para rodar em ambientes isolados (Virtual Environments), garantindo que as dependências não entrem em conflito com o seu sistema operacional.

## 1. Clone o repositório (via HTTPS)

```bash
git clone https://github.com/isamartins-engcomput/ShowerWords.git
cd ShowerWords
```

## 2. Inicialização Rápida

### 🐧 Linux (Debian, Ubuntu, etc.) e macOS

Desenvolvemos um script de automação (`run.sh`) que cria o ambiente virtual, instala as dependências silenciosamente e executa o jogo com um único comando.

```bash
bash run.sh
```

> O script verificará automaticamente a integridade do Python 3, criará o ambiente virtual, instalará as dependências e iniciará o jogo.

### 🪟 Windows (PowerShell / CMD)

```powershell
# Cria o ambiente virtual
python -m venv venv

# Ativa o ambiente virtual
.\venv\Scripts\activate

# Instala as dependências
pip install pygame

# Executa o jogo
python main.py
```

---

# 🎮 Gameplay

O objetivo é impedir que as palavras alcancem a parte inferior da tela.

- Digite exatamente a palavra caindo do chuveiro e pressione **ENTER** para enviar o sinal de interrupção.
- Cada vazamento de memória (palavra não digitada a tempo) reduz **1 HP**.
- O jogo possui um sistema econômico de **Risco vs. Retorno**: eliminar ameaças anômalas (Vírus e Ransomware) multiplica sua pontuação por **2**.

---

## ⚠️ Ameaças do Sistema

A dificuldade do jogo escala dinamicamente com a sua pontuação, introduzindo novas anomalias na tela através de probabilidade cumulativa:

- **[ 0 a 30 PTS ] - Fase de Aquecimento:**

  - Apenas palavras comuns.
  - Gravidade padrão.
- **[ > 30 PTS ] - Vírus:**

  - Palavras infectadas.
  - Utilizam MHS (seno/cosseno) para ziguezaguear pelo eixo X da tela, exigindo rastreamento ocular.
- **[ > 80 PTS ] - Ransomware**

  - Palavras sofrem glitches visuais.
  - O texto é embaralhado e revela sua forma real apenas próximo a linha.

---

# 🛠️ Arquitetura do Sistema

O projeto foi organizado seguindo o princípio de **Separation of Concerns**, separando lógica, renderização e gerenciamento de dados.

```text
┌────────────────────────────────────────────────────────┐
│                        MAIN.PY                         │
│   Game Loop • Renderização • Áudio • Máquina de Estado │
└───────────────────────────┬────────────────────────────┘
                            │
            ┌───────────────┼────────────────┐
            ▼               ▼                ▼
┌──────────────────┐ ┌──────────────┐ ┌──────────────────┐
│   ENTITIES.PY    │ │  WORDS.TXT   │ │    RBTREE.PY     │
│ Object instances │ │ Dicionário   │ │Árvore Rubro-Negra│
│ Factory Pattern  │ │ +100 palavras│ │ Busca O(log n)   │
└──────────────────┘ └──────────────┘ └──────────────────┘
```

---

# 🌳 Estrutura de Dados — Árvore Rubro-Negra

Ao invés de validar palavras usando listas lineares, o projeto utiliza uma **Árvore Rubro-Negra (Red-Black Tree)** acoplada diretamente ao input do jogador.

## 📈 Complexidade

| Operação    | Complexidade       |
| ------------- | ------------------ |
| Inserção    | **O(log n)** |
| Busca         | **O(log n)** |
| Balanceamento | **O(log n)** |

O balanceamento ocorre através de:

- Rotações à direita;
- Rotações à esquerda;
- Recoloração dos nós.

Essa estratégia impede que a árvore se degrade para uma lista encadeada e garante que os frames do jogo se mantenham cravados em 60 FPS. Mesmo que o dicionário escale para 100.000 palavras, a validação de acerto ou erro ao pressionar ENTER é tratada em milissegundos.

---

# 🧠 Sistema Inteligente de Geração de Palavras

A classe `WordFactory` é responsável por toda a lógica de criação das palavras.

---

## Heurística de velocidade

- Cada palavra recebe uma velocidade baseada na distância física entre suas teclas em um teclado QWERTY.
- Palavras fáceis tendem a cair mais rapidamente.
- Palavras complexas possuem velocidade mais controlada.

---

## Máquina de Estados

Após gerar uma palavra muito difícil (Boss), o sistema força a próxima geração a ser simples ou média. Isso evita picos extremos de dificuldade.

---

## Sorteio

O dicionário é dividido em três categorias:

- Fácil
- Média
- Difícil

Cada categoria funciona como uma "sacola". As palavras são retiradas sem repetição. Quando todas forem utilizadas, a sacola é embaralhada novamente. Esse método evita repetição excessiva durante a partida.

---

# 🎨 Interface Reativa e Imersiva

Inspirada em terminais UNIX clássicos.

---

## HUD

Exibe:

- Score
- HP
- Status do sistema

As vidas são representadas por blocos verdes. Quando uma vida é perdida, o bloco torna-se apenas um contorno, simulando um LED queimado.

---

## Sistema de Alertas

Mensagens como:

- `SYNTAX ERROR`
- `WARNING`
- `MEMORY LEAK`

São empilhadas automaticamente sem sobreposição.

---

## Osciloscópio Trigonométrico

O painel lateral é um gráfico matemático gerado em tempo real.

- Acelera conforme sua velocidade de digitação;
- Entra em colapso quando ocorre um erro de digitação;
- Utiliza funções trigonométricas para desenhar a onda.

---

## Renderização CRT

O jogo simula um monitor CRT utilizando:

- Alpha Channel;
- Scanlines;
- Glow;
- Sobreposição de camadas.

---

## ✨ Sistema de Partículas

Cada explosão cria partículas independentes com:

- Velocidade;
- Aceleração;
- Gravidade;
- Atualização quadro a quadro.

### Acerto

Ao destruir uma palavra:

- Explosão com 15 partículas;
- Vetores independentes;
- Gravidade simulada.

### Erro

Quando uma palavra atinge a base:

- Explosão verde;
- Efeito de impacto.

### Chuveiro

As gotas superiores:

- Possuem movimento aleatório;
- Geram splash ao atingir o solo.

---

# 🎵 Subsistema de Áudio

A música é reproduzida utilizando:

```python
pygame.mixer.music.load("assets/music.mp3")
pygame.mixer.music.play(-1)
```

O áudio permanece em loop contínuo e o carregamento é realizado via streaming do arquivo local, reduzindo o consumo de memória em comparação ao carregamento completo de arquivos longos.

---

# ⚙️ Tecnologias Utilizadas

- Python
- Pygame
- Programação Orientada a Objetos
- Estruturas de Dados
- Árvore Rubro-Negra
- Algoritmos de Balanceamento
- Física de Partículas
- Game Loop
- Renderização em Tempo Real

---

# 📚 Conceitos Acadêmicos Aplicados

Durante o desenvolvimento foram aplicados diversos conceitos estudados na disciplina:

- Estruturas de Dados
- Árvores Balanceadas
- Programação Orientada a Objetos
- Modularização
- Encapsulamento
- Heurísticas
- Algoritmos de Busca
- Gerenciamento de Estados
- Arquitetura de Software

---

# 👥 Autores

- **Isadora Martins**
- **Pedro Sperandio**
- **Kaique Azambuja**

---
