return {
  -- Man DAP Configuration
  'mfussenegger/nvim-dap',
  dependencies = {
    'rcarriga/nvim-dap-ui',
    'theHamsta/nvim-dap-virtual-text',
    'nvim-neotest/nvim-nio',
    'williamboman/mason.nvim',
    'mfussenegger/nvim-dap-python',
  },
  config = function()
    local dap = require 'dap'
    local ui = require 'dapui'

    require('dapui').setup()
    require('nvim-dap-virtual-text').setup {}

    require('dap-python').setup 'uv'

    table.insert(require('dap').configurations.python, 1, {
      type = 'python',
      request = 'launch',
      name = 'Launch From Path',
      program = function()
        return vim.fn.input('Path to entrypoint: ', vim.fn.getcwd() .. '/', 'file')
      end,
      console = 'integratedTerminal',
      cwd = '${workspaceFolder}',
    })

    local map = function(keys, func, desc, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, keys, func, { desc = 'DAP: ' .. desc })
    end

    map('<leader>db', dap.toggle_breakpoint, 'Toggle [B]reakpoint')
    map('<leader>dc', dap.continue, '[C]ontinue')
    map('<leader>dq', function()
      dap.terminate()
      if pcall(require, 'nvim-dap-virtual-text') then
        require('nvim-dap-virtual-text').refresh()
      end
      dap.close()
      ui.close()
      vim.cmd 'enew'
    end, '[Q]uit')
    map('<leader>dx', dap.clear_breakpoints, 'e[X]terminate Breakpoints')

    map('<leader>d?', function()
      ui.eval(nil, { context = 'hover', width = 80, height = 20, enter = true })
    end, 'Eval Under Cursor')

    map('<leader>dsc', dap.run_to_cursor, '[S]tep to [C]ursor')
    map('<leader>dsi', dap.step_into, '[S]tep [I]nto')
    map('<leader>dso', dap.step_over, '[S]tep [O]ver')
    map('<leader>dsb', dap.step_back, '[S]tep [B]ack')
    map('<leader>dsr', dap.restart, '[S]tep [R]estart')

    dap.listeners.before.attach.dapui_config = function()
      ui.open()
    end
    dap.listeners.before.launch.dapui_config = function()
      ui.open()
    end
    dap.listeners.before.event_terminated.dapui_config = function()
      ui.close()
    end
    dap.listeners.before.event_exited.dapui_config = function()
      ui.close()
    end
  end,
}
