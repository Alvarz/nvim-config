# Neovim Configuration

A modern Neovim setup with Telescope, Tree-sitter, LSP support, and a VSCode-like theme.

## Requirements

- **Neovim** >= 0.11.0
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

```bash
# TypeScript/JavaScript
npm install -g typescript typescript-language-server

# Rust
rustup component add rust-analyzer rustfmt

# Python
pip install pyright
```

### 6. Install Formatters

Rust formatting uses `rustfmt` from the Rust toolchain. Node.js formatting uses each repository's local Prettier install and configuration, so run the package install command for the project you are editing first.

### 7. Install Additional Dependencies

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
| `<Space>` | Leader key |
| `<leader>e` | Toggle file tree |
| `<Ctrl+n>` | Toggle file tree (alternative) |
| `<leader>ff` | Find project files |
| `<leader>fg` | Search text across the project |
| `<leader>fb` | Switch between open buffers |
| `<leader>fr` | Open recently used files |
| `<leader>fs` | Search word under cursor |
| `<leader>fc` | Search inside current file |
| `<leader>fd` | Browse LSP diagnostics |
| `<leader>lr` | Browse LSP references |
| `<leader>li` | Browse LSP implementations |
| `<leader>ls` | Browse symbols in current file |
| `<leader>lw` | Search workspace symbols |
| `<leader>gs` | Browse changed Git files |
| `<leader>gc` | Browse Git commits |
| `<leader>fk` | Browse keymaps |
| `<leader>:` | Browse Vim commands |
| `<leader><leader>` | Resume previous Telescope picker |
| `gd` | Go to LSP definition |
| `<leader>gd` | Go to TypeScript source definition |
| `<Ctrl+Space>` | Trigger autocomplete |
| `<Tab>` | Select next autocomplete item |
| `<Shift+Tab>` | Select previous autocomplete item |
| `<Enter>` | Accept selected autocomplete item |
| `<Ctrl+e>` | Close autocomplete menu |

## Common Telescope Workflows

The most useful daily mappings are:

- `<leader>ff` - Find a file by name, for example `reward controller`.
- `<leader>fg` - Search project text, for example `getReward`.
- `<leader>fs` - Search the word under the cursor across the project.
- `<leader>lr` - Find LSP references for the symbol under the cursor.
- `<leader>fd` - Browse LSP diagnostics across the project.

Other useful workflows:

- `<leader>fb` - Switch between files already open in buffers.
- `<leader>fr` - Reopen recently used files when you do not remember the path.
- `<leader>li` - Find implementations of an interface method or type.
- `<leader>ls` - Jump within a large file by function, class, or method name.
- `<leader>lw` - Find a symbol anywhere in the workspace, for example `RewardsService`.
- `<leader>gs` - Browse changed Git files and jump into them.
- `<leader><leader>` - Resume the previous Telescope picker after jumping away.

## Installed Plugins

- **telescope.nvim** - Fuzzy finder for files, grep, buffers
- **nvim-cmp** - Autocomplete menu
- **cmp-nvim-lsp** - LSP completion source
- **cmp-buffer** - Current-buffer completion source
- **cmp-path** - Filesystem path completion source
- **nvim-tree.lua** - File tree explorer with git integration
- **nvim-treesitter** - Syntax highlighting
- **gitsigns.nvim** - Git status in sign column
- **vscode.nvim** - VSCode-like color scheme
- **nvim-lspconfig** - LSP client configuration
- **conform.nvim** - Format-on-save support

## Autocomplete Sources

Autocomplete uses local, non-AI sources:

- **LSP** - Type-aware completions from `ts_ls`, `rust_analyzer`, and `pyright`.
- **Buffer** - Words already present in the current file.
- **Path** - Filesystem paths for imports and path strings.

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
1. Neovim version is >= 0.11.0: `nvim --version`
2. vim-plug is installed: `ls ~/.local/share/nvim/site/autoload/plug.vim`
3. Run `:PlugInstall` to install plugins

For LSP issues, check `:LspLog` for debugging information.
