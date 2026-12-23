# Neovim Configuration (LazyVim)

Personal [LazyVim](https://www.lazyvim.org/) configuration built for **Neovim >= 0.12**, featuring:

- **Completion & AI:** `blink.cmp` + GitHub Copilot (`copilot.lua` + `blink-copilot`) + `tabout.nvim`
- **Language Support (LSP + Treesitter):**
  - **C# / Razor:** `roslyn.nvim` (`roslyn-language-server`) + `html-lsp`
  - **Python:** `pyright` + `ruff`
  - **C / C++:** `clangd`
  - **TypeScript / JavaScript / Web:** `vtsls`, `html-lsp`, `css-lsp`, `prettier`
  - **Config & Docs:** `lua_ls`, `jsonls`, `yamlls`, `marksman`, `stylua`, `shfmt`
- **Editing & Navigation:** `snacks.nvim` (picker, explorer, terminal, lazygit), `harpoon2`, `nvim-surround`, `multicursor.nvim`, `flash.nvim`, `inc-rename.nvim`, `grug-far.nvim`, `nvim-dap`
- **Theme:** Pure-black `github_dark_default` (`github-nvim-theme`)
- **IdeaVim Parity:** Unified mnemonic `<leader>` keymaps aligned 1:1 with `.ideavimrc`

---

## Setting Up on a New Computer (From Scratch)

### 1. Install Prerequisites

#### Windows (PowerShell + WinGet)

Run the following in a PowerShell terminal:

```powershell
# Core editor & CLI tools
winget install --id Neovim.Neovim --exact
winget install --id Git.Git --exact
winget install --id BurntSushi.ripgrep.MSVC --exact
winget install --id sharkdp.fd --exact
winget install --id JesseDuffield.lazygit --exact

# Language runtimes & build tools
winget install --id OpenJS.NodeJS.LTS --exact
winget install --id Python.Python.3.14 --exact
winget install --id Microsoft.DotNet.SDK.10 --exact
```

Then restart your terminal (so `PATH` refreshes) and install the `tree-sitter` CLI and a C compiler (if you don't already have Visual Studio / MSVC or LLVM installed):

```powershell
npm install -g tree-sitter-cli

# Only needed if you don't already have a C compiler (cl / clang / gcc) on PATH:
winget install --id LLVM.LLVM --exact
```

> **Terminal Font:** Install a [Nerd Font](https://www.nerdfonts.com/) (e.g., `JetBrainsMono Nerd Font`) and set it as your font in Windows Terminal so icons render properly.

#### macOS (Homebrew)

```bash
brew install neovim git ripgrep fd lazygit node python dotnet tree-sitter
xcode-select --install
```

#### Linux (Ubuntu / Debian example)

Install Neovim `>= 0.12` (from the [Neovim GitHub releases](https://github.com/neovim/neovim/releases) if your distro package is older), then:

```bash
sudo apt install -y git ripgrep fd-find build-essential curl unzip nodejs npm python3 python3-venv
npm install -g tree-sitter-cli
```

Also install [`lazygit`](https://github.com/jesseduffield/lazygit#installation) and [.NET SDK 10+](https://dotnet.microsoft.com/download) if you work with C#.

---

### 2. Clone This Configuration

#### Windows (PowerShell)

```powershell
# Back up any existing config first (optional)
if (Test-Path "$env:LOCALAPPDATA\nvim") {
    Move-Item "$env:LOCALAPPDATA\nvim" "$env:LOCALAPPDATA\nvim.bak"
}

# Clone this repo
git clone https://github.com/BennyPenny1/Vim.git "$env:LOCALAPPDATA\nvim"
```

#### macOS / Linux

```bash
# Back up any existing config first (optional)
[ -d ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak

# Clone this repo
git clone https://github.com/BennyPenny1/Vim.git ~/.config/nvim
```

---

### 3. First Launch & Automatic Bootstrap

1. Open a **fresh terminal** (so newly installed tools are on `PATH`) and run:

   ```bash
   nvim
   ```

2. `lazy.nvim` will automatically clone and install all plugins pinned in `lazy-lock.json`, `mason.nvim` will install LSP servers/formatters, and `nvim-treesitter` will compile language parsers. Wait for the popups to finish, then restart `nvim`.
3. Sign in to GitHub Copilot:

   ```vim
   :Copilot auth
   ```

4. If any Mason language servers didn't finish installing on the first launch, run:

   ```vim
   :MasonInstall roslyn-language-server html-lsp css-lsp pyright ruff clangd vtsls
   ```

5. Verify your installation:

   ```vim
   :checkhealth lazy lazyvim roslyn blink.cmp which-key
   ```

> **C# Multi-Solution Tip:** Use `:Roslyn target` inside a C# buffer whenever you want to switch which `.sln` / `.csproj` Roslyn attaches to.

---

## Keymap Overview (`<leader>` = `Space`)

| Prefix | Group | Keybindings |
|---|---|---|
| `<leader>f` | **Find** | `ff` files, `fa` actions/commands, `fc` classes/types, `fC` config files, `fr` recent files |
| `<leader>s` | **Search** | `ss` smart search everywhere, `sS` workspace symbols, `sg` / `<leader>/` grep project, `sr` replace in file, `sR` replace in project |
| `<leader>w` | **Windows** | `wv` vsplit, `wh` hsplit, `wu` close window, `wp` previous split, `wf` zoom/focus toggle, `<C-h/j/k/l>` move between splits |
| `<leader>c` | **Code** | `ca` code actions, `cf` format buffer, `cr` rename (`inc-rename`), `co` organize imports, `cd` line diagnostics |
| `<leader>g` | **Git** | `gg` Lazygit (root), `gc` commit (Lazygit), `gl` log, `gb` branches, `gd` diff, `gs` status, `gp` pull, `gf` fetch, `gP` push |
| `<leader>h` | **Harpoon** | `ha` add file, `ht` toggle menu, `h1`–`h0` replace slot 1–10, `<leader>1`–`0` jump to slot 1–10 |
| `<leader>m` | **Multicursor** | `mc`/`mC` cursor below/above, `mn`/`mN` next/prev match, `mp` skip/remove, `ma` all matches, `ml`/`mL` (visual) per line, `mx` / `<Esc>` clear |
| `<leader>t` | **Terminal** | `tt` root terminal, `tT` cwd terminal, `<C-/>` quick toggle |
| `<leader>d` | **Debug** | `db` toggle breakpoint, `dB` conditional breakpoint, `dc` continue, `di`/`do`/`dO` step in/out/over, `dt` terminate, `du` DAP UI |
| `<leader>b` | **Buffers** | `bd` delete buffer, `bo` delete other buffers, `<S-h>` / `<S-l>` prev/next buffer |
| **Core** | **General** | `gd` def, `gr` refs, `gI` impl, `gy` type def, `]d`/`[d` diagnostics, `<leader>e` explorer, `<leader>o`/`O` newline, `jk` Esc, `ys`/`cs`/`ds` surround, `gc`/`gcc` comment, `s`/`S` flash |
