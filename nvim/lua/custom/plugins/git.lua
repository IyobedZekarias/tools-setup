local map = function(keys, func, desc, mode)
  mode = mode or 'n'
  vim.keymap.set(mode, keys, func, { desc = 'git ' .. desc })
end

return {
  {
    'tpope/vim-fugitive',
    config = function()
      map('<leader>ga', '<cmd>Gwrite<CR>', '[A]dd')
      map('<leader>gc', '<cmd>Git commit<CR>', '[C]ommit')
      map('<leader>gs', '<cmd>Git status<CR>', '[S]tatus')
      map('<leader>gt', '<cmd>Git stash<CR>', 's[T]ash')
      map('<leader>git', '<cmd>Git<CR>', '')
    end,
  },
  {
    'FabijanZulj/blame.nvim',
    lazy = false,
    config = function()
      require('blame').setup {}
      map('<leader>gb', '<cmd>BlameToggle<CR>', '[B]lame')
      map('<leader>gu', '<cmd>GitBlameCopyCommitURL<CR>', 'commit [U]rl')
      map('<leader>gp', '<cmd>GitBlameCopyCommitURL<CR>', '[P]r url')
    end,
    opts = {
      blame_options = { '-w' },
    },
  },
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },
  {
    'f-person/git-blame.nvim',
    event = 'VeryLazy',
    -- Because of the keys part, you will be lazy loading this plugin.
    -- The plugin will only load once one of the keys is used.
    -- If you want to load the plugin at startup, add something like event = "VeryLazy",
    -- or lazy = false. One of both options will work.
    opts = {
      -- your configuration comes here
      -- for example
      enabled = true, -- if you want to enable the plugin
      message_template = ' <summary> • <date> • <author> • <<sha>>', -- template for the blame message, check the Message template section for more options
      date_format = '%m-%d-%Y %H:%M:%S', -- template for the date, check Date format section for more options
      virtual_text_column = 1, -- virtual text start column, check Start virtual text at column section for more options
      gitblame_ignored_filetypes = { 'md' },
    },
  },
}
