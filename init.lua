-- Billy's Configuration for neovim
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
--
-- Ctrl+Backspace: delete previous word
vim.keymap.set('i', '<C-BS>', '<C-w>', {
  noremap = true,
  silent = true,
  desc = 'Delete previous word',
})

vim.keymap.set('t', '<C-BS>', '<C-w>', {
  noremap = true,
  silent = true,
  desc = 'Delete previous word',
})

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('n', '<leader>f', function()
  require('conform').format {
    async = false,
    lsp_format = 'never',
  }
end, { desc = 'Format current buffer' })
-- Custom diagnostic signs
local signs = {
  ERROR = '󰅚',
  WARN = '󰀪',
  INFO = '󰋽',
  HINT = '󰌶',
}

local diagnostic_signs = {}
for type, icon in pairs(signs) do
  local severity = vim.diagnostic.severity[type]
  diagnostic_signs[severity] = icon
end

vim.diagnostic.config {
  signs = {
    text = diagnostic_signs,
  },
  virtual_text = false,
  underline = true,
  update_in_insert = false,
}
--
-- Format Bash scripts automatically on save
-- vim.api.nvim_create_autocmd('BufWritePre', {
--   pattern = '*.sh',
--   callback = function()
--     local file = vim.fn.expand '%:p'
--     local formatted = vim.fn.system { 'shfmt', '-i', '4', file }
--
--     if vim.v.shell_error == 0 then
--       vim.api.nvim_buf_set_lines(0, 0, -1, false, vim.split(formatted, '\n', { plain = true }))
--     else
--       vim.notify('shfmt failed: ' .. formatted, vim.log.levels.ERROR)
--     end
--   end,
-- })

vim.api.nvim_create_autocmd('FileType', {

  pattern = { 'tex', 'latex', 'markdown' },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = { 'en_gb' }
  end,
})

vim.keymap.set('n', '<leader>sp', '<cmd>set spell!<CR>', { desc = '[S]pell [T]oggle' })

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true
vim.o.fillchars = 'eob: '

-- [[ Setting options ]]
-- See `:help vim.opt`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
vim.opt.relativenumber = true

-- set default shiftwidth
vim.opt.shiftwidth = 2

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus'
end)

-- Enable break inden-- Force .sv files to use the 'verilog' filetype
vim.cmd 'autocmd BufRead,BufNewFile *.sv set filetype=verilog'
vim.cmd [[
  autocmd FileType verilog setlocal commentstring=//\ %s
  autocmd FileType systemverilog setlocal commentstring=//\ %s
]]
vim.cmd 'autocmd BufRead,BufNewFile *.ino set filetype=arduino'
vim.cmd [[
  autocmd FileType arduino setlocal commentstring=//\ %s
]]

vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes'

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 5

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.api.nvim_set_keymap('n', '<leader>e', ':lua vim.diagnostic.open_float()<CR>', { noremap = true, silent = true })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('i', '<C-Left>', '<C-w>', { desc = 'Delete a word backward' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', "'", 'm', { desc = 'Marking a section of code' })
vim.keymap.set('n', 'm', "'", { desc = 'Marking a section of code' })

vim.keymap.set({ 'n', 'i' }, '<m-i>', '<esc>i```python<cr>```<esc>O', { desc = '[i]nsert code chunk' })
vim.keymap.set({ 'n', 'i' }, '<m-m>', '<esc>i\\begin{bmatrix}<cr>\\end{bmatrix}<esc>O', { desc = '[i]nsert matrix for chunk latex' })
vim.keymap.set({ 'n', 'i' }, '<m-4>', '<esc>i$$<cr>$$<esc>O', { desc = '[i]nsert latex block chunk' })

vim.keymap.set('n', '<c-b>', 'a\\textbf{}<esc>i', { desc = '[i]nsert bold Latex' })
vim.keymap.set('i', '<c-b>', ' \\textbf{}<esc>i', { desc = '[i]nsert bold Latex' })
vim.keymap.set('n', '<c-i>', 'a\\textit{}<esc>i', { desc = '[i]nsert italic Latex' })
vim.keymap.set('i', '<c-i>', ' \\textit{}<esc>i', { desc = '[i]nsert italic latex' })

-- vim.keymap.set({ 'n' }, '<c-b>', 'i****<esc>hi', { desc = '[i]nsert bold markdown' })
-- vim.keymap.set({ 'i' }, '<c-b>', ' ****<esc>hi', { desc = '[i]nsert bold markdown' })
-- vim.keymap.set({ 'n' }, '<c-i>', 'i**<esc>i', { desc = '[i]nsert italics markdown' })
-- vim.keymap.set({ 'i' }, '<c-i>', ' **<esc>i', { desc = '[i]nsert italics markdown' })
vim.keymap.set({ 'n' }, '<leader>bi', '<esc>i******<esc>hhi', { desc = '[i]nsert italics markdown' })
vim.keymap.set({ 'n' }, '<leader>gc', '<esc>i/*  */<esc>hhi', { desc = '[i]nsert italics markdown' })
vim.keymap.set({ 'n' }, '<leader>4', '<esc>a$$<esc>i', { desc = '[i]nsert dollar sign markdown' })
vim.keymap.set({ 'n' }, '<S-l>', '<S-l>5j', { desc = 'Goto bottom of page' })
vim.keymap.set({ 'n' }, '<S-h>', '<S-h>5k', { desc = 'Goto top of page' })
-- vim.keymap.set({ 'n' }, '<leader>md', ':w<cr>:!pdf<cr>', { desc = 'Goto top of page' })
vim.keymap.set('n', '<leader>md', function()
  vim.fn.jobstart('pdf', {
    detach = true,
  })
end, { desc = 'Compile PDF' })
vim.keymap.set({ 'n' }, '<leader>ad', ':w<cr>:!runNvim.sh<cr>', { desc = 'Goto top of page' })
vim.keymap.set('n', '<m-r>', ':QuartoPreview<cr>', { desc = '[i]nsert code chunk' })
vim.keymap.set('n', '<m-l>', '<C-w><C->>', { desc = '[i]nsert code chunk' })
vim.keymap.set('n', '<m-h>', '<C-w><C-<>', { desc = '[i]nsert code chunk' })
vim.keymap.set('n', '<m-k>', '<C-w><C-+>', { desc = '[i]nsert code chunk' })
vim.keymap.set('n', '<m-j>', '<C-w><C-->', { desc = '[i]nsert code chunk' })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')
-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require('lazy').setup {

  spec = {
    -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
    'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically

    -- NOTE: Plugins can also be added by using a table,
    -- with the first argument being the link and the following
    -- keys can be used to configure plugin behavior/loading/etc.
    --
    -- Use `opts = {}` to force a plugin to be loaded.
    --

    -- Here is a more advanced example where we pass configuration
    -- options to `gitsigns.nvim`. This is equivalent to the following Lua:
    --    require('gitsigns').setup({ ... })
    --
    -- See `:help gitsigns` to understand what the configuration keys do
    -- { -- Adds git related signs to the gutter, as well as utilities for managing changes
    --   'lewis6991/gitsigns.nvim',
    --   config = function()
    --     require('gitsigns').setup()
    --     vim.keymap.set('n', '<leader>gp', ':Gitsigns preview_hunk<CR>', {})
    --   end,
    --   -- opts = {
    --   --   signs = {
    --   --     add = { text = '+' },
    --   --     change = { text = '~' },
    --   --     delete = { text = '_' },
    --   --     topdelete = { text = '‾' },
    --   --     changedelete = { text = '~' },
    --   --   },
    --   -- },
    -- },
    {
      'stevearc/conform.nvim',
      opts = {
        formatters_by_ft = {
          bash = { 'shfmt' },
          sh = { 'shfmt' },
        },
        formatters = {
          shfmt = {
            append_args = { '-i', '4' },
          },
        },
      },
    },
    {
      'karb94/neoscroll.nvim',
      opts = {
        -- All options have defaults; you can override keymaps or durations here
        mappings = { '<C-u>', '<C-d>', '<C-f>', 'zt', 'zz', 'zb' },
        duration_multiplier = 0.8, -- Global duration multiplier (lower = faster)
        easing = 'sine', -- Easing function: quadratic, cubic, quart, quint, circular, sine
        hide_cursor = true, -- Hide cursor while scrolling
        stop_eof = true, -- Stop at end of file
        respect_scrolloff = false, -- Stop scrolling when scrolloff reaches the limit
        cursor_scroll_mode = false, -- Keep cursor fixed when scrolling window
        performance_mode = false, -- Disable syntax highlighting temporarily while scrolling
      },
    },
    {
      'sphamba/smear-cursor.nvim',
      opts = {
        -- Smear cursor when switching buffers or windows
        smear_between_buffers = true,
        -- Smear cursor when moving across neighboring lines
        smear_between_neighbor_lines = true,
        -- Smooth settings (adjust stiffness and damping for bounciness)
        stiffness = 0.6, -- [0, 1] higher is stiffer/faster
        trailing_stiffness = 0.3, -- [0, 1] trail responsiveness
        damping = 0.65, -- [0, 1] lower values create more bounce/overshoot
        time_interval = 14, -- Animation refresh rate in milliseconds
      },
    },
    {
      -- amongst your other plugins
      -- { 'akinsho/toggleterm.nvim', version = '*', config = true },
      -- or
      {
        'tpope/vim-fugitive',
        -- config = function()
        --   require('tpope/vim-fugitive').setup()
        -- end,
      },
    },
    {
      'quarto-dev/quarto-nvim',
      opts = {},
      dependencies = {
        'jmbuhr/otter.nvim',
        opts = {},
      },
    },
    {
      'jpalardy/vim-slime',
      init = function()
        vim.g.slime_target = 'neovim'
        vim.g.slime_python_ipython = 1
        vim.g.slime_dispatch_ipython_pause = 100
        vim.g.slime_cell_delimiter = '#\\s\\=%%'

        vim.cmd [[
      function! _EscapeText_quarto(text)
      if slime#config#resolve("python_ipython") && len(split(a:text,"\n")) > 1
      return ["%cpaste -q\n", slime#config#resolve("dispatch_ipython_pause"), a:text, "--\n"]
      else
      let empty_lines_pat = '\(^\|\n\)\zs\(\s*\n\+\)\+'
      let no_empty_lines = substitute(a:text, empty_lines_pat, "", "g")
      let dedent_pat = '\(^\|\n\)\zs'.matchstr(no_empty_lines, '^\s*')
      let dedented_lines = substitute(no_empty_lines, dedent_pat, "", "g")
      let except_pat = '\(elif\|else\|except\|finally\)\@!'
      let add_eol_pat = '\n\s[^\n]\+\n\zs\ze\('.except_pat.'\S\|$\)'
      return substitute(dedented_lines, add_eol_pat, "\n", "g")
      end
      endfunction
      ]]
      end,
      config = function()
        vim.keymap.set({ 'n', 'i' }, '<m-cr>', function()
          vim.cmd [[ call slime#send_cell() ]]
        end, { desc = 'send code cell to terminal' })
      end,
    },
    -- NOTE: Plugins can also be configured to run Lua code when they are loaded.
    --
    -- This is often very useful to both group configuration, as well as handle
    -- lazy loading plugins that don't need to be loaded immediately at startup.
    --
    -- For example, in the following configuration, we use:
    --  event = 'VimEnter'
    --
    -- which loads which-key before all the UI elements are loaded. Events can be
    -- normal autocommands events (`:help autocmd-events`).
    --
    -- Then, because we use the `config` key, the configuration only runs
    -- after the plugin has been loaded:
    --  config = function() ... end
    {
      'christoomey/vim-tmux-navigator',
      lazy = false,
    },

    { -- Useful plugin to show you pending keybinds.
      'folke/which-key.nvim',
      event = 'VimEnter', -- Sets the loading event to 'VimEnter'
      opts = {
        icons = {
          -- set icon mappings to true if you have a Nerd Font
          mappings = vim.g.have_nerd_font,
          -- If you are using a Nerd Font: set icons.keys to an empty table which will use the
          -- default whick-key.nvim defined Nerd Font icons, otherwise define a string table
          keys = vim.g.have_nerd_font and {} or {
            Up = '<Up> ',
            Down = '<Down> ',
            Left = '<Left> ',
            Right = '<Right> ',
            C = '<C-…> ',
            M = '<M-…> ',
            D = '<D-…> ',
            S = '<S-…> ',
            CR = '<CR> ',
            Esc = '<Esc> ',
            ScrollWheelDown = '<ScrollWheelDown> ',
            ScrollWheelUp = '<ScrollWheelUp> ',
            NL = '<NL> ',
            BS = '<BS> ',
            Space = '<Space> ',
            Tab = '<Tab> ',
            F1 = '<F1>',
            F2 = '<F2>',
            F3 = '<F3>',
            F4 = '<F4>',
            F5 = '<F5>',
            F6 = '<F6>',
            F7 = '<F7>',
            F8 = '<F8>',
            F9 = '<F9>',
            F10 = '<F10>',
            F11 = '<F11>',
            F12 = '<F12>',
          },
        },

        -- Document existing key chains
        spec = {
          { '<leader>c', group = '[C]ode', mode = { 'n', 'x' } },
          { '<leader>d', group = '[D]ocument' },
          { '<leader>r', group = '[R]ename' },
          { '<leader>s', group = '[S]earch' },
          { '<leader>w', group = '[W]orkspace' },
          { '<leader>t', group = '[T]oggle' },
          { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
        },
      },
    },

    -- NOTE: Plugins can specify dependencies.
    --
    -- The dependencies are proper plugin specifications as well - anything
    -- you do for a plugin at the top level, you can do for a dependency.
    --
    -- Use the `dependencies` key to specify the dependencies of a particular plugin

    { -- Fuzzy Finder (files, lsp, etc)
      'nvim-telescope/telescope.nvim',
      event = 'VimEnter',
      -- branch = '0.1.x',
      dependencies = {
        'nvim-lua/plenary.nvim',
        { -- If encountering errors, see telescope-fzf-native README for installation instructions
          'nvim-telescope/telescope-fzf-native.nvim',

          -- `build` is used to run some command when the plugin is installed/updated.
          -- This is only run then, not every time Neovim starts up.
          build = 'make',

          -- `cond` is a condition used to determine whether this plugin should be
          -- installed and loaded.
          cond = function()
            return vim.fn.executable 'make' == 1
          end,
        },
        { 'nvim-telescope/telescope-ui-select.nvim' },

        -- Useful for getting pretty icons, but requires a Nerd Font.
        { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
      },
      config = function()
        -- Telescope is a fuzzy finder that comes with a lot of different things that
        -- it can fuzzy find! It's more than just a "file finder", it can search
        -- many different aspects of Neovim, your workspace, LSP, and more!
        --
        -- The easiest way to use Telescope, is to start by doing something like:
        --  :Telescope help_tags
        --
        -- After running this command, a window will open up and you're able to
        -- type in the prompt window. You'll see a list of `help_tags` options and
        -- a corresponding preview of the help.
        --
        -- Two important keymaps to use while in Telescope are:
        --  - Insert mode: <c-/>
        --  - Normal mode: ?
        --
        -- This opens a window that shows you all of the keymaps for the current
        -- Telescope picker. This is really useful to discover what Telescope can
        -- do as well as how to actually do it!

        -- [[ Configure Telescope ]]
        -- See `:help telescope` and `:help telescope.setup()`
        require('telescope').setup {
          -- You can put your default mappings / updates / etc. in here
          --  All the info you're looking for is in `:help telescope.setup()`
          --
          -- defaults = {
          --   mappings = {
          --     i = { ['<c-enter>'] = 'to_fuzzy_refine' },
          --   },
          -- },
          -- pickers = {}
          extensions = {
            ['ui-select'] = {
              require('telescope.themes').get_dropdown(),
            },
          },
        }

        -- Enable Telescope extensions if they are installed
        pcall(require('telescope').load_extension, 'fzf')
        pcall(require('telescope').load_extension, 'ui-select')

        -- See `:help telescope.builtin`
        local builtin = require 'telescope.builtin'
        vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
        vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
        vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
        vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
        vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
        vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
        vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
        vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
        vim.keymap.set('n', '<leader>cb', builtin.git_bcommits, { desc = '[S]earch Git BCommits ' })
        vim.keymap.set('n', '<leader>cm', builtin.git_commits, { desc = '[S]earch Git Commits ' })
        vim.keymap.set('n', '<leader>st', builtin.git_status, { desc = '[S]earch Git Commits ' })
        vim.keymap.set('n', '<leader>gf', builtin.git_files, { desc = '[S]earch Git Files ' })
        vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
        vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

        -- Slightly advanced example of overriding default behavior and theme
        vim.keymap.set('n', '<leader>/', function()
          -- You can pass additional configuration to Telescope to change the theme, layout, etc.
          builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
            winblend = 10,
            previewer = false,
          })
        end, { desc = '[/] Fuzzily search in current buffer' })

        -- It's also possible to pass additional configuration options.
        --  See `:help telescope.builtin.live_grep()` for information about particular keys
        vim.keymap.set('n', '<leader>s/', function()
          builtin.live_grep {
            grep_open_files = true,
            prompt_title = 'Live Grep in Open Files',
          }
        end, { desc = '[S]earch [/] in Open Files' })

        -- Shortcut for searching your Neovim configuration files
        vim.keymap.set('n', '<leader>sn', function()
          builtin.find_files { cwd = vim.fn.stdpath 'config' }
        end, { desc = '[S]earch [N]eovim files' })
      end,
    },

    -- LSP Plugins
    {
      'lewis6991/gitsigns.nvim',
      config = function()
        local gs = require 'gitsigns'
        gs.setup()

        vim.keymap.set('n', '<leader>gp', gs.preview_hunk, { desc = 'Preview Git hunk' })

        vim.keymap.set('n', '<leader>gs', gs.stage_hunk, { desc = 'Stage Git hunk' })

        vim.keymap.set('n', '<leader>gu', function()
          gs.stage_hunk()
        end, { desc = 'Undo stage Git hunk' })

        vim.keymap.set('n', '<leader>gr', gs.reset_hunk, { desc = 'Reset Git hunk' })
      end,
    },
    {
      -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
      -- used for completion, annotations and signatures of Neovim apis
      'folke/lazydev.nvim',
      ft = 'lua',
      opts = {
        library = {
          -- Load luvit types when the `vim.uv` word is found
          { path = 'luvit-meta/library', words = { 'vim%.uv' } },
        },
      },
    },
    { 'Bilal2453/luvit-meta', lazy = true },
    {
      -- Main LSP Configuration
      'neovim/nvim-lspconfig',
      dependencies = {
        -- Automatically install LSPs and related tools to stdpath for Neovim
        { 'williamboman/mason.nvim', config = true }, -- NOTE: Must be loaded before dependants
        'williamboman/mason-lspconfig.nvim',
        'WhoIsSethDaniel/mason-tool-installer.nvim',

        -- Useful status updates for LSP.
        -- NOTE: `opts = {}` is the same as calling `require('fidget').setup({})`
        { 'j-hui/fidget.nvim', opts = {} },

        -- Allows extra capabilities provided by nvim-cmp
        'hrsh7th/cmp-nvim-lsp',
      },
      config = function()
        -- Brief aside: **What is LSP?**
        --
        -- LSP is an initialism you've probably heard, but might not understand what it is.
        --
        -- LSP stands for Language Server Protocol. It's a protocol that helps editors
        -- and language tooling communicate in a standardized fashion.
        --
        -- In general, you have a "server" which is some tool built to understand a particular
        -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
        -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
        -- processes that communicate with some "client" - in this case, Neovim!
        --
        -- LSP provides Neovim with features like:
        --  - Go to definition
        --  - Find references
        --  - Autocompletion
        --  - Symbol Search
        --  - and more!
        --
        -- Thus, Language Servers are external tools that must be installed separately from
        -- Neovim. This is where `mason` and related plugins come into play.
        --
        -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
        -- and elegantly composed help section, `:help lsp-vs-treesitter`

        --  This function gets run when an LSP attaches to a particular buffer.
        --    That is to say, every time a new file is opened that is associated with
        --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
        --    function will be executed to configure the current buffer
        vim.api.nvim_create_autocmd('LspAttach', {
          group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
          callback = function(event)
            -- NOTE: Remember that Lua is a real programming language, and as such it is possible
            -- to define small helper and utility functions so you don't have to repeat yourself.
            --
            -- In this case, we create a function that lets us more easily define mappings specific
            -- for LSP related items. It sets the mode, buffer and description for us each time.
            local map = function(keys, func, desc, mode)
              mode = mode or 'n'
              vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
            end

            -- Jump to the definition of the word under your cursor.
            --  This is where a variable was first declared, or where a function is defined, etc.
            --  To jump back, press <C-t>.
            map('gd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')

            -- Find references for the word under your cursor.
            map('gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')

            -- Jump to the implementation of the word under your cursor.
            --  Useful when your language has ways of declaring types without an actual implementation.
            map('gI', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')

            -- Jump to the type of the word under your cursor.
            --  Useful when you're not sure what type a variable is and you want to see
            --  the definition of its *type*, not where it was *defined*.
            map('<leader>D', require('telescope.builtin').lsp_type_definitions, 'Type [D]efinition')

            -- Fuzzy find all the symbols in your current document.
            --  Symbols are things like variables, functions, types, etc.
            map('<leader>ds', require('telescope.builtin').lsp_document_symbols, '[D]ocument [S]ymbols')

            -- Fuzzy find all the symbols in your current workspace.
            --  Similar to document symbols, except searches over your entire project.
            map('<leader>ws', require('telescope.builtin').lsp_dynamic_workspace_symbols, '[W]orkspace [S]ymbols')

            -- Rename the variable under your cursor.
            --  Most Language Servers support renaming across files, etc.
            map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')

            -- Execute a code action, usually your cursor needs to be on top of an error
            -- or a suggestion from your LSP for this to activate.
            map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { 'n', 'x' })

            -- WARN: This is not Goto Definition, this is Goto Declaration.
            --  For example, in C this would take you to the header.
            map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

            -- The following two autocommands are used to highlight references of the
            -- word under your cursor when your cursor rests there for a little while.
            --    See `:help CursorHold` for information about when this is executed
            --
            -- When you move your cursor, the highlights will be cleared (the second autocommand).
            local client = vim.lsp.get_client_by_id(event.data.client_id)
            if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight) then
              local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
              vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
                buffer = event.buf,
                group = highlight_augroup,
                callback = vim.lsp.buf.document_highlight,
              })

              vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
                buffer = event.buf,
                group = highlight_augroup,
                callback = vim.lsp.buf.clear_references,
              })

              vim.api.nvim_create_autocmd('LspDetach', {
                group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
                callback = function(event2)
                  vim.lsp.buf.clear_references()
                  vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
                end,
              })
            end

            -- The following code creates a keymap to toggle inlay hints in your
            -- code, if the language server you are using supports them
            --
            -- This may be unwanted, since they displace some of your code
            if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
              map('<leader>th', function()
                vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
              end, '[T]oggle Inlay [H]ints')
            end
          end,
        })

        -- Change diagnostic symbols in the sign column (gutter)
        if vim.g.have_nerd_font then
          local signs = { Error = '', Warn = '', Hint = '', Info = '' }
          for type, icon in pairs(signs) do
            local hl = 'DiagnosticSign' .. type
            vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
          end
        end

        -- LSP servers and clients are able to communicate to each other what features they support.
        --  By default, Neovim doesn't support everything that is in the LSP specification.
        --  When you add nvim-cmp, luasnip, etc. Neovim now has *more* capabilities.
        --  So, we create new capabilities with nvim cmp, and then broadcast that to the servers.
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        capabilities = vim.tbl_deep_extend('force', capabilities, require('cmp_nvim_lsp').default_capabilities())

        capabilities.workspace.didChangeWatchedFiles.dynamicRegistration = false
        -- Enable the following language servers
        --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
        --
        --  Add any additional override configuration in the following tables. Available keys are:
        --  - cmd (table): Override the default command used to start the server
        --  - filetypes (table): Override the default list of associated filetypes for the server
        --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
        --  - settings (table): Override the default settings passed when initializing the server.
        --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/

        local servers = {
          clangd = {
            cmd = {
              'clangd',
              '--background-index',
              '--clang-tidy',
              '--query-driver=' .. vim.env.HOME .. '/.espressif/tools/xtensa-esp-elf/esp-16.1.0_20260609/xtensa-esp-elf/bin/xtensa-esp32-elf-gcc',
            },
          },
          marksman = {
            filetypes = { 'markdown', 'qmd' },
          },
          lua_ls = {
            settings = {
              Lua = {
                completion = {
                  callSnippet = 'Replace',
                },
              },
            },
          },
          bashls = {},
        }
        -- Ensure the servers and tools above are installed
        --  To check the current status of installed tools and/or manually install
        --  other tools, you can run
        --    :Mason
        --
        --  You can press `g?` for help in this menu.
        require('mason').setup()

        -- You can add other tools here that you want Mason to install
        -- for you, so that they are available from within Neovim.
        local ensure_installed = vim.tbl_keys(servers or {})
        vim.list_extend(ensure_installed, {
          'stylua', -- Used to format Lua code
          'texlab',
        })
        require('mason-tool-installer').setup { ensure_installed = ensure_installed }

        require('mason-lspconfig').setup {
          handlers = {
            function(server_name)
              local server = servers[server_name] or {}
              server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})

              -- Modern Neovim native LSP configuration API
              vim.lsp.config(server_name, server)
              vim.lsp.enable(server_name)
            end,
          },
          -- Force clangd to register with the correct QueryDriver command on this machine
          -- ADD THIS NEW WARNING-FREE BLOCK INSTEAD:
          --   vim.lsp.config('clangd', {
          --     cmd = {
          --       'clangd',
          --       '--background-index',
          --       '--clang-tidy',
          --       '--query-driver=/home/chriss/.espressif/tools/xtensa-esp-elf/esp-16.1.0_20260609/xtensa-esp-elf/bin/xtensa-esp32-elf-gcc',
          --     },
          --   }),
        } -- Explicit texlab configuration (must be after mason-lspconfig.setup)
        vim.lsp.config('texlab', {
          capabilities = capabilities,
          root_markers = { '.git', '.latexmkrc', 'texlabroot', '.texlabroot', 'Tectonic.toml' },
          settings = {
            texlab = {
              build = {
                executable = 'latexmk',
                args = { '-pdf', '-interaction=nonstopmode', '-synctex=1', '%f' },
                onSave = true,
              },
              chktex = {
                onEdit = true,
                onOpenAndSave = true,
              },
              diagnosticsDelay = 300,
            },
          },
        })
        vim.lsp.enable 'texlab'
      end,
    },

    { -- Autoformat
      'stevearc/conform.nvim',
      event = { 'BufWritePre' },
      cmd = { 'ConformInfo' },
      keys = {
        {
          '<leader>f',
          function()
            require('conform').format { async = true, lsp_format = 'fallback' }
          end,
          mode = '',
          desc = '[F]ormat buffer',
        },
      },
      opts = {
        notify_on_error = false,
        format_on_save = function(bufnr)
          -- Disable "format_on_save lsp_fallback" for languages that don't
          -- have a well standardized coding style. You can add additional
          -- languages here or re-enable it for the disabled ones.
          local disable_filetypes = { c = true, cpp = true }
          local lsp_format_opt
          if disable_filetypes[vim.bo[bufnr].filetype] then
            lsp_format_opt = 'never'
          else
            lsp_format_opt = 'fallback'
          end
          return {
            timeout_ms = 500,
            lsp_format = lsp_format_opt,
          }
        end,
        formatters_by_ft = {
          lua = { 'stylua' },
          -- Conform can also run multiple formatters sequentially
          -- python = { "isort", "black" },
          --
          -- You can use 'stop_after_first' to run the first available formatter from the list
          -- javascript = { "prettierd", "prettier", stop_after_first = true },
        },
      },
    },

    { -- Autocompletion
      'hrsh7th/nvim-cmp',
      event = 'InsertEnter',
      dependencies = {
        -- Snippet Engine & its associated nvim-cmp source
        {
          'L3MON4D3/LuaSnip',
          build = (function()
            -- Build Step is needed for regex support in snippets.
            -- This step is not supported in many windows environments.
            -- Remove the below condition to re-enable on windows.
            if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
              return
            end
            return 'make install_jsregexp'
          end)(),
          dependencies = {
            -- `friendly-snippets` contains a variety of premade snippets.
            --    See the README about individual language/framework/plugin snippets:
            --    https://github.com/rafamadriz/friendly-snippets
            -- {
            --   'rafamadriz/friendly-snippets',
            --   config = function()
            --     require('luasnip.loaders.from_vscode').lazy_load()
            --   end,
            -- },
          },
        },
        'saadparwaiz1/cmp_luasnip',

        -- Adds other completion capabilities.
        --  nvim-cmp does not ship with all sources by default. They are split
        --  into multiple repos for maintenance purposes.
        'hrsh7th/cmp-nvim-lsp',
        'hrsh7th/cmp-path',
      },
      config = function()
        -- See `:help cmp`
        local cmp = require 'cmp'
        local luasnip = require 'luasnip'
        luasnip.config.setup {}

        cmp.setup {
          snippet = {
            expand = function(args)
              luasnip.lsp_expand(args.body)
            end,
          },
          completion = { completeopt = 'menu,menuone,noinsert' },

          -- For an understanding of why these mappings were
          -- chosen, you will need to read `:help ins-completion`
          --
          -- No, but seriously. Please read `:help ins-completion`, it is really good!
          mapping = cmp.mapping.preset.insert {
            -- Select the [n]ext item
            -- ['<C-n>'] = cmp.mapping.select_next_item(),
            -- Select the [p]revious item
            -- ['<C-p>'] = cmp.mapping.select_prev_item(),

            -- Scroll the documentation window [b]ack / [f]orward
            -- ['<C-b>'] = cmp.mapping.scroll_docs(-4),
            ['<C-f>'] = cmp.mapping.scroll_docs(4),

            -- Accept ([y]es) the completion.
            --  This will auto-import if your LSP supports it.
            --  This will expand snippets if the LSP sent a snippet.
            -- ['<C-y>'] = cmp.mapping.confirm { select = true },

            -- If you prefer more traditional completion keymaps,
            -- you can uncomment the following lines
            ['<Tab>'] = cmp.mapping.confirm { select = true },
            ['<C-n>'] = cmp.mapping.select_next_item(),
            -- ['<C-n>'] = cmp.mapping.select_prev_item(),

            -- Manually trigger a completion from nvim-cmp.
            --  Generally you don't need this, because nvim-cmp will display
            --  completions whenever it has completion options available.
            -- ['<Tab>'] = cmp.mapping.complete {},

            -- Think of <c-l> as moving to the right of your snippet expansion.
            --  So if you have a snippet that's like:
            --  function $name($args)
            --    $body
            --  end
            --
            -- <c-l> will move you to the right of each of the expansion locations.
            -- <c-h> is similar, except moving you backwards.
            ['<C-l>'] = cmp.mapping(function()
              if luasnip.expand_or_locally_jumpable() then
                luasnip.expand_or_jump()
              end
            end, { 'i', 's' }),
            ['<C-h>'] = cmp.mapping(function()
              if luasnip.locally_jumpable(-1) then
                luasnip.jump(-1)
              end
            end, { 'i', 's' }),

            -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
            --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
          },
          sources = {
            {
              name = 'lazydev',
              -- set group index to 0 to skip loading LuaLS completions as lazydev recommends it
              group_index = 0,
            },
            { name = 'otter' },
            { name = 'nvim_lsp' },
            { name = 'luasnip' },
            { name = 'path' },
          },
        }
      end,
    },

    -- {-- You can easily change to a different colorscheme.
    -- Change the name of the colorscheme plugin below, and then
    -- change the command in the config to whatever the name of that colorscheme is.
    --
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    {
      'shaunsingh/nord.nvim',
      lazy = false,
      priority = 1000,
      config = function()
        vim.g.nord_contrast = true
        vim.g.nord_borders = true
        vim.g.nord_disable_background = true
        vim.g.nord_italic = false
        vim.g.nord_uniform_diff_background = true
        vim.g.nord_bold = false

        require('nord').set()
        local bg_transparent = true
        local toggle_transparency = function()
          vim.g.nord_disable_background = bg_transparent
          if bg_transparent then
            bg_transparent = false
          else
            bg_transparent = true
          end
          vim.cmd [[colorscheme nord]]
        end
        vim.keymap.set('n', '<leader>bg', toggle_transparency, { noremap = true, silent = true })
      end,
    },

    --   'folke/tokyonight.nvim',
    --   priority = 1000, -- Make sure to load this before all the other start plugins.
    --   init = function()
    --     -- Load the colorscheme here.
    --     -- Like many other themes, this one has different styles, and you could load
    --     -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
    --     vim.cmd.colorscheme 'tokyonight-night'
    --
    --     -- You can configure highlights by doing something like:
    --     vim.cmd.hi 'Comment gui=none'
    --   end,
    -- },

    -- Highlight todo, notes, etc in comments
    { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

    { -- Collection of various small independent plugins/modules
      'echasnovski/mini.nvim',
      config = function()
        -- Better Around/Inside textobjects
        --
        -- Examples:
        --  - va)  - [V]isually select [A]round [)]paren
        --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
        --  - ci'  - [C]hange [I]nside [']quote
        require('mini.ai').setup { n_lines = 500 }

        -- test
        -- Add/delete/replace surroundings (brackets, quotes, etc.)
        --
        -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
        -- - sd'   - [S]urround [D]elete [']quotes
        -- - sr)'  - [S]urround [R]eplace [)] [']
        require('mini.surround').setup()

        -- Simple and easy statusline.
        --  You could remove this setup call if you don't like it,
        --  and try some other statusline plugin
        -- local statusline = require 'mini.statusline'
        -- set use_icons to true if you have a Nerd Font
        -- statusline.setup { use_icons = vim.g.have_nerd_font }

        -- You can configure sections in the statusline by overriding their
        -- default behavior. For example, here we set the section for
        -- cursor location to LINE:COLUMN
        -- -@diagnostic disable-next-line: duplicate-set-field
        -- statusline.section_location = function()
        -- return '%2l:%-2v'
        -- end

        -- ... and there is more!
        --  Check out: https://github.com/echasnovski/mini.nvim
      end,
    },
    { -- Highlight, edit, and navigate code
      'nvim-treesitter/nvim-treesitter',
      build = ':TSUpdate',
      main = 'nvim-treesitter.config', -- Sets main module to use for opts
      -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
      opts = {
        ensure_installed = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' },
        -- Autoinstall languages that are not installed
        auto_install = true,
        highlight = {
          enable = true,
          -- Some languages depend on vim's regex highlighting system (such as Ruby) for indent rules.
          --  If you are experiencing weird indenting issues, add the language to
          --  the list of additional_vim_regex_highlighting and disabled languages for indent.
          additional_vim_regex_highlighting = { 'ruby' },
        },
        indent = { enable = true, disable = { 'ruby' } },
      },
      -- There are additional nvim-treesitter modules that you can use to interact
      -- with nvim-treesitter. You should go explore a few and see what interests you:
      --
      --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
      --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
      --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
    },
    {
      {
        -- amongst your other plugins
        {
          'akinsho/toggleterm.nvim',
          event = 'VeryLazy',
          config = function()
            require('toggleterm').setup {
              size = 20,
              open_mapping = [[<m-p>]],
              hide_numbers = true, -- hide the number column in toggleterm buffers
              shade_filetypes = {},
              shade_terminals = true,
              shading_factor = 2, -- the degree by which to darken to terminal colour, default: 1 for dark backgrounds, 3 for light
              start_in_insert = true,
              insert_mappings = true, -- whether or not the open mapping applies in insert mode
              persist_size = false,
              direction = 'float',
              close_on_exit = true, -- close the terminal window when the process exits
              shell = nil, -- change the default shell
              float_opts = {
                border = 'rounded',
                winblend = 0,
                highlights = {
                  border = 'Normal',
                  background = 'Normal',
                },
              },
              winbar = {
                enabled = true,
                name_formatter = function(term) --  term: Terminal
                  return term.count
                end,
              },
            }
          end,
        },
      },
    },

    -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
    -- init.lua. If you want these files, they are in the repository, so you can just download them and
    -- place them in the correct locations.

    -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
    --
    --  Here are some example plugins that I've included in the Kickstart repository.
    --  Uncomment any of the lines below to enable them (you will need to restart nvim).
    --
    -- require 'kickstart.plugins.debug',
    require 'kickstart.plugins.indent_line',
    -- require 'kickstart.plugins.lint',
    require 'kickstart.plugins.autopairs',
    require 'kickstart.plugins.neo-tree',
    require 'custom.plugins.lualine',
    -- require 'custom.plugins.nvterm',
    -- require 'custom.plugins.ToggleTerm',
    -- require 'kickstart.plugins.gitsigns', -- adds gitsigns recommend keymaps

    -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
    --    This is the easiest way to modularize your config.
    --
    --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
    -- { import = 'custom.plugins' },
    --
    -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
    -- Or use telescope!
    -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
    -- you can continue same window with `<space>sr` which resumes last telescope search
    {
      'stevearc/conform.nvim',
      opts = {
        formatters_by_ft = {
          tex = { 'latexindent' },
        },
        format_on_save = {
          lsp_fallback = true,
        },
      },
    },
    {
      'supermaven-inc/supermaven-nvim',
      config = function()
        require('supermaven-nvim').setup {
          disable_inline_completion = true, -- Silences the distracting ghost text completely
          disable_keymaps = true, -- Crucial: Tells Supermaven to let cmp handle key inputs
          ignore_filetypes = {},
        }
      end,
    },
    {
      'hrsh7th/nvim-cmp',
      dependencies = {
        'supermaven-inc/supermaven-nvim',
      },
      config = function(_, opts)
        local cmp = require 'cmp'

        -- Load any pre-existing base configuration settings safely
        if type(opts) == 'table' then
          cmp.setup(opts)
        end

        -- Fetch active system sources and cleanly append Supermaven to the stack
        local current_config = cmp.get_config()
        local sources = current_config.sources or {}
        table.insert(sources, { name = 'supermaven', priority = 100 })

        cmp.setup {
          sources = sources,
          mapping = cmp.mapping.preset.insert {

            -- Your Custom AI Trigger
            -- Pressing Control + Space instantly confirms and completes the selected AI suggestion
            ['<C-Space>'] = cmp.mapping.confirm { select = true },

            -- Navigation Defaults (If you want to cycle options without breaking your LSP Tab)
            -- ['<C-n>'] = cmp.mapping.select_next_item(), -- Cycles DOWN the menu items
            -- ['<C-p>'] = cmp.mapping.select_prev_item(), -- Cycles UP the menu items
            -- ['<C-e>'] = cmp.mapping.abort(), -- Aborts and closes the completion menu
          },
        }
      end,
    },
  },
  defaults = { lazy = false, version = false },
  {
    ui = {
      -- If you are using a Nerd Font: set icons to an empty table which will use the
      -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
      icons = vim.g.have_nerd_font and {} or {
        cmd = '⌘',
        config = '🛠',
        event = '📅',
        ft = '📂',
        init = '⚙',
        keys = '🗝',
        plugin = '🔌',
        runtime = '💻',
        require = '🌙',
        source = '📄',
        start = '🚀',
        task = '📌',
        lazy = '💤 ',
      },
    },
  },
}

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
