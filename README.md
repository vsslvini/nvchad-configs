<!-- **This repo is supposed to be used as config by NvChad users!** -->
<!---->
<!-- - The main nvchad repo (NvChad/NvChad) is used as a plugin by this repo. -->
<!-- - So you just import its modules , like `require "nvchad.options" , require "nvchad.mappings"` -->
<!-- - So you can delete the .git from this repo ( when you clone it locally ) or fork it :) -->
<!---->
<!-- # Credits -->
<!---->
<!-- 1) Lazyvim starter https://github.com/LazyVim/starter as nvchad's starter was inspired by Lazyvim's . It made a lot of things easier! -->

# 🚀 Minha Neovim Config (NvChad Custom)

Minha configuração pessoal do Neovim baseada no [NvChad](https://nvchad.com), otimizada para **Python** (Data Science/Backend) e **Web** (React/TS).

## ✨ Funcionalidades

- **Gerenciamento de Plugins:** Lazy.nvim (Modular e Rápido).
- **LSP (Intellisense):**
  - `pyright` (Python)
  - `ts_ls`, `html`, `cssls` (Web)
- **Formatadores (Auto-save):**
  - `ruff` (Python - via Conform.nvim)
- **Linters (Análise de Erros):**
  - `ruff` (Python - via nvim-lint)
- **Terminal Integrado:**
  - Float (`Alt + i`)
  - Horizontal (`Alt + h`)
  - Vertical (`Alt + v`)

---

## 🛠️ Guia de Instalação (Roteiro Universal)

Siga estes passos para clonar e rodar esta configuração em qualquer computador novo.

### 🐧 Opção A: Linux (Arch/Ubuntu/etc)

1. **Instalar Dependências** (Terminal):
   ```bash
   # Arch Linux
   sudo pacman -S neovim git ripgrep base-devel unzip npm

   # Ubuntu/Debian
   sudo apt install neovim git ripgrep build-essential unzip npm
Fonte (Nerd Font):Instale a JetBrainsMono Nerd Font (ou outra de sua preferência).Clonar o Repositório:Bash# Backup da config antiga (se existir)
mv ~/.config/nvim ~/.config/nvim.bak

# Clone sua config
git clone [https://github.com/SEU_USUARIO/SEU_REPO.git](https://github.com/SEU_USUARIO/SEU_REPO.git) ~/.config/nvim
Rodar:Abra o nvim.Aguarde o Lazy.nvim baixar os plugins.Rode :MasonInstallAll para instalar os servidores (LSP, Ruff, etc).🪟 Opção B: Windows (Faculdade/Trabalho)No Windows, utilizaremos o PowerShell e o Winget.Instalar Dependências:Abra o PowerShell como Administrador e rode:PowerShellwinget install Neovim.Neovim
winget install Git.Git
winget install BurntSushi.ripgrep.MSVC
winget install Zig.Zig  # Necessário para compilar o Treesitter no Windows
Instalar Fonte:Baixe a JetBrainsMono Nerd Font.Instale no Windows (Botão direito > Instalar).Importante: Configure seu Terminal (Windows Terminal ou PowerShell) para usar essa fonte.Clonar o Repositório:PowerShell# Entra na pasta de configuração local do Windows
cd $env:LOCALAPPDATA

# Clone sua config
git clone [https://github.com/SEU_USUARIO/SEU_REPO.git](https://github.com/SEU_USUARIO/SEU_REPO.git) nvim
Rodar:Abra o nvim no terminal.Aguarde a instalação dos plugins.Rode :MasonInstallAll.Se houver erro no Treesitter, rode :TSUpdate.⌨️ Atalhos Principais (Cheatsheet)📂 Arquivos & NavegaçãoAtalhoAção<Espaço> + eAbrir/Fechar Explorador de Arquivos (NvimTree)<Espaço> + ffBuscar Arquivos (Find Files)<Espaço> + fwBuscar Palavra no Projeto (Live Grep)<Espaço> + fbBuscar nos Buffers abertosTabPróximo Buffer (Aba)Shift + TabBuffer Anterior<Espaço> + xFechar Buffer Atual💻 Código & LSPAtalhoAçãogdIr para Definição (Go to Definition)KVer Documentação (Hover)<Espaço> + caAções de Código (Code Action)<Espaço> + raRenomear Variável (Rename)<Espaço> + dsSímbolos do Documento (Document Symbols)glVer erro na linha atual (Diagnostic float)[d / ]dNavegar entre erros (Anterior/Próximo)<Espaço> + fmFormatar Código (Manual)🖥️ TerminalAtalhoAçãoAlt + iTerminal FlutuanteAlt + hTerminal HorizontalAlt + vTerminal Vertical📦 Estrutura dos ArquivosPlaintextlua/
├── configs/          # Configurações Modulares
│   ├── lspconfig.lua # Config dos LSPs (Pyright, TS, etc)
│   ├── conform.lua   # Config da Formatação (Ruff)
│   └── lint.lua      # Config do Linting (Ruff)
├── plugins/          # Instalação de Plugins
│   └── init.lua      # Lista de plugins (Lazy.nvim)
├── chadrc.lua        # Configurações da UI do NvChad
└── options.lua       # Opções do Vim (números de linha, tabs, etc)
