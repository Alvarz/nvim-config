

" ========  Plugins to install =========
let mapleader = " "

call plug#begin()

Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'

Plug 'nvim-tree/nvim-web-devicons'
Plug 'nvim-tree/nvim-tree.lua'

Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

Plug 'lewis6991/gitsigns.nvim'

Plug 'Mofiqul/vscode.nvim'

Plug 'neovim/nvim-lspconfig'

Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'

Plug 'stevearc/conform.nvim'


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

-- TELESCOPE CONFIG --

local telescope_builtin = require('telescope.builtin')

-- Find files in the current project.
vim.keymap.set('n', '<leader>ff', telescope_builtin.find_files, { desc = 'Find files' })

-- Search text across the current project.
vim.keymap.set('n', '<leader>fg', telescope_builtin.live_grep, { desc = 'Live grep' })

-- Switch between open buffers.
vim.keymap.set('n', '<leader>fb', telescope_builtin.buffers, { desc = 'Find buffers' })

-- Open recently used files.
vim.keymap.set('n', '<leader>fr', telescope_builtin.oldfiles, { desc = 'Recent files' })

-- Search the word under the cursor across the current project.
vim.keymap.set('n', '<leader>fs', telescope_builtin.grep_string, { desc = 'Grep word under cursor' })

-- Fuzzy search within the current file.
vim.keymap.set('n', '<leader>fc', telescope_builtin.current_buffer_fuzzy_find, { desc = 'Find in current buffer' })

-- Browse diagnostics from LSP servers.
vim.keymap.set('n', '<leader>fd', telescope_builtin.diagnostics, { desc = 'Find diagnostics' })

-- Browse LSP references for the symbol under the cursor.
vim.keymap.set('n', '<leader>lr', telescope_builtin.lsp_references, { desc = 'LSP references' })

-- Browse LSP implementations for the symbol under the cursor.
vim.keymap.set('n', '<leader>li', telescope_builtin.lsp_implementations, { desc = 'LSP implementations' })

-- Browse symbols in the current file, such as functions, classes, and methods.
vim.keymap.set('n', '<leader>ls', telescope_builtin.lsp_document_symbols, { desc = 'Document symbols' })

-- Search symbols across the workspace.
vim.keymap.set('n', '<leader>lw', telescope_builtin.lsp_workspace_symbols, { desc = 'Workspace symbols' })

-- Browse changed Git files.
vim.keymap.set('n', '<leader>gs', telescope_builtin.git_status, { desc = 'Git status' })

-- Browse Git commits.
vim.keymap.set('n', '<leader>gc', telescope_builtin.git_commits, { desc = 'Git commits' })

-- Discover configured keymaps.
vim.keymap.set('n', '<leader>fk', telescope_builtin.keymaps, { desc = 'Find keymaps' })

-- Discover available Vim commands.
vim.keymap.set('n', '<leader>:', telescope_builtin.commands, { desc = 'Find commands' })

-- Reopen the previous Telescope picker.
vim.keymap.set('n', '<leader><leader>', telescope_builtin.resume, { desc = 'Resume Telescope' })

-- COMPLETION CONFIG --

local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_nvim_lsp_ok, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')

if cmp_nvim_lsp_ok then
  lsp_capabilities = cmp_nvim_lsp.default_capabilities(lsp_capabilities)
end

local cmp_ok, cmp = pcall(require, 'cmp')

if cmp_ok then
  vim.o.completeopt = 'menu,menuone,noinsert'

  cmp.setup({
    snippet = {
      expand = function(args)
        vim.snippet.expand(args.body)
      end,
    },
    mapping = cmp.mapping.preset.insert({
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = false }),
      ['<Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        else
          fallback()
        end
      end, { 'i', 's' }),
      ['<S-Tab>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        else
          fallback()
        end
      end, { 'i', 's' }),
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'path' },
    }, {
      { name = 'buffer' },
    }),
  })
end

-- LSP CONFIG --

-- TypeScript / JavaScript
vim.lsp.config('ts_ls', {
  capabilities = lsp_capabilities,
  init_options = {
    hostInfo = 'neovim',
  },
})

