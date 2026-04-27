

" ========  Plugins to install =========
call plug#begin()

Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'

Plug 'nvim-tree/nvim-web-devicons'
Plug 'nvim-tree/nvim-tree.lua'

Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

Plug 'lewis6991/gitsigns.nvim'

Plug 'Mofiqul/vscode.nvim'

Plug 'neovim/nvim-lspconfig'


Plug 'sindrets/diffview.nvim'

Plug 'numToStr/Comment.nvim'


call plug#end()


" ========  nvimTree config =========

lua << EOF
require("nvim-tree").setup({
git = {
    enable = true,
    ignore = false -- show gitignore
    }
})

vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

require('gitsigns').setup()
require('vscode').setup({
  transparent = false,
  italic_comments = true,
})

-- LSP CONFIG --

-- TypeScript / JavaScript
vim.lsp.config('ts_ls', {
  init_options = {
    hostInfo = 'neovim',
  },
})

-- Rust
vim.lsp.config('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
      cargo = {
        allFeatures = true,
      },
      checkOnSave = true,
    },
  },
})

-- Python
vim.lsp.config('pyright', {
  settings = {
    python = {
      analysis = {
        typeCheckingMode = 'basic',
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
      },
    },
  },
})

vim.lsp.enable('ts_ls')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('pyright')



EOF


nnoremap <C-n> :NvimTreeToggle<CR>
" autocmd VimEnter * NvimTreeOpen this opens the tree by default

" ======== Telescope config =========
nnoremap <C-p> :Telescope find_files<CR>
nnoremap <C-f> :Telescope live_grep<CR>
nnoremap <C-b> :Telescope buffers<CR>
nnoremap <C-h> :Telescope help_tags<CR>


" ======== general config =========
set number
"  set relativenumber
set cursorline
set signcolumn=yes


set clipboard=unnamedplus " copy paste work on Mac. P and Y



" better search behavior
set ignorecase
set smartcase
set hlsearch
set incsearch

" better identation
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent

" Keeps 8 lines above/below the cursor, so your view doesn't jump.
set scrolloff=8


" Improves responsiveness for plugins and keybindings.
set updatetime=50
set timeoutlen=300

" When you split windows they open in predictable places.
" e.g :split :vsplit
set splitbelow
set splitright

" enable mouse
set mouse=a


" Undo history survives closing files.
set undofile


set termguicolors


colorscheme vscode
