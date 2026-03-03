local function find_pyproject()
  local path = vim.fn.expand '%:p:h'
  while path ~= '/' do
    if vim.fn.filereadable(path .. '/pyproject.toml') == 1 then
      return path
    end
    path = vim.fn.fnamemodify(path, ':h')
  end
  return nil
end

local function molten_init_uv()
  local project_root = find_pyproject()
  if project_root then
    local kernel_name = vim.fn.fnamemodify(project_root, ':t')
    vim.fn.system('cd ' .. project_root .. ' && uv run python -m ipykernel install --user --name ' .. kernel_name .. ' 2>/dev/null')
    vim.cmd('MoltenInit ' .. kernel_name)
  else
    vim.cmd 'MoltenInit python3'
  end
end

local function insert_code_cell()
  local line = vim.fn.line '.'
  vim.api.nvim_put({ '', '# %%', '' }, 'l', true, true)
  vim.api.nvim_win_set_cursor(0, { line + 3, 0 })
end

local function insert_markdown_cell()
  local line = vim.fn.line '.'
  vim.api.nvim_put({ '', '# %% [markdown]', '# ' }, 'l', true, true)
  vim.api.nvim_win_set_cursor(0, { line + 3, 0 })
end

return {
  'benlubas/molten-nvim',
  build = ':UpdateRemotePlugins',
  dependencies = { '3rd/image.nvim' },
  init = function()
    vim.g.molten_image_provider = 'image.nvim'
    vim.g.molten_image_location = 'float'
    vim.g.molten_output_win_max_height = 20
    vim.g.molten_auto_open_output = false
    vim.g.molten_virt_text_output = true
    vim.g.molten_virt_lines_off_by_1 = false
    vim.g.molten_output_virt_lines = true
    vim.g.molten_enter_output_behavior = 'open_and_enter'
  end,
  keys = {
    { '<leader>mi', molten_init_uv, desc = 'Molten Init' },
    { '<leader>ml', ':MoltenEvaluateLine<CR>', desc = 'Molten Evaluate Line' },
    { '<leader>mv', ':<C-u>MoltenEvaluateVisual<CR>', mode = 'v', desc = 'Molten Evaluate Visual' },
    { '<leader>mr', ':MoltenReevaluateCell<CR>', desc = 'Molten Run Cell' },
    { '<leader>mo', ':MoltenShowOutput<CR>', desc = 'Molten Show Output' },
    { '<leader>mh', ':MoltenHideOutput<CR>', desc = 'Molten Hide Output' },
    { '<leader>me', ':noautocmd MoltenEnterOutput<CR>', desc = 'Molten Enter Output' },
    { '<leader>mcc', insert_code_cell, desc = 'Insert Code Cell' },
    { '<leader>mcm', insert_markdown_cell, desc = 'Insert Markdown Cell' },
  },
}