-- Rust
vim.lsp.config('rust_analyzer', {
  capabilities = lsp_capabilities,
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
  capabilities = lsp_capabilities,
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

local function ts_go_to_source_definition()
  local bufnr = vim.api.nvim_get_current_buf()
  local client = vim.lsp.get_clients({ bufnr = bufnr, name = 'ts_ls' })[1]

  if not client then
    vim.lsp.buf.definition()
    return
  end

  local cursor = vim.api.nvim_win_get_cursor(0)
  local params = {
    command = '_typescript.goToSourceDefinition',
    arguments = {
      vim.uri_from_bufnr(bufnr),
      {
        line = cursor[1] - 1,
        character = cursor[2],
      },
    },
  }

  client.request('workspace/executeCommand', params, function(err, result)
    if err then
      vim.notify(err.message, vim.log.levels.ERROR)
      return
    end

    if not result or vim.tbl_isempty(result) then
      vim.lsp.buf.definition()
      return
    end

    local encoding = client.offset_encoding or 'utf-16'
    if #result == 1 then
      vim.lsp.util.jump_to_location(result[1], encoding)
      return
    end

    vim.fn.setqflist({}, ' ', {
      title = 'TypeScript source definitions',
      items = vim.lsp.util.locations_to_items(result, encoding),
    })
    vim.cmd.copen()
  end, bufnr)
end

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local opts = { buffer = event.buf, silent = true }

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, vim.tbl_extend('force', opts, {
      desc = 'Go to definition',
    }))

    vim.keymap.set('n', '<leader>gd', ts_go_to_source_definition, vim.tbl_extend('force', opts, {
      desc = 'Go to TypeScript source definition',
    }))
  end,
})

vim.lsp.enable('ts_ls')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('pyright')

-- FORMAT ON SAVE --

local conform_ok, conform = pcall(require, 'conform')

local prettier_config_files = {
  '.prettierrc',
  '.prettierrc.json',
  '.prettierrc.yml',
  '.prettierrc.yaml',
  '.prettierrc.json5',
  '.prettierrc.js',
  '.prettierrc.cjs',
  '.prettierrc.mjs',
  '.prettierrc.toml',
  'prettier.config.js',
  'prettier.config.cjs',
  'prettier.config.mjs',
}

if conform_ok then
  local function has_prettier_config(name, path)
    if vim.tbl_contains(prettier_config_files, name) then
      return true
    end

    if name == 'package.json' then
      local package_file = vim.fs.joinpath(path, name)
      local file = io.open(package_file, 'r')
      if not file then
        return false
      end

      local ok, package_json = pcall(vim.json.decode, file:read('*a'))
      file:close()

      return ok and package_json and package_json.prettier ~= nil
    end

    return false
  end

  local function prettier_root(source)
    return vim.fs.root(source, has_prettier_config)
  end

  local function local_prettier(root)
    local binary = vim.fn.has('win32') == 1 and 'prettier.cmd' or 'prettier'
    return vim.fs.joinpath(root, 'node_modules', '.bin', binary)
  end

  conform.setup({
    formatters_by_ft = {
      rust = { 'rustfmt' },

      javascript = { 'prettier' },
      javascriptreact = { 'prettier' },
      typescript = { 'prettier' },
      typescriptreact = { 'prettier' },
      json = { 'prettier' },
      yaml = { 'prettier' },
      graphql = { 'prettier' },
      markdown = { 'prettier' },
    },
    formatters = {
      prettier = {
        command = function(self, ctx)
          local root = prettier_root(ctx.dirname)
          if root then
            return local_prettier(root)
          end

          return 'prettier'
        end,
        cwd = function(self, ctx)
          return prettier_root(ctx.dirname)
        end,
        require_cwd = true,
        condition = function(self, ctx)
          local root = prettier_root(ctx.dirname)
          return root and vim.fn.executable(local_prettier(root)) == 1
        end,
      },
    },
    format_on_save = function(bufnr)
      if vim.bo[bufnr].filetype == 'rust' then
        return {
          timeout_ms = 2000,
          lsp_format = 'fallback',
        }
      end

      local root = prettier_root(bufnr)
      if root and vim.fn.executable(local_prettier(root)) == 1 then
        return {
          timeout_ms = 3000,
          lsp_format = 'never',
        }
      end
    end,
  })
end



EOF


nnoremap <C-n> :NvimTreeToggle<CR>
" autocmd VimEnter * NvimTreeOpen this opens the tree by default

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
