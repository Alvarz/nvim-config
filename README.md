# Neovim Configuration

A modern Neovim setup with Telescope, Tree-sitter, LSP support, and a VSCode-like theme.

## Requirements

- **Neovim** >= 0.11.0
- **Git**
- **ripgrep** (for Telescope live_grep)
- **Build tools** (for Tree-sitter compilation)
- **tree-sitter CLI** >= 0.26.1 (for current `nvim-treesitter` parser installs)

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
npm install -g typescript typescript-language-server vscode-langservers-extracted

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
brew install gcc tree-sitter-cli
```

#### Linux

```bash
# Debian/Ubuntu
sudo apt install ripgrep build-essential tree-sitter-cli

# Fedora
sudo dnf install ripgrep make gcc gcc-c++ tree-sitter-cli

# Arch Linux
sudo pacman -S ripgrep base-devel tree-sitter-cli
```

## Keybindings

| Shortcut | Action |
|----------|--------|
| `<Space>` | Leader key |
| `<leader>e` | Toggle file tree |
| `<leader>E` | Reveal current file in tree |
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
| `<leader>?` | Show buffer-local keymaps |
| `gd` | Go to LSP definition |
| `<leader>gd` | Go to TypeScript source definition |
| `<leader>rn` | Rename symbol across references |
| `<leader>ca` | Show LSP code actions |
| `<leader>lf` | Fix all ESLint issues |
| `<Ctrl+Space>` | Trigger autocomplete |
| `<Tab>` | Select next autocomplete item |
| `<Shift+Tab>` | Select previous autocomplete item |
| `<Enter>` | Accept selected autocomplete item |
| `<Ctrl+e>` | Close autocomplete menu |
| `gcc` | Toggle comment on current line |
| `gc` | Toggle comment on visual selection |
| `]c` | Jump to next Git hunk |
| `[c` | Jump to previous Git hunk |
| `<leader>hp` | Preview Git hunk |
| `<leader>hb` | Blame current line |
| `<leader>hB` | Toggle inline Git blame |
| `<leader>hs` | Stage Git hunk or visual selection |
| `<leader>hr` | Reset Git hunk or visual selection |
| `<leader>hS` | Stage current buffer |
| `<leader>hR` | Reset current buffer |
| `<leader>ht` | Toggle deleted Git lines |
| `<leader>do` | Open Git diff view |
| `<leader>dc` | Close Git diff view |
| `<leader>dh` | Show current file history |
| `<leader>dH` | Show project file history |

## Quick Reference

Most useful commands by task:

| Task | Command |
|------|---------|
| Find a file | `<leader>ff` |
| Search project text | `<leader>fg` |
| Search word under cursor | `<leader>fs` |
| Switch open buffers | `<leader>fb` |
| Resume last search | `<leader><leader>` |
| Discover available keys | `<leader>?` |
| Go to definition | `gd` |
| Go to TypeScript source definition | `<leader>gd` |
| Rename symbol across references | `<leader>rn` |
| Find references | `<leader>lr` |
| Show code actions | `<leader>ca` |
| Fix ESLint issues | `<leader>lf` |
| Show diagnostics | `<leader>fd` |
| Show symbols in current file | `<leader>ls` |
| Trigger autocomplete | `<Ctrl+Space>` |
| Toggle comment | `gcc` or visual `gc` |
| Preview current Git change | `<leader>hp` |
| Stage current Git change | `<leader>hs` |
| Reset current Git change | `<leader>hr` |
| Review all Git changes | `<leader>do` |
| Show current file history | `<leader>dh` |
| Toggle file tree | `<leader>e` |
| Reveal current file in tree | `<leader>E` |

## Common Telescope Workflows

The most useful daily mappings are:

- `<leader>ff` - Find a file by name, including dotfiles and ignored project files, while skipping generated dependency folders.
- `<leader>fg` - Search project text, including dotfiles and ignored project files, while skipping generated dependency folders.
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

## LSP Refactoring

`<leader>rn` renames the symbol under the cursor using the attached language server. This is a semantic rename, so it updates real references instead of matching text by word.

Use it for functions, methods, variables, classes, structs, fields, and other symbols supported by the language server.

Example:

```text
put cursor on getReward
press <leader>rn
type getRewardById
press Enter
```

This works through `ts_ls`, `rust_analyzer`, and `pyright` when the relevant LSP is attached.

## ESLint

The `eslint` language server is enabled for JavaScript and TypeScript projects. It reads project ESLint configuration, such as `eslint.config.js`, and reports diagnostics through Neovim's LSP client.

- `<leader>ca` shows available code actions for the current cursor position.
- `<leader>lf` applies all ESLint fixes for the current buffer.

Install the ESLint language server with:

```bash
npm install -g vscode-langservers-extracted
```

Projects still use their own local ESLint rules and dependencies. For example, a repo with `eslint.config.js` and local `node_modules` will use that repo's rules.

## Keybinding Help

`which-key.nvim` shows available keybindings as you type a prefix such as `<Space>`, `<leader>f`, or `<leader>h`.

- Press `<Space>` and pause to see available leader mappings.
- Use `<leader>?` to show buffer-local keymaps on demand.

## Autopairs

`nvim-autopairs` automatically inserts matching brackets, parentheses, braces, and quotes while typing. It also integrates with autocomplete confirmations, so accepting function-like completions can add matching delimiters when supported by the completion item.

## Git And Editing Workflows

- `gcc` comments or uncomments the current line; visual `gc` does the same for a selection.
- `]c` and `[c` move between Git hunks in the current file.
- `<leader>hp` previews the current hunk without opening a full diff.
- `<leader>hb` shows full blame for the current line.
- `<leader>hs` and `<leader>hr` stage or reset the current hunk; in visual mode they operate on the selected lines.
- `<leader>do` opens a full Diffview review, and `<leader>dh` shows history for the current file.

## File Tree Workflows

`nvim-tree.lua` is configured as the project file explorer.

- `<leader>e` toggles the file tree.
- `<Ctrl+n>` also toggles the file tree.
- `<leader>E` reveals the current buffer in the tree, which is useful after jumping through Telescope or LSP.

## Treesitter

`nvim-treesitter` is enabled for better syntax highlighting and indentation. Parsers are configured for the languages used most often in this setup, including TypeScript, TSX, JavaScript, Rust, RON, Python, GraphQL, JSON, YAML, Markdown, Lua, Vimscript, TOML, and Bash.

Configured parsers install automatically when the `tree-sitter` CLI is available. After parser updates, run:

```vim
:TSUpdate
```

## Comments

`Comment.nvim` provides fast line and block commenting.

- In normal mode, `gcc` toggles a comment on the current line.
- In visual mode, select lines and press `gc` to comment or uncomment the selection.

Examples:

```text
gcc        comment current line
Vjjgc      comment current line plus the next two lines
```

## Git Hunks

`gitsigns.nvim` shows changed lines in the sign column and adds hunk actions.

- `]c` and `[c` jump between changed hunks.
- `<leader>hp` previews the current hunk inline.
- `<leader>hb` shows blame for the current line.
- `<leader>hs` stages the current hunk, or the selected lines in visual mode.
- `<leader>hr` resets the current hunk, or the selected lines in visual mode.
- `<leader>hS` stages the whole buffer.
- `<leader>hR` resets the whole buffer.
- `<leader>ht` toggles showing deleted lines.

## Diffview

`diffview.nvim` opens a review-oriented Git diff UI.

- `<leader>do` opens the diff view for current changes.
- `<leader>dc` closes the diff view.
- `<leader>dh` shows history for the current file.
- `<leader>dH` shows file history for the project.

Use Telescope's `<leader>gs` for a quick changed-file picker, and Diffview when you want a fuller review of the patch.

## Installed Plugins

- **telescope.nvim** - Fuzzy finder for files, grep, buffers
- **nvim-cmp** - Autocomplete menu
- **cmp-nvim-lsp** - LSP completion source
- **cmp-buffer** - Current-buffer completion source
- **cmp-path** - Filesystem path completion source
- **nvim-tree.lua** - File tree explorer with git integration
- **nvim-treesitter** - Syntax highlighting
- **gitsigns.nvim** - Git status in sign column
- **which-key.nvim** - Keybinding discovery popup
- **diffview.nvim** - Git diff and file history views
- **Comment.nvim** - Line and block commenting
- **nvim-autopairs** - Automatic bracket, quote, and parenthesis pairs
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
- **eslint** - JavaScript/TypeScript lint diagnostics and fixes
- **rust_analyzer** - Rust
- **pyright** - Python

## Post-Installation

After parser updates, refresh installed Tree-sitter parsers:

```bash
nvim +TSUpdate
```

Or from Neovim:

```
:TSUpdate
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
