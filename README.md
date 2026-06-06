# Teste de Sabedoria

Um **RPG de mesa (TTRPG) educacional de matemática**, em formato de aventura
textual no estilo Zork — ficção interativa, narrativa em primeiro plano e
quebra-cabeças na tela. É o artefato de software de uma pesquisa de mestrado
(UNICAMP, Ciência da Computação) sobre um **"Narrador Assistido"**: um mestre de
jogo digital que reduz a carga operacional de conduzir um TTRPG em sala de aula,
sem substituir a dimensão humana e social do jogo.

- **Público:** estudantes do ensino médio.
- **Base teórica:** aprendizagem socioenativa / construtivista — o sentido é
  construído pelos jogadores, não injetado pelo sistema.
- **Objetivo imediato:** protótipo funcional para um teste-piloto em escola.

## Tecnologia

- **Engine:** Godot 4.6 (GDScript), renderizador **Compatibility** (2D, foco em
  texto/UI/áudio; roda em hardware modesto).
- **Reconhecimento de voz (entrada):** Vosk via GDExtension — offline, no
  dispositivo, em português (mantém o áudio dos menores na máquina). *(planejado)*
- **Narração (saída):** áudios pré-gravados, um por linha de diálogo. *(planejado)*
- **Parser:** baseado em palavras-chave + léxico (JSON), determinístico e
  auditável — sem NLP/LLM gerando narrativa. *(planejado)*

## Recursos já implementados

- **Menu principal** e **tela de Configurações** com visual de pergaminho/tinta.
- **Internacionalização (PT/EN)** via autoload `Locale`; português como padrão.
- **Acessibilidade** (autoload `Settings`, persistido em `user://settings.cfg`):
  - Volumes independentes (Geral / Música / Narração / Efeitos).
  - Tamanho da interface (zoom), legendas, reduzir animações, **alto contraste**.
- **Tema dirigido por paleta:** as cores vivem num único arquivo
  (`scripts/palette.gd`); `ThemeBuilder` gera o `Theme` e `ThemeManager` o aplica,
  trocando para alto contraste em tempo de execução.

## Estrutura

```
res://
  assets/    # texturas e mídia (com CREDITS.md das fontes CC0)
  scenes/    # cenas .tscn (main_menu, config)
  scripts/   # scripts .gd (autoloads, telas, tema)
  themes/    # themes .tres gerados a partir da paleta (preview no editor)
```

## Como rodar

1. Abrir o projeto no **Godot 4.6**.
2. Rodar a cena principal (`F5`) — `main_menu.tscn`.

Para regenerar os themes do editor após editar `scripts/palette.gd`:

```
godot --headless --script res://scripts/_gen_theme.gd
```

## Licença dos assets

Assets de terceiros são **CC0**; fontes documentadas em
[`assets/CREDITS.md`](assets/CREDITS.md).
