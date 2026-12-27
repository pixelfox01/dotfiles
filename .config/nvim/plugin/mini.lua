vim.pack.add { 'https://github.com/nvim-mini/mini.nvim' }

-- Autopairs
require('mini.pairs').setup()

-- Icons
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  MiniIcons.mock_nvim_web_devicons()
end

-- Around/Inside textobjects
require('mini.ai').setup {
  -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
  },
  n_lines = 500,
}

-- Surround
require('mini.surround').setup()

-- Statusline
local statusline = require 'mini.statusline'
statusline.setup { use_icons = vim.g.have_nerd_font }
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function() return '%2l:%-2v' end

-- File explorer
require('mini.files').setup {
  mappings = {
    go_in_plus = '<CR>',
    go_out_plus = '',
  },
}

vim.keymap.set('n', '\\', function()
  if MiniFiles.close() == nil then
    MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
    MiniFiles.reveal_cwd()
  end
end)
