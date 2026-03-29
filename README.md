# Neovim Configuration

A modern Neovim setup with Telescope, Tree-sitter, LSP support, and a VSCode-like theme.

## Requirements

- **Neovim** >= 0.9.0
- **Git**
- **ripgrep** (for Telescope live_grep)
- **Build tools** (for Tree-sitter compilation)

## Installation

### 1. Install Neovim

#### macOS

```bash
# Using Homebrew (recommended)
brew install neovim

# Or using MacPorts
sudo port install neovim
```

#### Linux

```bash
# Debian/Ubuntu
sudo apt install neovim

# Fedora
sudo dnf install neovim

# Arch Linux
sudo pacman -S neovim

# Or download AppImage from https://github.com/neovim/neovim/releases
```

### 2. Install vim-plug (Plugin Manager)

```bash
# macOS / Linux
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
```

### 3. Install This Configuration

```bash
# Create nvim config directory
mkdir -p ~/.config/nvim

# Copy the init.vim file
cp init.vim ~/.config/nvim/init.vim
```

### 4. Install Plugins

Open Neovim and run:

```bash
nvim +PlugInstall
```

Or from within Neovim:

```
:PlugInstall
```

### 5. Install LSP Servers

After opening Neovim, run:

```
:LspInstall ts_ls rust_analyzer pyright
```

Or install language servers externally:

```bash
# TypeScript/JavaScript
npm install -g typescript typescript-language-server

# Rust
rustup add rust-analyzer

# Python
pip install pyright
```

### 6. Install Additional Dependencies

#### macOS

```bash
# ripgrep (required for Telescope)
brew install ripgrep

# treesitter parsers (optional but recommended)
brew install gcc
```

#### Linux

```bash
# Debian/Ubuntu
sudo apt install ripgrep build-essential

# Fedora
sudo dnf install ripgrep make gcc gcc-c++

# Arch Linux
sudo pacman -S ripgrep base-devel
```

## Keybindings

| Shortcut | Action |
|----------|--------|
| `<leader>e` | Toggle file tree |
| `<Ctrl+n>` | Toggle file tree (alternative) |
| `<Ctrl+p>` | Find files |
| `<Ctrl+f>` | Live grep |
| `<Ctrl+b>` | List buffers |
| `<Ctrl+h>` | Help tags |

## Installed Plugins

- **telescope.nvim** - Fuzzy finder for files, grep, buffers
- **nvim-tree.lua** - File tree explorer with git integration
- **nvim-treesitter** - Syntax highlighting
- **gitsigns.nvim** - Git status in sign column
- **vscode.nvim** - VSCode-like color scheme
- **nvim-lspconfig** - LSP client configuration

## LSP Servers Configured

- **ts_ls** - TypeScript/JavaScript
- **rust_analyzer** - Rust
- **pyright** - Python

## Post-Installation

After first launch, compile Tree-sitter parsers:

```bash
nvim +TSUpdateSync
```

Or from Neovim:

```
:TSUpdateSync
```

## Updating Plugins

```bash
nvim +PlugUpdate
```

Or:

```
:PlugUpdate
```

## Troubleshooting

If plugins don't load, ensure:
1. Neovim version is >= 0.9.0: `nvim --version`
2. vim-plug is installed: `ls ~/.local/share/nvim/site/autoload/plug.vim`
3. Run `:PlugInstall` to install plugins

For LSP issues, check `:LspLog` for debugging information.
