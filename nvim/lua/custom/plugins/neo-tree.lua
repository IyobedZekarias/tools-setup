return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-tree/nvim-web-devicons', -- optional, but recommended
  },
  lazy = false, -- neo-tree will lazily load itself
  config = function()
    require('neo-tree').setup {
      filesystem = {
        group_empty_dirs = true,
        scan_mode = 'deep',
      },
      event_handlers = {
        {
          event = 'file_opened',
          handler = function()
            require('neo-tree.command').execute { action = 'close' }
          end,
        },
      },
      window = {
        position = 'right',
        mappings = {
          ['Y'] = function(state)
            local node = state.tree:get_node()
            vim.fn.setreg('+', node.path)
          end,
          ['<C-h>'] = function()
            vim.cmd 'vertical resize +5'
          end,
          ['<C-l>'] = function()
            vim.cmd 'vertical resize -5'
          end,
        },
      },
    }
  end,
}
