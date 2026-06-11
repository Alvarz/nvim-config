

" ========  Plugins to install =========
let mapleader = " "

call plug#begin()

Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'

Plug 'nvim-tree/nvim-web-devicons'
Plug 'nvim-tree/nvim-tree.lua'

Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

Plug 'lewis6991/gitsigns.nvim'

Plug 'folke/which-key.nvim'

Plug 'Mofiqul/vscode.nvim'

Plug 'neovim/nvim-lspconfig'

Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'

Plug 'windwp/nvim-autopairs'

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
vim.keymap.set('n', '<leader>E', '<cmd>NvimTreeFindFile<CR>', { desc = 'Reveal current file in tree' })

require('vscode').setup({
  transparent = false,
  italic_comments = true,
})

-- WHICH-KEY CONFIG --

local which_key_ok, which_key = pcall(require, 'which-key')

if which_key_ok then
  which_key.setup()

  if which_key.show then
    vim.keymap.set('n', '<leader>?', function()
      which_key.show({ global = false })
    end, { desc = 'Show buffer keymaps' })
  end

  if which_key.add then
    which_key.add({
      { '<leader>d', group = 'diff' },
      { '<leader>f', group = 'find' },
      { '<leader>h', group = 'git hunks' },
      { '<leader>l', group = 'lsp' },
      { '<leader>r', group = 'refactor' },
    })
  end
end

-- TREESITTER CONFIG --

local treesitter_parsers = {
  'bash',
  'graphql',
  'javascript',
  'json',
  'lua',
  'markdown',
  'markdown_inline',
  'python',
  'ron',
  'rust',
  'toml',
  'tsx',
  'typescript',
  'vim',
  'vimdoc',
  'yaml',
}

local treesitter_filetypes = {
  'bash',
  'graphql',
  'help',
  'javascript',
  'javascriptreact',
  'json',
  'lua',
  'markdown',
  'python',
  'ron',
  'rust',
  'sh',
  'toml',
  'typescript',
  'typescriptreact',
  'vim',
  'yaml',
  'zsh',
}

pcall(vim.treesitter.language.register, 'bash', { 'sh', 'zsh' })
pcall(vim.treesitter.language.register, 'tsx', { 'javascriptreact', 'typescriptreact' })

local treesitter_configs_ok, treesitter_configs = pcall(require, 'nvim-treesitter.configs')

if treesitter_configs_ok then
  treesitter_configs.setup({
    ensure_installed = treesitter_parsers,
    auto_install = true,
    highlight = { enable = true },
    indent = { enable = true },
  })
else
  local treesitter_ok, treesitter = pcall(require, 'nvim-treesitter')

  if treesitter_ok then
    treesitter.setup()

    if vim.fn.executable('tree-sitter') == 1 then
      treesitter.install(treesitter_parsers)
    end

    vim.api.nvim_create_autocmd('FileType', {
      pattern = treesitter_filetypes,
      callback = function(event)
        local filetype = vim.bo[event.buf].filetype
        local language = vim.treesitter.language.get_lang(filetype) or filetype

        if not vim.tbl_contains(treesitter_parsers, language) then
          return
        end

        pcall(vim.treesitter.start, event.buf, language)
        vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end
end

-- COMMENT CONFIG --

local comment_ok, comment = pcall(require, 'Comment')

if comment_ok then
  comment.setup()
end

-- GITSIGNS CONFIG --

local gitsigns_ok, gitsigns = pcall(require, 'gitsigns')

if gitsigns_ok then
  gitsigns.setup({
    current_line_blame = true,
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = 'eol',
      delay = 500,
      ignore_whitespace = false,
    },
    current_line_blame_formatter = '<author>, <author_time:%R> - <summary>',
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end

      map('n', ']c', function()
        if vim.wo.diff then
          vim.cmd.normal({ ']c', bang = true })
        else
          gs.nav_hunk('next')
        end
      end, 'Next Git hunk')

      map('n', '[c', function()
        if vim.wo.diff then
          vim.cmd.normal({ '[c', bang = true })
        else
          gs.nav_hunk('prev')
        end
      end, 'Previous Git hunk')

      map('n', '<leader>hs', gs.stage_hunk, 'Stage Git hunk')
      map('n', '<leader>hr', gs.reset_hunk, 'Reset Git hunk')
      map('v', '<leader>hs', function()
        gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
      end, 'Stage selected Git hunk')
      map('v', '<leader>hr', function()
        gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
      end, 'Reset selected Git hunk')
      map('n', '<leader>hS', gs.stage_buffer, 'Stage Git buffer')
      map('n', '<leader>hR', gs.reset_buffer, 'Reset Git buffer')
      map('n', '<leader>hp', gs.preview_hunk, 'Preview Git hunk')
      map('n', '<leader>hb', function()
        gs.blame_line({ full = true })
      end, 'Blame current line')
      map('n', '<leader>hB', gs.toggle_current_line_blame, 'Toggle inline Git blame')
      map('n', '<leader>ht', gs.toggle_deleted, 'Toggle deleted Git lines')
    end,
  })
end

-- DIFFVIEW CONFIG --

vim.keymap.set('n', '<leader>do', '<cmd>DiffviewOpen<CR>', { desc = 'Open Git diff view' })
vim.keymap.set('n', '<leader>dc', '<cmd>DiffviewClose<CR>', { desc = 'Close Git diff view' })
vim.keymap.set('n', '<leader>dh', '<cmd>DiffviewFileHistory %<CR>', { desc = 'Current file history' })
vim.keymap.set('n', '<leader>dH', '<cmd>DiffviewFileHistory<CR>', { desc = 'Project file history' })

-- TELESCOPE CONFIG --

local telescope = require('telescope')
local telescope_builtin = require('telescope.builtin')

local function telescope_project_search_args()
  return {
    '--hidden',
    '--no-ignore-vcs',
    '--glob',
    '!**/.git/**',
    '--glob',
    '!**/node_modules/**',
    '--glob',
    '!**/dist/**',
    '--glob',
    '!**/target/**',
    '--glob',
    '!**/coverage/**',
  }
end

local telescope_find_command = { 'rg', '--files' }
vim.list_extend(telescope_find_command, telescope_project_search_args())

telescope.setup({
  pickers = {
    find_files = {
      find_command = telescope_find_command,
    },
    live_grep = {
      additional_args = telescope_project_search_args,
    },
    grep_string = {
      additional_args = telescope_project_search_args,
    },
  },
})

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

-- AUTOPAIRS CONFIG --

local autopairs_ok, autopairs = pcall(require, 'nvim-autopairs')

if autopairs_ok then
  autopairs.setup({
    disable_filetype = { 'TelescopePrompt', 'vim' },
  })

  if cmp_ok then
    local cmp_autopairs_ok, cmp_autopairs = pcall(require, 'nvim-autopairs.completion.cmp')

    if cmp_autopairs_ok then
      cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
    end
  end
end

-- LSP CONFIG --

-- TypeScript / JavaScript
vim.lsp.config('ts_ls', {
  capabilities = lsp_capabilities,
  init_options = {
    hostInfo = 'neovim',
  },
})

-- ESLint
vim.lsp.config('eslint', {
  capabilities = lsp_capabilities,
  settings = {
    workingDirectory = { mode = 'auto' },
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

local function eslint_fix_all()
  local bufnr = vim.api.nvim_get_current_buf()
  local client = vim.lsp.get_clients({ bufnr = bufnr, name = 'eslint' })[1]

  if client then
    client.request_sync('workspace/executeCommand', {
      command = 'eslint.applyAllFixes',
      arguments = {
        {
          uri = vim.uri_from_bufnr(bufnr),
          version = vim.lsp.util.buf_versions[bufnr],
        },
      },
    }, 1000, bufnr)
    return
  end

  vim.lsp.buf.code_action({
    apply = true,
    context = {
      only = { 'source.fixAll' },
      diagnostics = vim.diagnostic.get(bufnr),
    },
  })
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

    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, vim.tbl_extend('force', opts, {
      desc = 'Rename symbol',
    }))

    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, vim.tbl_extend('force', opts, {
      desc = 'Code actions',
    }))

    vim.keymap.set('n', '<leader>lf', eslint_fix_all, vim.tbl_extend('force', opts, {
      desc = 'Fix all lint issues',
    }))
  end,
})

vim.lsp.enable('ts_ls')
vim.lsp.enable('eslint')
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
